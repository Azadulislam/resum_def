import ast
import re
from datetime import datetime
from pathlib import Path

from django.core.management.base import BaseCommand, CommandError
from django.db import transaction

from resume.models import Profile, Section, SectionItem, Variation


class Command(BaseCommand):
    help = "Import resume seed data from a phpMyAdmin SQL dump"

    def add_arguments(self, parser):
        parser.add_argument(
            "--sql-file",
            default=r"D:\resume\azadulis_resume.sql",
            help="Path to the SQL dump",
        )

    def handle(self, *args, **options):
        sql_file = Path(options["sql_file"])
        if not sql_file.is_file():
            raise CommandError(f"SQL dump not found: {sql_file}")

        sql = sql_file.read_text(encoding="utf-8-sig")
        tables = {"profile", "variation", "section", "section_item"}
        inserts = self._read_inserts(sql, tables)

        required_tables = {"profile", "variation", "section", "section_item"}
        missing = required_tables - inserts.keys()
        if missing:
            raise CommandError(f"Dump is missing data for: {', '.join(sorted(missing))}")

        with transaction.atomic():
            profile_count = self._import_profiles(inserts["profile"])
            variation_count = self._import_variations(inserts["variation"])
            section_count = self._import_sections(inserts["section"])
            item_count = self._import_items(inserts["section_item"])
            relation_count = self._import_relations(inserts)

        self.stdout.write(self.style.SUCCESS(
            "Resume import completed: "
            f"{profile_count} profiles, {variation_count} variations, "
            f"{section_count} sections, {item_count} items, "
            f"{relation_count} relationships."
        ))

    def _read_inserts(self, sql, allowed_tables):
        pattern = re.compile(
            r"INSERT INTO `([^`]+)`\s*\((.*?)\)\s*VALUES\s*(.*?);",
            re.IGNORECASE | re.DOTALL,
        )
        rows_by_table = {table: [] for table in allowed_tables}

        for match in pattern.finditer(sql):
            table = match.group(1)
            if table not in allowed_tables and table not in {
                "profile_section", "profile_variation", "section_item_variation"
            }:
                continue

            columns = [name.strip().strip("`") for name in match.group(2).split(",")]
            value_groups = self._split_value_groups(match.group(3))
            for value_group in value_groups:
                values = self._parse_value_group(value_group)
                if len(values) != len(columns):
                    raise CommandError(
                        f"Invalid INSERT row in {table}: expected {len(columns)} values, "
                        f"got {len(values)}. Row: {value_group[:120]}"
                    )
                rows_by_table.setdefault(table, []).append(dict(zip(columns, values)))

        return rows_by_table

    def _split_value_groups(self, values_sql):
        groups = []
        current = []
        quoted = False
        escaped = False
        depth = 0
        index = 0

        while index < len(values_sql):
            char = values_sql[index]

            if escaped:
                escaped = False
                current.append(char)
                index += 1
                continue
            if quoted and char == "\\":
                escaped = True
                current.append(char)
                index += 1
                continue
            if char == "'":
                if quoted and index + 1 < len(values_sql) and values_sql[index + 1] == "'":
                    current.extend(["'", "'"])
                    index += 2
                    continue
                quoted = not quoted
                current.append(char)
                index += 1
                continue
            if not quoted and char == "(":
                depth += 1
            elif not quoted and char == ")":
                depth -= 1
            elif not quoted and char == "," and depth == 0:
                group = "".join(current).strip()
                if group:
                    groups.append(group)
                current = []
                index += 1
                continue

            current.append(char)
            index += 1

        group = "".join(current).strip()
        if group:
            groups.append(group)
        return groups

    def _parse_value_group(self, group):
        group = group.strip()
        if group.startswith("("):
            group = group[1:-1]

        values = []
        current = []
        quoted = False
        escaped = False
        for char in group + ",":
            if escaped:
                current.append(char)
                escaped = False
                continue
            if char == "\\" and quoted:
                current.append(char)
                escaped = True
                continue
            if char == "'":
                quoted = not quoted
                current.append(char)
                continue
            if char == "," and not quoted:
                values.append(self._parse_sql_value("".join(current).strip()))
                current = []
                continue
            current.append(char)
        return values

    def _parse_sql_value(self, value):
        if value.upper() == "NULL":
            return None
        if value.startswith("'") and value.endswith("'"):
            text = value[1:-1]
            text = text.replace("\\'", "'").replace('\\"', '"').replace("\\\\", "\\")
            text = text.replace("\\r", "\r").replace("\\n", "\n").replace("\\t", "\t")
            text = text.replace("''", "'")
            return text
        if re.fullmatch(r"[-]?\d+", value):
            return int(value)
        return value

    def _date_value(self, value):
        if not value:
            return None
        return datetime.strptime(value, "%Y-%m-%d").date()

    def _import_profiles(self, rows):
        count = 0
        for row in rows:
            defaults = {key: row.get(key) for key in (
                "name", "title", "description", "location", "phone", "email",
                "github", "linkedin", "portfolio",
            )}
            defaults["remote_ready"] = bool(row.get("remote_ready", False))
            Profile.objects.update_or_create(id=row["id"], defaults=defaults)
            count += 1
        return count

    def _import_variations(self, rows):
        count = 0
        for row in rows:
            Variation.objects.update_or_create(
                id=row["id"],
                defaults={"title": row["title"], "description": row.get("description")},
            )
            count += 1
        return count

    def _import_sections(self, rows):
        count = 0
        for row in rows:
            Section.objects.update_or_create(
                id=row["id"],
                defaults={
                    "title": row["title"],
                    "description": row.get("description") or "",
                    "order": row.get("order"),
                    "key": row.get("key"),
                },
            )
            count += 1
        return count

    def _import_items(self, rows):
        count = 0
        for row in rows:
            SectionItem.objects.update_or_create(
                id=row["id"],
                defaults={
                    "section_id": row["section_id"],
                    "title": row.get("title"),
                    "description": row.get("description"),
                    "link": row.get("link"),
                    "startdate": self._date_value(row.get("startdate")),
                    "enddate": self._date_value(row.get("enddate")),
                    "order": row.get("order"),
                    "is_present": bool(row.get("is_present", False)),
                    "organization": row.get("organization"),
                },
            )
            count += 1
        return count

    def _import_relations(self, inserts):
        count = 0
        for row in inserts.get("profile_section", []):
            Profile.objects.get(id=row["profile_id"]).section.add(row["section_id"])
            count += 1
        for row in inserts.get("profile_variation", []):
            Profile.objects.get(id=row["profile_id"]).variation.add(row["variation_id"])
            count += 1
        for row in inserts.get("section_item_variation", []):
            SectionItem.objects.get(id=row["sectionitem_id"]).variation.add(row["variation_id"])
            count += 1
        return count
