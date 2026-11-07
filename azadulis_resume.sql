-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 11, 2026 at 03:55 PM
-- Server version: 11.4.12-MariaDB
-- PHP Version: 8.4.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `azadulis_resume`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 3, 'add_permission'),
(6, 'Can change permission', 3, 'change_permission'),
(7, 'Can delete permission', 3, 'delete_permission'),
(8, 'Can view permission', 3, 'view_permission'),
(9, 'Can add group', 2, 'add_group'),
(10, 'Can change group', 2, 'change_group'),
(11, 'Can delete group', 2, 'delete_group'),
(12, 'Can view group', 2, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add Profile', 7, 'add_profile'),
(26, 'Can change Profile', 7, 'change_profile'),
(27, 'Can delete Profile', 7, 'delete_profile'),
(28, 'Can view Profile', 7, 'view_profile'),
(29, 'Can add Section Item', 9, 'add_sectionitem'),
(30, 'Can change Section Item', 9, 'change_sectionitem'),
(31, 'Can delete Section Item', 9, 'delete_sectionitem'),
(32, 'Can view Section Item', 9, 'view_sectionitem'),
(33, 'Can add Section', 8, 'add_section'),
(34, 'Can change Section', 8, 'change_section'),
(35, 'Can delete Section', 8, 'delete_section'),
(36, 'Can view Section', 8, 'view_section'),
(37, 'Can add Variation', 10, 'add_variation'),
(38, 'Can change Variation', 10, 'change_variation'),
(39, 'Can delete Variation', 10, 'delete_variation'),
(40, 'Can view Variation', 10, 'view_variation');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1200000$hTaZGhKooOMnRU1uKF14c1$9RVQPMOXwYKlgis5Asi1M/4/MvGVeiXd+d+RwF9GAgQ=', '2026-09-19 07:21:37.053022', 1, 'azadulis', '', '', '', 1, 1, '2026-07-23 18:31:47.033347');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-07-23 21:48:44.677950', '9214b11d-7bc6-4a35-ba73-7eecec0ad9bd', 'Backend', 1, '[{\"added\": {}}]', 9, 1),
(2, '2026-07-23 21:49:49.295135', '7da413f1-1e9f-46c3-89cc-07085130480d', 'Backend', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(3, '2026-07-23 21:57:02.848974', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer, Fitlynk', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(4, '2026-07-24 08:50:07.166027', '245926f3-3cba-4bf5-9053-3be140d7351e', 'Backend Laravel Developer', 1, '[{\"added\": {}}]', 10, 1),
(5, '2026-07-24 08:51:28.780092', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Variation\", \"Remote ready\"]}}]', 7, 1),
(6, '2026-07-24 08:53:00.871806', '446d7558-bfec-4c42-a670-5bff275526dd', 'Tools and Technology', 1, '[{\"added\": {}}]', 8, 1),
(7, '2026-07-24 08:57:19.347023', 'ebd89b38-ae96-4f6c-b9af-0fbb5eb2fc99', 'Tools and Technology', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 8, 1),
(8, '2026-07-24 09:00:46.074318', 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 'Summery', 1, '[{\"added\": {}}]', 8, 1),
(9, '2026-07-24 09:01:29.265267', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Section\"]}}]', 7, 1),
(10, '2026-07-24 09:02:00.013336', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform (Laravel, MySQL, VueJS )', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(11, '2026-07-24 09:02:07.931736', '04f44c89-0057-4182-b47a-f9436035a3d0', 'LEDP - Learning and Earning Development Project', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(12, '2026-07-24 09:02:13.516574', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer, Fitlynk', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(13, '2026-07-24 09:02:19.569908', 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'Diploma in Computer Technology', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(14, '2026-07-24 09:03:49.375166', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Section\"]}}]', 7, 1),
(15, '2026-07-24 09:04:51.195615', 'ebd89b38-ae96-4f6c-b9af-0fbb5eb2fc99', 'Tools and Technology', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 8, 1),
(16, '2026-07-24 09:05:50.262725', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Section\"]}}]', 7, 1),
(17, '2026-07-24 09:50:08.520792', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Section\"]}}]', 7, 1),
(18, '2026-07-24 09:51:30.550364', 'd2f75270-1978-45d6-8287-d391c06f5889', 'Summery', 3, '', 8, 1),
(19, '2026-07-24 09:53:02.310443', 'ebd89b38-ae96-4f6c-b9af-0fbb5eb2fc99', 'Tools and Technology', 3, '', 8, 1),
(20, '2026-07-24 09:55:10.056662', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend  <p>PHP, Laravel , Python, Django, DRF, FastApi</p>', 1, '[{\"added\": {}}]', 9, 1),
(21, '2026-07-24 09:55:42.899641', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS</p>', 1, '[{\"added\": {}}]', 9, 1),
(22, '2026-07-24 09:56:06.514696', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostGreSql</p>', 1, '[{\"added\": {}}]', 9, 1),
(23, '2026-07-24 09:56:21.778629', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets</p>', 1, '[{\"added\": {}}]', 9, 1),
(24, '2026-07-24 09:56:43.375159', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>PHP, Laravel , Python, Django, DRF, FastApi</p>', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 9, 1),
(25, '2026-07-24 09:58:25.015622', 'f07e376f-871d-47d3-a147-ffe559431fc4', 'None  <p>PHP 8+, Laravel,&nbsp;REST API,&nbsp;JWT Authentication,&nbsp;MySQL,&nbsp;Redis,&nbsp;Laravel Queue,&nbsp;Laravel Excel,&nbsp;Query Optimization,&nbsp;Performance Optimization,&nbsp;OOP &amp;', 1, '[{\"added\": {}}]', 9, 1),
(26, '2026-07-24 09:58:37.145306', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(27, '2026-07-24 09:58:45.264319', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostGreSql</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(28, '2026-07-24 09:58:51.215753', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(29, '2026-07-24 09:58:56.388904', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>PHP, Laravel , Python, Django, DRF, FastApi</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(30, '2026-07-24 10:04:34.398402', '7a25ee2a-1699-4aff-a3b3-382070f3e216', 'Laravel PHP Developer', 1, '[{\"added\": {}}]', 10, 1),
(31, '2026-07-24 10:04:51.151802', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 7, 1),
(32, '2026-07-24 10:05:36.664996', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform (Laravel, MySQL, VueJS )  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(33, '2026-07-24 10:05:42.616131', '04f44c89-0057-4182-b47a-f9436035a3d0', 'LEDP - Learning and Earning Development Project  <p>ICT</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(34, '2026-07-24 10:05:50.182565', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer, Fitlynk  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced database response time from 13s to 2s through qu', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(35, '2026-07-24 10:05:55.395208', 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'Diploma in Computer Technology  <p>Rajshahi Polytechnic Institute, 2018 - 2023</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(36, '2026-07-24 10:10:04.911353', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p><strong>Laravel PHP Developer</strong> with <strong>3+ years</strong> of experience building scalable web applications and RESTful APIs. Skilled in Laravel, PHP, MySQL, Redis, Docker, and Git', 1, '[{\"added\": {}}]', 9, 1),
(37, '2026-07-24 10:10:29.126477', 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 'Summery', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 8, 1),
(38, '2026-07-24 10:10:44.237659', '6f61b341-bdc8-4f1b-9fb8-76b4ec548bcb', 'None  <p><strong>Backend Laravel Developer with 3+</strong> years of experience building scalable, secure, and high-performance web applications. Experienced in Laravel, PHP, REST APIs, MySQL, Redis, ', 1, '[{\"added\": {}}]', 9, 1),
(39, '2026-07-24 10:11:51.865678', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(40, '2026-07-24 10:12:00.559266', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostGreSql</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(41, '2026-07-24 10:12:08.682124', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(42, '2026-07-24 10:12:14.359736', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>PHP, Laravel , Python, Django, DRF, FastApi</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(43, '2026-07-24 10:14:47.014520', 'acde5720-9e74-461f-a15f-62ec52ecd716', 'None  <p><strong>PHP, Laravel, MySQL, PostgreSQL, Redis, REST API Development, Docker, Git, Linux, Nginx, Vue.js, JavaScript, HTML, CSS, Queue Jobs, Reverb, Caching, Performance Optimization</strong><', 1, '[{\"added\": {}}]', 9, 1),
(44, '2026-07-24 10:15:38.506742', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(45, '2026-07-24 10:15:49.287040', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostGreSql</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(46, '2026-07-24 10:15:53.759000', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(47, '2026-07-24 10:16:00.089518', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>PHP, Laravel , Python, Django, DRF, FastApi</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(48, '2026-07-24 17:49:42.967094', 'f0004c3f-4ab9-4fa3-9602-5e44acb5c2c6', 'None  <p><strong>Backend Developer with 3+</strong> years of experience building scalable web applications using<strong> PHP (Laravel) and MySQL</strong>. Skilled in <strong>RESTful API</strong> <stro', 1, '[{\"added\": {}}]', 9, 1),
(49, '2026-07-24 17:51:40.694915', 'c5994394-4b47-462e-9022-a02f6c635f7f', 'Backend:  <ul>\r\n	<li>PHP, Laravel, RESTful APIs, MySQL, Object-Oriented Programming (OOP)</li>\r\n</ul>', 1, '[{\"added\": {}}]', 9, 1),
(50, '2026-07-24 17:51:58.343211', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>PHP, Laravel , Python, Django, DRF, FastApi</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(51, '2026-07-24 17:54:44.123032', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade</p>', 1, '[{\"added\": {}}]', 9, 1),
(52, '2026-07-24 17:56:04.753600', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git &amp; GitHub, Composer, Docker, Redis</p>', 1, '[{\"added\": {}}]', 9, 1),
(53, '2026-07-24 17:56:32.246070', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(54, '2026-07-24 17:56:41.002534', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git &amp; GitHub, Composer, Docker, Redis</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(55, '2026-07-24 17:57:11.183741', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(56, '2026-07-24 17:57:46.338230', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostGreSql</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(57, '2026-07-24 17:58:16.912852', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(58, '2026-07-24 18:01:01.986503', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform (Laravel, MySQL, VueJS )  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(59, '2026-07-24 18:02:41.160760', '58a7c268-812a-41b4-b1d8-d348caadb50a', 'MedibazarBD – E-commerce Platform  <ul>\r\n	<li>Developed scalable backend services using <strong>Laravel</strong>.</li>\r\n	<li>Built secure REST APIs for customer and admin panels.</li>\r\n	<li>Optimized ', 1, '[{\"added\": {}}]', 9, 1),
(60, '2026-07-24 18:05:46.724085', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant , Unified Information System  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RB', 1, '[{\"added\": {}}]', 9, 1),
(61, '2026-07-24 18:06:15.727662', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer, Fitlynk  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced database response time from 13s to 2s through qu', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(62, '2026-07-24 18:10:21.288717', '58a7c268-812a-41b4-b1d8-d348caadb50a', 'MedibazarBD – E-commerce Platform  <ul>\r\n	<li>Developed scalable backend services using <strong>Laravel</strong>.</li>\r\n	<li>Built secure REST APIs for customer and admin panels.</li>\r\n	<li>Optimized ', 2, '[{\"changed\": {\"fields\": [\"Link\"]}}]', 9, 1),
(63, '2026-07-24 18:49:59.076265', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant , Unified Information System  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RB', 2, '[{\"changed\": {\"fields\": [\"Is present\"]}}]', 9, 1),
(64, '2026-07-24 18:50:54.215535', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer, Fitlynk  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced database response time from 13s to 2s through qu', 2, '[{\"changed\": {\"fields\": [\"Startdate\", \"Enddate\"]}}]', 9, 1),
(65, '2026-07-24 18:52:27.037875', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 1, '[{\"added\": {}}]', 9, 1),
(66, '2026-07-24 18:52:45.682749', 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 'Key Achievements', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 8, 1),
(67, '2026-07-24 18:53:05.605936', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(68, '2026-07-24 18:53:26.805796', '6439f101-7608-4f40-aff5-fd5791ec1dc4', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 1, '[{\"added\": {}}]', 9, 1),
(69, '2026-07-24 18:56:45.985926', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 1, '[{\"added\": {}}]', 9, 1),
(70, '2026-07-24 18:57:11.610530', '6439f101-7608-4f40-aff5-fd5791ec1dc4', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(71, '2026-07-24 18:58:38.563923', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Link\"]}}]', 9, 1),
(72, '2026-07-24 19:03:03.996664', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 1, '[{\"added\": {}}]', 9, 1),
(73, '2026-07-24 19:13:15.058531', 'c5994394-4b47-462e-9022-a02f6c635f7f', 'Backend:  <p>PHP, Laravel, RESTful APIs, MySQL, Object-Oriented Programming (OOP)</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(74, '2026-07-25 09:00:00.490344', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p><strong>Full Stack Laravel Developer</strong> with <strong>3+ years of professional experience</strong> building scalable web applications using <strong>Laravel, PHP, MySQL, Vue.js, JavaScrip', 1, '[{\"added\": {}}]', 9, 1),
(75, '2026-07-25 09:01:23.758038', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>Python, Django, DRF, FastAPI,&nbsp;PHP, Laravel</p>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(76, '2026-07-25 09:02:44.213922', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel</p>', 1, '[{\"added\": {}}]', 9, 1),
(77, '2026-07-25 09:03:13.194916', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(78, '2026-07-25 09:03:48.646788', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git &amp; GitHub, Composer, Docker, Redis</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(79, '2026-07-25 09:04:02.929434', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(80, '2026-07-25 09:04:35.422059', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git &amp; GitHub, Composer, Docker, Redis</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(81, '2026-07-25 09:04:55.785309', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostGreSql</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(82, '2026-07-25 09:10:59.619113', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Description\", \"Link\"]}}]', 9, 1),
(83, '2026-07-25 09:12:12.763035', '04f44c89-0057-4182-b47a-f9436035a3d0', 'LEDP - Web Design and Developmet  <p>ICT</p>', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 9, 1),
(84, '2026-07-25 09:17:17.317496', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(85, '2026-07-25 09:23:54.833856', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(86, '2026-07-25 09:25:40.001267', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(87, '2026-07-25 10:42:16.795120', '2e70eabd-f59b-4cd1-8009-79767db93b51', 'Backend focused full-stack developer', 1, '[{\"added\": {}}]', 10, 1),
(88, '2026-07-25 10:43:28.931672', 'b6ece32e-dce6-4863-a590-4a0d5827fc45', 'None  <p><strong>Backend-Focused Full Stack Laravel Developer with 3+ years </strong>of professional experience building scalable web applications and SaaS platforms using <strong>Laravel, PHP, MySQL,', 1, '[{\"added\": {}}]', 9, 1),
(89, '2026-07-25 10:44:01.302634', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(90, '2026-07-25 10:44:46.402665', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(91, '2026-07-25 10:45:00.398290', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(92, '2026-07-25 10:45:08.569618', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer, Fitlynk  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced database response time from 13s to 2s through qu', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(93, '2026-07-25 10:45:16.384293', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(94, '2026-07-25 10:45:59.308360', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 7, 1),
(95, '2026-07-25 10:46:49.792901', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced database response time from 13s to 2s through query optim', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Organization\"]}}]', 9, 1),
(96, '2026-07-25 10:46:59.429733', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant , Unified Information System  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RB', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(97, '2026-07-25 10:48:29.706621', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Organization\"]}}]', 9, 1),
(98, '2026-07-25 10:48:51.590212', 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'Diploma in Computer Technology  <p>Rajshahi Polytechnic Institute, 2018 - 2023</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(99, '2026-07-25 10:49:10.574165', '04f44c89-0057-4182-b47a-f9436035a3d0', 'LEDP - Web Design and Developmet  <p>ICT</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(100, '2026-07-25 10:49:54.971602', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(101, '2026-07-25 10:50:34.275570', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(102, '2026-07-25 10:51:14.308581', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostGreSql</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(103, '2026-07-25 10:51:35.532783', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade</p>', 2, '[]', 9, 1),
(104, '2026-07-25 10:53:34.760147', '0f046381-f9c3-4633-96be-b9f5674e169c', 'Backend:  <p>PHP, Laravel, Python, Django, DRF, FastAPI</p>', 1, '[{\"added\": {}}]', 9, 1),
(105, '2026-07-25 10:54:54.118069', '95e7f001-759f-4f5e-a422-80bfc41ecc22', 'Reference', 1, '[{\"added\": {}}]', 8, 1),
(106, '2026-07-25 10:55:35.219820', '99adad7d-4971-4e0d-b9e1-042806bde1c2', 'MD Minhazul Alam Chowdhury  <p>Mid Senior Level Python Developer, Infinitibit LTD, Phone: +8801891798387, Email: minhazchowdhury810@gmail.com</p>', 1, '[{\"added\": {}}]', 9, 1),
(107, '2026-07-25 10:56:38.388165', 'c2391e63-a1c9-40bd-b962-5a62478e63a5', 'S. M. Emamul Arefin  <p>System Administrator, ICC Communication LTD., Phone: 01722-538563, Email: earefin2008@gmail.com</p>', 1, '[{\"added\": {}}]', 9, 1),
(108, '2026-07-25 10:56:52.839913', '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 2, '[{\"changed\": {\"fields\": [\"Section\"]}}]', 7, 1),
(109, '2026-07-25 11:08:45.735153', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets, eginx, Apache</p>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(110, '2026-07-25 11:09:30.410596', '0f046381-f9c3-4633-96be-b9f5674e169c', 'Backend:  <p>PHP, Laravel, Python, Django, DRF, FastAPI</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(111, '2026-07-25 14:35:48.857251', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS, HTML, CSS, Bootstrap</p>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(112, '2026-07-25 14:37:36.492207', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(113, '2026-07-27 05:03:36.123901', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(114, '2026-07-27 05:09:50.781834', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(115, '2026-07-27 05:12:28.765748', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(116, '2026-07-27 05:29:35.744359', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, Livewire, Blade</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(117, '2026-07-27 05:30:21.154506', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS, HTML, CSS, Bootstrap</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(118, '2026-07-27 05:30:51.716953', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade</p>', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(119, '2026-07-27 05:31:32.379832', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, Livewire</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(120, '2026-07-27 05:33:17.891649', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git (<strong>Branching, Pull Requests, Merge Conflict Resolution</strong>)&nbsp;&amp; GitHub, Composer, Docker, Redis</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(121, '2026-07-27 05:35:17.077901', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p><strong>Laravel Developer with 3+</strong> years of professional experience building scalable web applications, REST APIs, and e-commerce platforms using <strong>Laravel, PHP, MySQL, Vue.js, ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(122, '2026-07-27 05:35:57.638461', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, Livewire, REST API</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(123, '2026-07-27 06:17:17.722102', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade, Tailwind CSS</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(124, '2026-07-27 09:14:15.222580', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.', 2, '[{\"changed\": {\"fields\": [\"Is present\"]}}]', 9, 1),
(125, '2026-07-27 09:14:27.187123', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.', 2, '[{\"changed\": {\"fields\": [\"Is present\"]}}]', 9, 1),
(126, '2026-07-27 09:14:31.129871', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.', 2, '[{\"changed\": {\"fields\": [\"Is present\"]}}]', 9, 1),
(127, '2026-07-27 09:14:34.196267', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.', 2, '[{\"changed\": {\"fields\": [\"Is present\"]}}]', 9, 1),
(128, '2026-07-27 10:52:53.512115', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with <strong>RBAC </strong>for secur', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(129, '2026-07-27 10:57:05.143945', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(130, '2026-07-27 11:01:43.513549', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <p>Designed REST APIs for timetable generation and management.</p>\r\n\r\n<p>Implemented conflict detection for classrooms, teachers, and schedules.</p>\r\n\r\n<p>Develop', 1, '[{\"added\": {}}]', 9, 1),
(131, '2026-07-27 11:02:16.415107', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed REST APIs for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and schedules.</li>\r\n	<', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(132, '2026-07-27 11:03:07.205165', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(133, '2026-07-27 11:03:31.685892', '58a7c268-812a-41b4-b1d8-d348caadb50a', 'MedibazarBD – E-commerce Platform  <ul>\r\n	<li>Developed scalable backend services using <strong>Laravel</strong>.</li>\r\n	<li>Built secure REST APIs for customer and admin panels.</li>\r\n	<li>Optimized ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(134, '2026-07-27 11:03:49.658707', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed REST APIs for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and schedules.</li>\r\n	<', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(135, '2026-07-27 11:04:18.260304', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(136, '2026-07-27 11:05:00.045399', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(137, '2026-07-27 11:05:33.051659', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(138, '2026-07-27 11:06:40.001516', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed <strong>REST APIs</strong> for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and sc', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(139, '2026-07-28 07:17:23.542350', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f', 'Full Stack Laravel Developer', 1, '[{\"added\": {}}]', 10, 1),
(140, '2026-07-28 16:28:51.588741', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced database response time from 13s to 2s through query optim', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(141, '2026-07-28 16:36:03.655956', 'f30dc10e-2e66-4d9d-96e7-f1a09644861b', 'Full Stack Software Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with <strong>RBAC </strong>for secur', 3, '', 9, 1),
(142, '2026-07-28 16:37:19.936009', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced database response time from 13s to 2s through query optim', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(143, '2026-07-28 17:56:09.726123', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p><strong>Laravel Developer with 3+</strong> years of professional experience building scalable web applications using <strong>PHP, Laravel, MySQL, Vue.js, and RESTful APIs</strong>. Experience', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(144, '2026-07-28 17:56:22.824558', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p><strong>Laravel Developer with 3+</strong> years of professional experience building scalable web applications using <strong>PHP, Laravel, MySQL, Vue.js, and RESTful APIs</strong>. Experience', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(145, '2026-07-28 17:58:40.701272', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, Livewire, REST API</p>', 2, '[]', 9, 1),
(146, '2026-07-28 17:59:11.643738', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git&nbsp;&amp; GitHub, Composer, Docker, Redis</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(147, '2026-07-28 18:00:03.280389', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git&nbsp;&amp; GitHub, Composer, Docker, Redis, Nginx</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(148, '2026-07-28 18:01:58.799889', '6439f101-7608-4f40-aff5-fd5791ec1dc4', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(149, '2026-07-28 18:02:58.014375', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(150, '2026-07-28 18:08:05.109088', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(151, '2026-07-28 18:08:29.285487', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed <strong>REST APIs</strong> for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and sc', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(152, '2026-07-28 18:09:10.364996', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(153, '2026-07-28 18:09:53.219765', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed <strong>REST APIs</strong> for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and sc', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(154, '2026-07-28 18:11:56.180155', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(155, '2026-07-28 18:56:51.267447', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p><strong>Laravel Developer with 3+</strong> years of professional experience building scalable web applications using Laravel, PHP, MySQL, Vue.js, and REST APIs. Experienced in API integration', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(156, '2026-07-28 18:59:28.463056', '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', 'B.Sc in Computer Science and Engineering  ', 1, '[{\"added\": {}}]', 9, 1),
(157, '2026-07-28 19:00:26.790138', 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'Diploma in Computer Technology  <p>Rajshahi Polytechnic Institute, 2018 - 2023</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(158, '2026-07-28 19:00:54.927050', '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', 'B.Sc in Computer Science and Engineering  <p>Ahsania mission university of science and Technology, 2023 - Present</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(159, '2026-07-28 19:43:15.114748', 'a5d47a76-a107-486d-aea2-f5a0a78fea08', 'None  <ul>\r\n	<li>Developed and maintained scalable Laravel applications following <strong>MVC architecture</strong>.</li>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</st', 1, '[{\"added\": {}}]', 9, 1),
(160, '2026-07-28 19:46:24.812311', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(161, '2026-07-28 19:46:52.775213', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(162, '2026-07-28 19:46:58.522134', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(163, '2026-07-28 19:48:10.666449', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(164, '2026-07-28 19:48:29.577470', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(165, '2026-07-28 19:48:36.072087', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(166, '2026-07-28 19:48:44.341381', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(167, '2026-07-28 19:53:39.523254', '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', 'B.Sc in Computer Science and Engineering  ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(168, '2026-07-28 19:55:19.525050', 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'Diploma in Computer Technology  ', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Startdate\", \"Enddate\", \"Organization\"]}}]', 9, 1),
(169, '2026-07-28 21:04:33.161809', 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', 'Full Stack Software engineer  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.</', 1, '[{\"added\": {}}]', 9, 1),
(170, '2026-07-28 21:07:53.206655', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <p>Designed and Developed full stack webaplication for International clientens.</p>\r\n\r\n<p>Automated recurring tasks using Laravel Scheduler.</p>\r\n\r\n<p>Deployed and maintained ap', 1, '[{\"added\": {}}]', 9, 1),
(171, '2026-07-28 21:08:34.167594', 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', 'Full Stack Software engineer  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.</', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(172, '2026-07-28 21:10:32.952321', '75227a61-e708-4a79-a754-a120e272808a', 'Senior Laravel Developer', 1, '[{\"added\": {}}]', 10, 1),
(173, '2026-07-28 21:14:16.018600', '10f84af7-e785-43a7-a917-baf05d74f3f1', 'None  <p><strong>Senior Laravel Developer with 5+</strong> years of professional experience designing, developing, and maintaining scalable web applications using <strong>PHP, Laravel, and MySQL</stro', 1, '[{\"added\": {}}]', 9, 1),
(174, '2026-07-28 21:16:05.841095', 'b6ece32e-dce6-4863-a590-4a0d5827fc45', 'None  <p><strong>Backend-Focused Full Stack Laravel Developer with 3+ years </strong>of professional experience building scalable web applications and SaaS platforms using <strong>Laravel, PHP, MySQL,', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(175, '2026-07-28 21:18:21.440521', 'fc959dc0-0a1a-44fc-ac3f-b42f7493dfb6', 'None  <p><strong>Senior Laravel Developer with 5+ </strong>years of professional experience designing, developing, and maintaining <strong>scalable web applications using PHP, Laravel, and MySQL</stro', 1, '[{\"added\": {}}]', 9, 1),
(176, '2026-07-28 21:20:12.206925', '10f84af7-e785-43a7-a917-baf05d74f3f1', 'None  <p><strong>Senior Laravel Developer with 5+</strong> years of professional experience designing, developing, and maintaining scalable web applications using <strong>PHP, Laravel, and MySQL</stro', 2, '[{\"changed\": {\"fields\": [\"Section\"]}}]', 9, 1),
(177, '2026-07-28 21:20:24.494306', 'fc959dc0-0a1a-44fc-ac3f-b42f7493dfb6', 'None  <p><strong>Senior Laravel Developer with 5+ </strong>years of professional experience designing, developing, and maintaining <strong>scalable web applications using PHP, Laravel, and MySQL</stro', 3, '', 9, 1),
(178, '2026-07-28 21:20:43.342098', '10f84af7-e785-43a7-a917-baf05d74f3f1', 'None  <p><strong>Senior Laravel Developer with 5+</strong> years of professional experience designing, developing, and maintaining scalable web applications using <strong>PHP, Laravel, and MySQL</stro', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(179, '2026-07-28 21:24:00.144284', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <p>Designed and Developed full stack webaplication for International clientens.</p>\r\n\r\n<p>Automated recurring tasks using Laravel Scheduler.</p>\r\n\r\n<p>Deployed and maintained ap', 2, '[{\"changed\": {\"fields\": [\"Enddate\"]}}]', 9, 1),
(180, '2026-07-28 21:24:45.380870', '58a7c268-812a-41b4-b1d8-d348caadb50a', 'MedibazarBD – E-commerce Platform  <ul>\r\n	<li>Developed scalable backend services using <strong>Laravel</strong>.</li>\r\n	<li>Built secure REST APIs for customer and admin panels.</li>\r\n	<li>Optimized ', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(181, '2026-07-28 21:25:11.576264', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(182, '2026-07-28 21:25:28.383608', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(183, '2026-07-28 21:25:43.977821', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(184, '2026-07-28 21:26:15.034408', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed <strong>REST APIs</strong> for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and sc', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(185, '2026-07-29 19:36:09.690162', 'e549edc1-9dab-44f9-afa3-c5bc2955668c', 'Full-Stack Software Developer - Django', 1, '[{\"added\": {}}]', 10, 1),
(186, '2026-07-29 19:37:24.878778', '2300e249-946f-4276-bccf-1034c74457f4', 'None  <p><strong>Full-Stack Software Developer with 3+ </strong>years of professional experience building scalable web applications and enterprise SaaS solutions using<strong> Python (Django), Vue.js,', 1, '[{\"added\": {}}]', 9, 1),
(187, '2026-07-29 19:39:09.610921', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>Python, Django, Django REST Framework, FastAPI,&nbsp;REST API,&nbsp;Authentication (JWT/Sanctum)</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(188, '2026-07-29 19:40:37.628539', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, HTML5, CSS3, TailwindCSS, Responsive Design,&nbsp;React.js (Basic)</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(189, '2026-07-29 19:42:34.614555', '2300e249-946f-4276-bccf-1034c74457f4', 'None  <p><strong>Full-Stack Software Developer with 3+ </strong>years of professional experience building scalable web applications and enterprise SaaS solutions using<strong> Python (Django), Vue.js,', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(190, '2026-07-29 19:43:40.354395', '2300e249-946f-4276-bccf-1034c74457f4', 'None  <p><strong>Full-Stack Software Developer with 3+ </strong>years of professional experience building scalable web applications and enterprise SaaS solutions using<strong> Python (Django), Vue.js,', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(191, '2026-07-29 19:44:10.070961', '2300e249-946f-4276-bccf-1034c74457f4', 'None  <p><strong>Full-Stack Software Developer with 3+ </strong>years of professional experience building scalable web applications and enterprise SaaS solutions using<strong> Python (Django), Vue.js,', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(192, '2026-07-29 19:46:54.127716', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1);
INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(193, '2026-07-29 19:48:13.379168', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(194, '2026-07-29 19:48:49.768151', '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:  <p>Python, Django, Django REST Framework, FastAPI,&nbsp;REST API,&nbsp;Authentication (JWT/Sanctum), PHP, Laravel</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(195, '2026-07-29 19:49:31.967287', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing wor', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(196, '2026-07-29 19:51:01.392502', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Designed and Developed full stack webaplication for International clientens.</li>\r\n	<li>Automated recurring tasks using Laravel Scheduler.</li>\r\n	<li>Deployed and mai', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(197, '2026-07-29 19:51:12.512466', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Designed and Developed full stack webaplication for International clientens.</li>\r\n	<li>Automated recurring tasks using Laravel Scheduler.</li>\r\n	<li>Deployed and mai', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(198, '2026-07-29 19:51:49.873787', 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', 'Full Stack Software engineer  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.</', 2, '[{\"changed\": {\"fields\": [\"Organization\"]}}]', 9, 1),
(199, '2026-07-29 20:39:27.835957', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a real-time collaboration platform with project reviews, threaded discussions, and team messaging.</li>\r\n	<li>Developed a scalable web application with role-based a', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(200, '2026-07-29 20:39:46.673379', 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform  <ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Develop', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(201, '2026-07-29 20:56:00.328624', 'd139e52d-e955-4417-b642-caa74a4056f2', 'Online Course Management System (Academic Project)  <ul>\r\n	<li>Built a multi-module online course platform with course enrollment, reviews, instructors, and student dashboards.</li>\r\n	<li>Used Django ', 1, '[{\"added\": {}}]', 9, 1),
(202, '2026-07-29 20:57:11.060360', 'd139e52d-e955-4417-b642-caa74a4056f2', 'Online Course Management System (Academic Project)  <ul>\r\n	<li>Built a multi-module online course platform with course enrollment, reviews, instructors, and student dashboards.</li>\r\n	<li>Used Django ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(203, '2026-07-29 21:01:46.249618', '874a6b61-58c9-4438-9bce-7a3696d653ee', 'AD Blog Platform (Academic project)  <ul>\r\n	<li>Developed a <strong>feature-rich blogging platform</strong> with Django, PostgreSQL, and Tailwind CSS.</li>\r\n	<li>Implemented <strong>RBAC</strong>, ric', 1, '[{\"added\": {}}]', 9, 1),
(204, '2026-07-29 21:02:18.389660', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(205, '2026-07-29 21:02:32.514498', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed <strong>REST APIs</strong> for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and sc', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(206, '2026-07-30 10:46:16.611951', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p><strong>Laravel Developer with 3+</strong> years of professional experience developing scalable web applications using <strong>Laravel, PHP, MySQL, REST APIs</strong>, and Git. Experienced in', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(207, '2026-07-30 10:47:11.616263', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git&nbsp;&amp; GitHub, Composer, Docker, Nginx</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(208, '2026-07-30 10:48:06.283085', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>VueJS, JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade, Tailwind CSS</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(209, '2026-07-30 10:49:07.002341', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git&nbsp;&amp; GitHub, Composer, Docker, Nginx, Reverb, Queue, Scheduler</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(210, '2026-07-30 10:49:28.241345', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, Livewire, REST API,&nbsp;MVC Architecture</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(211, '2026-07-30 10:53:53.085895', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Designed and Developed full stack webaplication for International clientens.</li>\r\n	<li>Automated recurring tasks using Laravel Scheduler.</li>\r\n	<li>Deployed and mai', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(212, '2026-07-30 10:57:48.492957', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Designed and developed full-stack web applications for international clients using Laravel and MySQL.</li>\r\n	<li>Built responsive, mobile-friendly interfaces for seam', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(213, '2026-07-30 10:59:03.109705', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Designed and developed full-stack web applications for international clients using Laravel and MySQL.</li>\r\n	<li>Built responsive user interfaces and integrated third', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(214, '2026-07-30 11:01:09.788591', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Designed and developed full-stack web applications for international clients using Laravel and MySQL.</li>\r\n	<li>Built responsive user interfaces and integrated third', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(215, '2026-07-30 11:03:06.804008', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li><strong>Designed and developed full-stack web applications for international clients using Laravel and MySQL.</strong></li>\r\n	<li><strong>Built responsive web interfa', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(216, '2026-07-30 11:04:34.562709', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Designed and developed full-stack web applications for international clients using Laravel and MySQL.</li>\r\n	<li>Built responsive web interfaces and integrated third-', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(217, '2026-07-30 11:08:08.602569', '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer  <ul>\r\n	<li>Developed full-stack web applications using <strong>Laravel, MySQL, and REST APIs</strong>.</li>\r\n	<li>Built responsive, mobile-friendly user interfaces across device', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(218, '2026-07-30 13:35:49.032937', 'a5d47a76-a107-486d-aea2-f5a0a78fea08', 'None  <ul>\r\n	<li>Developed and maintained Laravel web applications with clean, maintainable, and reusable code.</li>\r\n	<li>Built and integrated RESTful APIs, third-party services, and secure authentic', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(219, '2026-07-30 13:36:27.760143', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <ul>\r\n	<li>Backend Developer with <strong>3+ years of professional experience</strong> building scalable web applications using Laravel, PHP, MySQL, and REST APIs.</li>\r\n	<li>Experienced in deve', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(220, '2026-07-30 13:38:06.937781', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, REST API,&nbsp;MVC Architecture,&nbsp;Laravel Sanctum</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(221, '2026-07-30 13:39:13.245285', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, REST API,&nbsp;MVC Architecture,&nbsp;Laravel Sanctum, API Integration, Debugging</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(222, '2026-07-30 13:40:13.264029', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, Redis, PostgreSQL, Eloquent ORM, Database optimization</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(223, '2026-07-30 13:40:22.258983', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP, Laravel, REST API,&nbsp;MVC Architecture,&nbsp;Laravel Sanctum, API Integration, Debugging</p>', 2, '[]', 9, 1),
(224, '2026-07-30 13:43:47.566718', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <ul>\r\n	<li>Backend Developer with <strong>3+ years of professional experience</strong> building scalable web applications using Laravel, PHP, MySQL, and REST APIs.</li>\r\n	<li>Experienced in deve', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(225, '2026-07-30 13:46:12.436049', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer  <ul>\r\n	<li>Developed and maintained REST APIs powering e-commerce and booking platforms.</li>\r\n	<li>Reduced query response time from 13s to 2s across 200K+ records.<', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(226, '2026-07-30 20:35:32.208613', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p><strong>AI-First Full Stack Engineer with 3+</strong> years of professional experience <strong>building scalable SaaS applications, business automation platforms, and e-commerce solutions usi', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(227, '2026-07-30 20:36:20.569912', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP 8, Laravel, REST API,&nbsp;MVC Architecture,&nbsp;Laravel, API Integration, Debugging</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(228, '2026-07-30 20:37:48.328981', 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:  <p>PHP 8, Laravel, REST API,&nbsp;MVC Architecture,&nbsp;Laravel, API Integration, Django, Python</p>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(229, '2026-07-30 20:38:57.387964', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git&nbsp;&amp; GitHub, Composer, Nginx, Reverb, Queue, Scheduler</p>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(230, '2026-07-30 20:39:17.525799', '5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:  <p>VueJS 3, JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade, Tailwind CSS</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(231, '2026-07-30 20:40:07.433564', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p><strong>AI-First Full Stack Engineer with 3+</strong> years of professional experience building scalable SaaS applications, business automation platforms, and e-commerce solutions using Larav', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(232, '2026-07-30 20:40:28.298456', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p><strong>AI-First Full Stack Engineer with 3+</strong> years of professional experience building scalable SaaS applications, business automation platforms, and e-commerce solutions using Larav', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(233, '2026-07-30 20:42:15.764237', '0ff2aff7-7e79-42da-93af-769b9a8c7037', 'Full Stack Engineer', 1, '[{\"added\": {}}]', 10, 1),
(234, '2026-07-30 20:45:09.642506', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets, Apache,&nbsp;Reverb, Queue, Scheduler</p>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(235, '2026-07-30 20:47:11.216549', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(236, '2026-07-30 20:47:34.825532', '58a7c268-812a-41b4-b1d8-d348caadb50a', 'MedibazarBD – E-commerce Platform  <ul>\r\n	<li>Developed scalable backend services using <strong>Laravel</strong>.</li>\r\n	<li>Built secure REST APIs for customer and admin panels.</li>\r\n	<li>Optimized ', 2, '[{\"changed\": {\"fields\": [\"Variation\"]}}]', 9, 1),
(237, '2026-07-30 20:47:56.779740', '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System  <ul>\r\n	<li>Designed <strong>REST APIs</strong> for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and sc', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(238, '2026-07-30 21:34:56.067252', 'c18afd55-85dd-47ec-a87f-aee1fc89dad1', 'References', 3, '', 8, 1),
(239, '2026-07-30 21:37:03.877476', '6dc50cba-dbde-4648-92cb-221fad7b65d1', 'Md. Rakib Uzzaman  <p>IT Officer, AMUST, Phone: 01737346217, Email: rakib.uzzaman1232@gmail.com</p>', 1, '[{\"added\": {}}]', 9, 1),
(240, '2026-07-30 21:40:12.896051', 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', 'Azzam Jarad  <p>CTO Fitlynk, Phone: +962 7 9919 1990, Email: azzamjarad@gmail.com</p>', 1, '[{\"added\": {}}]', 9, 1),
(241, '2026-07-30 21:59:47.018726', 'f0004c3f-4ab9-4fa3-9602-5e44acb5c2c6', 'None  <p>Backend Developer with <strong>3+ years</strong> of professional experience building scalable web applications using <strong>PHP 8+, Laravel, REST APIs, MySQL, and Redis</strong>. Experienced', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(242, '2026-07-30 22:00:25.525234', 'c5994394-4b47-462e-9022-a02f6c635f7f', 'Backend:  <p>PHP 8+, Laravel 10/11, REST API, MVC, Eloquent ORM, Sanctum, Queue, Scheduler, Validation, Middleware</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(243, '2026-07-30 22:01:17.437824', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS, Blade, React.js (Basic)</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(244, '2026-07-30 22:02:15.599880', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git, GitHub, Composer, Postman, Redis, Nginx, DigitalOcean</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(245, '2026-07-30 22:04:09.093484', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, PostgreSQL, Database Design, Query Optimization, Migrations, Seeders, Redis</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(246, '2026-07-30 22:04:25.897026', '5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:  <p>Git, GitHub, Composer, Postman, Redis, Nginx, DigitalOcean</p>', 2, '[]', 9, 1),
(247, '2026-07-30 22:04:34.498670', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, PostgreSQL, Database Design, Query Optimization, Migrations, Seeders</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(248, '2026-07-30 22:05:18.745416', 'a184203b-62f3-4175-ba56-f3c6b4147a2b', 'None  <ul>\r\n	<li>Developed secure RESTful APIs using Laravel and Sanctum authentication.</li>\r\n	<li>Integrated payment gateways, email services, and third-party APIs into production applications.</li>', 1, '[{\"added\": {}}]', 9, 1),
(249, '2026-08-01 15:56:17.900630', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p><strong>Laravel developer with&nbsp; 2.5+ </strong>years of professional experience developing scalable web applications using Laravel, PHP, and MySQL. Experienced in designing RESTful APIs, ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(250, '2026-08-01 16:07:28.012708', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'Backend:  <p>PHP, Laravel, Python, Django, Django REST Framework, REST APIs</p>', 1, '[{\"added\": {}}]', 9, 1),
(251, '2026-08-01 16:07:54.202477', 'e35359df-f280-4fd3-8587-d47ace95291c', 'None  <p>Javascripts, Vue.js, React.js, Blade, HTML5, CSS3, Tailwind CSS</p>', 1, '[{\"added\": {}}]', 9, 1),
(252, '2026-08-01 16:08:28.043121', 'e35359df-f280-4fd3-8587-d47ace95291c', 'Frontend:  <p>Javascripts, Vue.js, React.js, Blade, HTML5, CSS3, Tailwind CSS</p>', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 9, 1),
(253, '2026-08-01 16:09:05.274236', '8b0d82ff-86d0-46f7-a2a1-bd250c546c81', 'Tools:  <p>Git, Docker, Redis, Composer, Nginx</p>', 1, '[{\"added\": {}}]', 9, 1),
(254, '2026-08-01 16:09:49.706131', '8b0d82ff-86d0-46f7-a2a1-bd250c546c81', 'Tools:  <p>Git, github, Docker, Redis, Composer, Nginx,&nbsp;ChatGPT, GitHub Copilot</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(255, '2026-08-01 16:10:25.244290', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'Backend:  <p>PHP, Laravel, Python, Django, Django REST Framework, REST APIs</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(256, '2026-08-01 16:10:31.405768', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, PostgreSQL, Database Design, Query Optimization, Migrations, Seeders</p>', 2, '[]', 9, 1),
(257, '2026-08-01 16:10:37.471409', '8b0d82ff-86d0-46f7-a2a1-bd250c546c81', 'Tools:  <p>Git, github, Docker, Redis, Composer, Nginx,&nbsp;ChatGPT, GitHub Copilot</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(258, '2026-08-01 16:10:43.901062', 'e35359df-f280-4fd3-8587-d47ace95291c', 'Frontend:  <p>Javascripts, Vue.js, React.js, Blade, HTML5, CSS3, Tailwind CSS</p>', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 9, 1),
(259, '2026-08-01 16:11:45.833018', 'a5d47a76-a107-486d-aea2-f5a0a78fea08', 'None  <ul>\r\n	<li>Developed and maintained scalable Laravel applications following MVC architecture.</li>\r\n	<li>Designed and integrated RESTful APIs for web and mobile applications.</li>\r\n	<li>Optimize', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(260, '2026-08-05 11:37:19.482325', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e', 'PHP developer', 1, '[{\"added\": {}}]', 10, 1),
(261, '2026-08-05 11:38:32.265485', 'b07d1d57-dd29-4b50-8275-9bac9e02a684', 'None  <p>PHP Software developer with 3<strong>+ years of experience</strong> developing scalable web applications using <strong>PHP, Laravel, CodeIgniter, MySQL, and RESTful APIs</strong>. Experienced', 1, '[{\"added\": {}}]', 9, 1),
(262, '2026-08-05 11:42:47.979811', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'Backend:  <p>PHP, Laravel, RESTful API Development,&nbsp;Object-Oriented Programming (OOP),&nbsp;Authentication (JWT/Sanctum),&nbsp;API Integration</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(263, '2026-08-05 16:01:45.237612', 'c2391e63-a1c9-40bd-b962-5a62478e63a5', 'S. M. Emamul Arefin  <p>System Administrator, ICC Communication LTD.,<br />\r\nPhone: 01722-538563, Email: earefin2008@gmail.com</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(264, '2026-08-05 16:02:01.695176', '99adad7d-4971-4e0d-b9e1-042806bde1c2', 'MD Minhazul Alam Chowdhury  <p>Mid Senior Level Python Developer, Infinitibit LTD.,<br />\r\nPhone: +8801891798387, Email: minhazchowdhury810@gmail.com</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(265, '2026-08-05 16:02:25.726464', 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', 'Azzam Jarad  <p>CTO, Fitlynk, Phone: +962 7 9919 1990, Email: azzamjarad@gmail.com</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(266, '2026-08-05 16:02:49.202589', '6dc50cba-dbde-4648-92cb-221fad7b65d1', 'Md. Rakib Uzzaman  <p>IT Officer, AMUST,<br />\r\nPhone: +8801737346217, Email: rakib.uzzaman1232@gmail.com</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(267, '2026-08-05 17:50:35.749525', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p style=\"text-align:justify\"><strong>Laravel developer with&nbsp; 2.5+ </strong>years of professional experience developing scalable web applications using Laravel, PHP, and MySQL. Experienced ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(268, '2026-08-05 17:50:49.674394', 'b07d1d57-dd29-4b50-8275-9bac9e02a684', 'None  <p style=\"text-align:justify\">PHP Software developer with 3<strong>+ years of experience</strong> developing scalable web applications using <strong>PHP, Laravel, CodeIgniter, MySQL, and RESTful', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(269, '2026-08-05 20:02:24.808051', '5f7f9be7-e01d-4379-bd5f-e58d46ed308a', 'None  <p style=\"text-align:justify\">Backend-focused Laravel Developer with 4.5+ years of experience designing, developing, and maintaining secure, scalable, and high-performance web applications. Prof', 1, '[{\"added\": {}}]', 9, 1),
(270, '2026-08-05 20:14:18.367808', '54c777ca-f9cd-419d-b5d1-c8a249db9e62', 'None  <ul>\r\n	<li>Developed and maintained Laravel web applications using MVC architecture.</li>\r\n	<li>Built RESTful APIs for web and mobile applications.</li>\r\n	<li>Developed responsive interfaces wit', 1, '[{\"added\": {}}]', 9, 1),
(271, '2026-08-05 20:17:36.037119', '5f7f9be7-e01d-4379-bd5f-e58d46ed308a', 'None  <p style=\"text-align:justify\"><strong>Full Stack Laravel Developer</strong> with 4.5+ years of experience building secure, scalable, and high-performance web applications. Skilled in PHP, Larave', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(272, '2026-08-05 20:20:12.416374', '820944d9-a79f-40b2-a68c-d636dbeadf3d', 'Backend:  <p>PHP, Python, SQL, Laravel, Django, RESTful APIs, Eloquent ORM, Laravel Sanctum, Authentication &amp; Authorization, Queues &amp; Jobs</p>', 1, '[{\"added\": {}}]', 9, 1),
(273, '2026-08-05 20:20:43.785028', 'e5f06dd3-35cf-4896-9818-7eb246c2b60b', 'Frontend:  <p>Vue.js, React (Basic), HTML5, CSS3, Tailwind CSS, Bootstrap</p>', 1, '[{\"added\": {}}]', 9, 1),
(274, '2026-08-05 20:21:12.768427', 'd78edfae-160e-475e-be99-733d862f44d3', 'Database:  <p>MySQL, MariaDB, PostgreSQL</p>', 1, '[{\"added\": {}}]', 9, 1),
(275, '2026-08-05 20:22:13.798181', '0d4cddd8-309f-465a-9808-966976642433', 'API Integration:  <p>REST APIs, Payment Gateway Integration, Third-Party APIs</p>', 1, '[{\"added\": {}}]', 9, 1),
(276, '2026-08-05 20:23:00.044668', 'c28d8fce-e305-4afe-9d63-2f5e7a572d81', 'Tools:  <p>Git, GitHub, Docker, CI/CD, Composer, Redis, Nginx, Linux</p>', 1, '[{\"added\": {}}]', 9, 1),
(277, '2026-08-05 20:23:46.497144', '820944d9-a79f-40b2-a68c-d636dbeadf3d', 'Backend:  <p>PHP, Python, SQL, Laravel, Django, RESTful APIs, Eloquent ORM, Laravel Sanctum, Authentication &amp; Authorization, Queues &amp; Jobs,&nbsp;MVC, Object-Oriented Programming (OOP), Reposit', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(278, '2026-08-05 20:24:03.888398', 'c28d8fce-e305-4afe-9d63-2f5e7a572d81', 'Tools:  <p>Git, GitHub, Docker, Composer, Redis, Nginx</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(279, '2026-08-05 20:24:28.942270', '2d6c5e2e-b455-42b3-b729-3e8caa16e96d', 'Testing & Performance:  <p>Query Optimization, Database Indexing, Caching, Eager Loading, Debugging, Performance Optimization</p>', 1, '[{\"added\": {}}]', 9, 1),
(280, '2026-08-07 05:34:51.488759', '6f61b341-bdc8-4f1b-9fb8-76b4ec548bcb', 'None  <p>Backend Software Engineer with <strong>4.5+ years of experience</strong> developing scalable web applications using Laravel, PHP, and modern backend technologies. Strong expertise in RESTful ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(281, '2026-08-07 05:36:04.904794', 'f07e376f-871d-47d3-a147-ffe559431fc4', 'Backend:  <p>Laravel, PHP 8+, RESTful APIs, MVC, OOP</p>', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Description\"]}}]', 9, 1),
(282, '2026-08-07 05:36:41.064541', '3a619188-6dac-4177-a478-eb221a542d83', 'Frontend:  <p>MySQL, PostgreSQL, Eloquent ORM, Query Optimization, Redis, Queues, Jobs, Scheduling</p>', 1, '[{\"added\": {}}]', 9, 1),
(283, '2026-08-07 05:37:09.415219', '3a619188-6dac-4177-a478-eb221a542d83', 'Database:  <p>MySQL, PostgreSQL, Eloquent ORM, Query Optimization, Redis, Queues, Jobs, Scheduling</p>', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 9, 1),
(284, '2026-08-07 05:37:56.772726', '38ba3fa5-0b56-4a7d-a4ad-28d2c0e1af51', 'Frontend:  <p>Vue.js, JavaScript, HTML, CSS</p>', 1, '[{\"added\": {}}]', 9, 1),
(285, '2026-08-07 05:39:01.786768', 'bad34324-0f8a-4adb-9c50-21737b901021', 'Tools:  <p>Git, Docker,&nbsp;CI/CD <em>(<em>Basic knowledge &amp; willing to learn</em>), AWS <em>(Basic knowledge &amp; willing to learn)</em></em></p>', 1, '[{\"added\": {}}]', 9, 1),
(286, '2026-08-07 05:39:24.541822', 'f07e376f-871d-47d3-a147-ffe559431fc4', 'Backend:  <p>Laravel, PHP 8+, RESTful APIs, MVC, OOP,&nbsp;Design Patterns, SOLID Principles, Performance Optimization</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(287, '2026-08-07 05:39:53.895936', 'bad34324-0f8a-4adb-9c50-21737b901021', 'Tools:  <p>Git, Docker,&nbsp;Laravel Sanctum, Passport, CI/CD <em>(<em>Basic knowledge &amp; willing to learn</em>), AWS <em>(Basic knowledge &amp; willing to learn)</em></em></p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(288, '2026-08-07 05:41:57.247206', '641dba21-18c3-4d39-8d9d-f3ed06504e9b', 'None  <ul>\r\n	<li><strong>4.5+ years</strong> of professional backend development with Laravel &amp; PHP.</li>\r\n	<li>Built scalable REST APIs and backend systems for web applications.</li>\r\n	<li>Optimi', 1, '[{\"added\": {}}]', 9, 1),
(289, '2026-08-07 05:43:27.416692', '6f61b341-bdc8-4f1b-9fb8-76b4ec548bcb', 'None  <p>Backend Software Engineer with <strong>4.5+ years of experience</strong> developing scalable web applications using Laravel, PHP, and modern backend technologies. Strong expertise in RESTful ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(290, '2026-08-07 20:24:11.066973', 'f0004c3f-4ab9-4fa3-9602-5e44acb5c2c6', 'None  <p style=\"text-align:justify\">Backend Developer with <strong>3 years of professional experience</strong> building scalable web applications using <strong>Laravel, Django, PHP, and Python</strong', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(291, '2026-08-07 20:25:58.838868', 'a184203b-62f3-4175-ba56-f3c6b4147a2b', 'None  <ul>\r\n	<li>Developed scalable backend applications using Laravel and Django.</li>\r\n	<li>Designed and integrated secure RESTful APIs and third-party services.</li>\r\n	<li>Built AI-powered features', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(292, '2026-08-07 20:27:06.930673', 'c5994394-4b47-462e-9022-a02f6c635f7f', 'Backend:  <p>PHP, Python, JavaScript, SQL,&nbsp;Laravel, Django, Django REST Framework</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(293, '2026-08-07 20:27:35.630299', '2906fe32-719b-4022-9130-39efcd89989f', 'API Development:  <p>REST API Design, Authentication (JWT/Sanctum), API Integration, OpenAI API</p>', 1, '[{\"added\": {}}]', 9, 1),
(294, '2026-08-11 06:31:31.106165', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p style=\"text-align:justify\"><strong>Laravel developer with&nbsp; 4+ </strong>years of professional experience developing scalable web applications using Laravel, PHP, and MySQL. Experienced in', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(295, '2026-08-11 06:32:02.322887', 'e35359df-f280-4fd3-8587-d47ace95291c', 'Frontend:  <p>Javascripts, Vue.js, React.js(basic), Blade, HTML5, CSS3, Tailwind CSS</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(296, '2026-08-11 06:35:23.531801', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p style=\"text-align:justify\">Laravel Developer with 4+ years of experience building scalable web applications using Laravel, PHP, and MySQL. Skilled in RESTful API development, database optimiz', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(297, '2026-08-11 06:36:41.420734', '2102874d-9587-4664-a241-e1ef7670979a', 'None  <p style=\"text-align:justify\"><strong>Laravel Developer with 4+</strong> years of experience building scalable web applications using Laravel, PHP, and MySQL. Skilled in RESTful API development,', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(298, '2026-08-11 06:59:03.993565', '94a44264-9747-4e2b-87b3-a5ecfb821206', 'Signal and Telecommunication Engineering Department  ', 1, '[{\"added\": {}}]', 9, 1),
(299, '2026-08-11 06:59:26.494684', '94a44264-9747-4e2b-87b3-a5ecfb821206', 'Signal and Telecommunication Engineering Department  ', 2, '[{\"changed\": {\"fields\": [\"Organization\"]}}]', 9, 1),
(300, '2026-08-11 06:59:51.696174', '94a44264-9747-4e2b-87b3-a5ecfb821206', 'Signal and Telecommunication Engineering Department  <p>Bangladesh Railway</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(301, '2026-08-11 09:02:55.290304', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p>Laravel / PHP Developer with <strong>3 years of professional experience</strong> building web applications and RESTful APIs using Laravel, PHP, MySQL, and JavaScript. Strong understanding of ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(302, '2026-08-11 16:01:22.720996', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p>PHP/Laravel Backend Developer with <strong>3+ years of professional experience</strong> building, maintaining, and optimizing scalable web applications and RESTful APIs. Strong expertise in <', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(303, '2026-08-11 16:02:09.384595', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p style=\"text-align:justify\">PHP/Laravel Backend Developer with <strong>3+ years of professional experience</strong> building, maintaining, and optimizing scalable web applications and RESTful ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(304, '2026-08-11 16:05:49.355275', 'f3f06c9a-95e1-48f8-b0dc-343f63987c79', 'None  <p><strong>Backend:</strong> PHP, Laravel, CodeIgniter, RESTful APIs, MVC</p>\r\n\r\n<p><strong>Database:</strong> MySQL, PostgreSQL, MongoDB, Eloquent ORM</p>\r\n\r\n<p><strong>Performance:</strong> Qu', 1, '[{\"added\": {}}]', 9, 1),
(305, '2026-08-11 16:08:04.434222', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(306, '2026-08-11 16:10:51.710263', '6439f101-7608-4f40-aff5-fd5791ec1dc4', 'None  <ul>\r\n	<li>Built and maintained scalable <strong>Laravel applications and REST APIs</strong>.</li>\r\n	<li>Optimized <strong>MySQL queries and API performance</strong> for production systems.</li>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(307, '2026-08-11 16:11:57.337416', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p style=\"text-align:justify\">PHP/Laravel Backend Developer with <strong>3+ years of experience</strong> building scalable web applications and RESTful APIs. Skilled in <strong>PHP, Laravel, MyS', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(308, '2026-08-11 16:13:07.871835', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p style=\"text-align:justify\">PHP/Laravel Backend Developer with <strong>3+ years of experience</strong> building scalable web applications and RESTful APIs. Skilled in <strong>PHP, Laravel, MyS', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(309, '2026-08-14 17:33:05.664833', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91', 'Django software developer - devxhub', 1, '[{\"added\": {}}]', 10, 1),
(310, '2026-08-14 17:33:08.509946', 'ea9cb0ea-1d4a-482b-859a-71270d5dff2c', 'None  <p style=\"text-align:justify\"><strong>Django Software Developer with 2.5+ years of professional experience</strong> building scalable web applications and RESTful APIs using Python, Django, and ', 1, '[{\"added\": {}}]', 9, 1),
(311, '2026-08-14 17:39:07.069792', '0eebb934-cb52-4803-bb85-30d88433342b', 'None  <h4><strong>Backend:</strong> Python, Django, Django REST Framework, FastAPI,&nbsp;REST API,&nbsp;Authentication (JWT/Sanctum), PHP, Laravel</h4>\r\n\r\n<h4><strong>Frontend:</strong> Javascripts, V', 1, '[{\"added\": {}}]', 9, 1),
(312, '2026-08-14 17:40:22.050650', '0eebb934-cb52-4803-bb85-30d88433342b', 'None  <p><strong>Backend:</strong> Python, Django, Django REST Framework, FastAPI,&nbsp;REST API,&nbsp;Authentication (JWT/Sanctum), PHP, Laravel</p>\r\n\r\n<p><strong>Frontend:</strong> Javascripts, Vue.', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(313, '2026-08-14 17:41:16.008663', '0eebb934-cb52-4803-bb85-30d88433342b', 'None  <p><strong>Backend:</strong> Python, Django, Django REST Framework, FastAPI,&nbsp;REST API, JWT Authentication, PHP, Laravel</p>\r\n\r\n<p><strong>Frontend:</strong> Javascripts, Vue.js, React.js(ba', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(314, '2026-08-14 17:41:40.308569', '0eebb934-cb52-4803-bb85-30d88433342b', 'None  <p><strong>Backend:</strong> Python, Django, DRF, FastAPI,&nbsp;REST API, JWT Authentication, PHP, Laravel</p>\r\n\r\n<p><strong>Frontend:</strong> Javascripts, Vue.js, React.js(basic), Blade, HTML5', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(315, '2026-08-14 17:45:05.403681', '6dc50cba-dbde-4648-92cb-221fad7b65d1', 'Md. Rakib Uzzaman  <p>IT Officer, Ahsania Mission University of Science&nbsp;&amp;&nbsp;Technology,<br />\r\nPhone: +8801737346217, Email: rakib.uzzaman1232@gmail.com</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(316, '2026-08-14 17:46:38.483192', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Optimized <strong>Django/MySQL queries</strong>, eliminating N+1 issues and reducing response time by <strong>50%+</strong>.</li>\r\n	<li>Reduced query time from <strong>13s to 2s</stro', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(317, '2026-08-14 18:17:00.857173', '0eebb934-cb52-4803-bb85-30d88433342b', 'None  <p><strong>Backend:</strong> Python, Django, DRF, FastAPI,&nbsp;REST API, JWT Authentication, PHP, Laravel</p>\r\n\r\n<p><strong>Frontend:</strong> Javascripts, Vue.js, React.js(basic), Blade, HTML5', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(318, '2026-08-14 18:17:34.901154', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Optimized <strong>Django/MySQL queries</strong>, eliminating N+1 issues and reducing response time by <strong>50%+</strong>.</li>\r\n	<li>Reduced query time from <strong>13s to 2s</stro', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(319, '2026-08-14 18:18:31.098087', '11397b18-a8cd-40f5-afbc-ac18f625d311', 'None  <ul>\r\n	<li>Optimized <strong>Django/MySQL queries</strong>, eliminating N+1 issues and reducing response time by <strong>50%+</strong>.</li>\r\n	<li>Reduced query time from <strong>13s to 2s</stro', 2, '[]', 9, 1),
(320, '2026-08-14 18:18:49.837424', '0eebb934-cb52-4803-bb85-30d88433342b', 'None  <ul>\r\n	<li><strong>Backend:</strong> Python, Django, DRF, FastAPI,&nbsp;REST API, JWT Authentication, PHP, Laravel</li>\r\n	<li><strong>Frontend:</strong> Javascripts, Vue.js, React.js(basic), Bla', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(321, '2026-08-14 18:20:34.892441', '26a56568-24ef-4dd0-891c-79c121511838', 'None  <p style=\"text-align:justify\">PHP/Laravel Backend Developer with 4.5<strong>+ years of experience</strong> building scalable web applications and RESTful APIs. Strong knowledge of <strong>PHP, L', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(322, '2026-08-14 18:21:36.836006', 'f3f06c9a-95e1-48f8-b0dc-343f63987c79', 'None  <ul>\r\n	<li><strong>Backend:</strong> PHP, Laravel, Django, REST APIs</li>\r\n	<li><strong>Database:</strong> MySQL, PostgreSQL, MongoDB</li>\r\n	<li><strong>Frontend:</strong> JavaScript, Vue.js, HT', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(323, '2026-08-17 15:16:00.962932', '94a44264-9747-4e2b-87b3-a5ecfb821206', 'Signal and Telecommunication Engineering Department  <p>Bangladesh Railway</p>', 2, '[{\"changed\": {\"fields\": [\"Startdate\", \"Enddate\"]}}]', 9, 1),
(324, '2026-08-17 15:19:46.613923', '04f44c89-0057-4182-b47a-f9436035a3d0', 'Web Design and Developmet  <p>Mubin LImited</p>', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Description\", \"Startdate\", \"Enddate\", \"Organization\"]}}]', 9, 1),
(325, '2026-08-17 15:22:08.283807', '9a489930-1c46-42d9-8048-faa930837307', 'Full Stack Web Development with Python, Django, React & AI  <p>Ostad</p>', 1, '[{\"added\": {}}]', 9, 1),
(326, '2026-08-17 18:00:51.389133', 'b07d1d57-dd29-4b50-8275-9bac9e02a684', 'None  <p style=\"text-align:justify\">PHP/Laravel Backend Developer with <strong>4+ years of hands-on software development experience</strong> building scalable web applications, RESTful APIs, e-commerc', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(327, '2026-08-17 18:01:11.288820', '91b98fbc-e275-4cbb-803f-e55047918250', 'Tools:  <p>Git, Postman, DigitalOcean, CPanel, WebSockets, Apache,&nbsp;Reverb, Queue, Scheduler</p>', 3, '', 9, 1),
(328, '2026-08-17 18:01:18.299591', 'e35359df-f280-4fd3-8587-d47ace95291c', 'Frontend:  <p>Javascripts, Vue.js, React.js(basic), Blade, HTML5, CSS3, Tailwind CSS</p>', 3, '', 9, 1),
(329, '2026-08-17 18:01:23.037191', 'b32ea991-9ac6-48ec-8dbc-893f0dedb0ce', 'Database:  <p>MySQL, PostgreSQL, Database Design, Query Optimization, Migrations, Seeders</p>', 3, '', 9, 1),
(330, '2026-08-17 18:01:34.150750', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'Backend:  <p><strong>Backend:</strong> PHP, Laravel, CodeIgniter, Python, Django, Django REST Framework<br />\r\n<strong>API Development:</strong> REST APIs, API Integration, Authentication, Authorizati', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(331, '2026-08-17 18:02:04.530690', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'None  <p><strong>Backend:</strong> PHP, Laravel, CodeIgniter, Python, Django, Django REST Framework<br />\r\n<strong>API Development:</strong> REST APIs, API Integration, Authentication, Authorization, ', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 9, 1),
(332, '2026-08-17 18:02:55.388761', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'None  <ul>\r\n	<li><strong>Backend:</strong> PHP, Laravel, CodeIgniter, Python, Django, Django REST Framework</li>\r\n	<li><strong>API Development:</strong> REST APIs, API Integration, Authentication, Aut', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(333, '2026-08-17 18:03:10.567539', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'None  <p><strong>Backend:</strong> PHP, Laravel, CodeIgniter, Python, Django, Django REST Framework</p>\r\n\r\n<p><strong>API Development:</strong> REST APIs, API Integration, Authentication, Authorizatio', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(334, '2026-08-17 18:03:51.382395', '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'None  <p><strong>Backend:</strong> PHP, Laravel, CodeIgniter, Python, Django, Django REST Framework</p>\r\n\r\n<p><strong>API Development:</strong> REST APIs, API Integration, Authentication, Authorizatio', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(335, '2026-08-17 18:07:00.173564', 'a5d47a76-a107-486d-aea2-f5a0a78fea08', 'None  <ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+ records</strong> through query optimization and indexing.</li>\r\n	<li>Built scalable REST APIs using <strong>Larave', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(336, '2026-08-17 18:08:29.823582', 'b07d1d57-dd29-4b50-8275-9bac9e02a684', 'None  <p style=\"text-align:justify\">Worked as a PHP/Laravel Backend Developer on MedibazarBD, an e-commerce platform, developing RESTful APIs, core business logic, authentication, product and order ma', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(337, '2026-08-17 18:09:55.727708', 'b07d1d57-dd29-4b50-8275-9bac9e02a684', 'None  <p style=\"text-align:justify\">PHP/Laravel Backend Developer with <strong>5+ years of experience</strong> building scalable web applications and RESTful APIs. Strong expertise in <strong>PHP, Lar', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(338, '2026-08-17 18:11:56.812654', '248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform  <ul>\r\n	<li>Built a <strong>real-time collaboration and messaging platform</strong> using Laravel, Redis, and Reverb WebSockets.</li>\r\n	<li>Implemented <strong>threaded discussions, ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(339, '2026-08-17 18:14:20.959109', '58a7c268-812a-41b4-b1d8-d348caadb50a', 'MedibazarBD – E-commerce Platform  <ul>\r\n	<li>Developed scalable <strong>backend services and RESTful APIs using Laravel</strong> for customer and admin applications.</li>\r\n	<li>Implemented secure <st', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(340, '2026-08-17 18:58:39.552802', '9a489930-1c46-42d9-8048-faa930837307', 'Full Stack Web Development with Python, Django, React & AI  ', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Organization\"]}}]', 9, 1),
(341, '2026-08-17 18:58:46.861886', '04f44c89-0057-4182-b47a-f9436035a3d0', 'Web Design and Developmet  ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(342, '2026-08-17 18:58:56.122790', '94a44264-9747-4e2b-87b3-a5ecfb821206', 'Signal and Telecommunication Engineering Department  ', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(343, '2026-08-17 19:12:18.385997', '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer  <ul>\r\n	<li>Developed and maintained <strong>REST APIs</strong> powering e-commerce and booking platforms.</li>\r\n	<li>Designed backend business logic for booking work', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(344, '2026-08-17 19:13:55.367594', 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'Diploma in Computer Technology  ', 2, '[{\"changed\": {\"fields\": [\"Startdate\"]}}]', 9, 1),
(345, '2026-08-17 19:16:23.397035', 'ea9cb0ea-1d4a-482b-859a-71270d5dff2c', 'None  <p style=\"text-align:justify\"><strong>Django/Python Backend Developer</strong> experienced in building scalable web applications and <strong>RESTful APIs using Python, Django, and Django REST Fr', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(346, '2026-08-17 19:16:23.431222', 'ea9cb0ea-1d4a-482b-859a-71270d5dff2c', 'None  <p style=\"text-align:justify\"><strong>Django/Python Backend Developer</strong> experienced in building scalable web applications and <strong>RESTful APIs using Python, Django, and Django REST Fr', 2, '[]', 9, 1),
(347, '2026-08-17 19:17:14.326077', 'ea9cb0ea-1d4a-482b-859a-71270d5dff2c', 'None  <p style=\"text-align:justify\"><strong>Django/Python Backend Developer</strong> experienced in building scalable web applications and <strong>RESTful APIs</strong> using Python, <strong>Django</s', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(348, '2026-08-17 20:28:57.879459', 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', 'Full Stack Software engineer/Consultant  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 9, 1),
(349, '2026-08-17 20:29:51.178651', 'f0004c3f-4ab9-4fa3-9602-5e44acb5c2c6', 'None  <p style=\"text-align:justify\">Backend Engineer with 3+ years of experience building scalable web applications, RESTful APIs, and backend services using PHP/Laravel and Python/Django. Experienced', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(350, '2026-08-17 20:30:37.195326', 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', 'Full Stack Software Consultant (Part time)  <ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure acc', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 9, 1),
(351, '2026-08-17 20:31:33.285061', '38ba3fa5-0b56-4a7d-a4ad-28d2c0e1af51', 'None  <p><strong>Backend:</strong> PHP, Laravel, Python, Django, REST APIs</p>\r\n\r\n<p><strong>Database:</strong> MySQL, PostgreSQL, MongoDB</p>\r\n\r\n<p><strong>Caching &amp; Queues:</strong> Redis, Larav', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Description\"]}}]', 9, 1),
(352, '2026-08-17 20:32:43.824727', '2906fe32-719b-4022-9130-39efcd89989f', 'None  <p><strong>Backend:</strong> PHP, Laravel, Python, Django, REST APIs</p>\r\n\r\n<p><strong>Database:</strong> MySQL, PostgreSQL, MongoDB</p>\r\n\r\n<p><strong>Caching &amp; Queues:</strong> Redis, Larav', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Description\"]}}]', 9, 1),
(353, '2026-09-19 07:23:21.453651', '5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:  <p>Vue.js, JavaScript, TailwindCSS, Blade, React.js</p>', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(354, '2026-09-19 07:24:26.272660', '641dba21-18c3-4d39-8d9d-f3ed06504e9b', 'None  <ul>\r\n	<li>Built scalable REST APIs and backend systems for web applications.</li>\r\n	<li>Optimized complex SQL queries, reducing response times and improving application performance.</li>\r\n	<li>', 2, '[{\"changed\": {\"fields\": [\"Description\", \"Variation\"]}}]', 9, 1),
(355, '2026-09-19 08:04:24.800903', 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform  <ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database querie', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 9, 1),
(356, '2026-09-19 08:07:15.980467', 'b7f9417e-f145-4c73-aeb7-2fec57d7746a', 'Certification', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 8, 1),
(357, '2026-09-19 08:07:30.697053', 'b7f9417e-f145-4c73-aeb7-2fec57d7746a', 'Certification', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 8, 1),
(358, '2026-09-19 08:07:50.287372', 'b7f9417e-f145-4c73-aeb7-2fec57d7746a', 'Certification', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 8, 1),
(359, '2026-09-19 08:08:22.928121', '8b0e323a-4d16-43f7-a906-1d9597799365', 'Experience', 2, '[{\"changed\": {\"fields\": [\"Order\"]}}]', 8, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'group'),
(3, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'resume', 'profile'),
(8, 'resume', 'section'),
(9, 'resume', 'sectionitem'),
(10, 'resume', 'variation'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-07-23 17:52:29.858911'),
(2, 'auth', '0001_initial', '2026-07-23 17:52:29.909839'),
(3, 'admin', '0001_initial', '2026-07-23 17:52:29.927173'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-07-23 17:52:29.935382'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-07-23 17:52:29.941735'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-07-23 17:52:29.960397'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-07-23 17:52:29.968693'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-07-23 17:52:29.976628'),
(9, 'auth', '0004_alter_user_username_opts', '2026-07-23 17:52:29.983057'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-07-23 17:52:29.992236'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-07-23 17:52:29.992752'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-07-23 17:52:30.001015'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-07-23 17:52:30.009191'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-07-23 17:52:30.016829'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-07-23 17:52:30.024715'),
(16, 'auth', '0011_update_proxy_permissions', '2026-07-23 17:52:30.030913'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-07-23 17:52:30.038993'),
(18, 'resume', '0001_initial', '2026-07-23 17:54:21.994933'),
(19, 'sessions', '0001_initial', '2026-07-23 17:54:21.999821'),
(20, 'resume', '0002_alter_sectionitem_title', '2026-07-24 09:47:44.500986'),
(21, 'resume', '0003_sectionitem_order', '2026-07-24 17:45:51.106155'),
(22, 'resume', '0004_sectionitem_is_present_sectionitem_organization', '2026-07-24 18:49:21.887231');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('9rc026g9894at2fl1r1uswcy52kx1mld', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1wnaBg:PCFlsbVDf30zTdIEO1d46XMZdra1MDAKtu9_JAXwPpo', '2026-08-08 11:05:00.523839'),
('bn52xnlbkd1i7cfdf2qzqfxiv6x39o9k', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1wmyDU:rvwuAAjIwYwAcQIopwJGodHbTMjSt1iQmMiRnX6TFVU', '2026-08-06 18:32:20.045517'),
('bpyt8lz5tza9yyyu8i4tbre1w7igp137', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1wnaAT:kG3uANairta67t4rwz9oAeaVnAnZSzLPUaAk4U2Rmu0', '2026-08-08 11:03:45.339469'),
('iqs2kj6jhexgehu4yl7a34mpjgc5mowz', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1wnJyW:0-FHWHXr4SX_aNF4NFEv2fUFELThyu-yWcxta78XbtE', '2026-08-07 17:46:20.026473'),
('kiuzt92fbiwaekjr50bpv9s9af9uqgw0', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1x7pOD:NDuqAczR0eQlf02F-1buhn1lcVt1EIH_GmLq_gfGnoM', '2026-10-03 07:21:37.055070'),
('q5suu60f4v02521liww1i4l56hfhtgdk', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1wtg05:WcIQn5mBjOCXj1yKAB86uU90j0-mVKhgWq3Jbg-1qm0', '2026-08-25 06:30:13.452022'),
('redywdfmsda9c1guayoxan81p0bdljnp', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1woHSx:h0VlpIYI-Y_3TqPVCdcmHxTHmk1w9O1TKfc2W3CDG8U', '2026-08-10 09:17:43.581203'),
('rqz7816il9mi7s1si11hj483b85xebst', '.eJxVjDsOwjAQRO_iGlle_01JnzNYa6-DA8iR4qRC3J1ESgHVSPPezJtF3NYat16WOBG7MmCX3y5hfpZ2AHpgu888z21dpsQPhZ-082Gm8rqd7t9BxV73dSJtFUklRxGyE0IApGyQBI7SOGWD1wEE-ODsHtobBAfKS0mpaEiefb6zjDY3:1x0luz:6uKOiQd61kg_10qp5q4uITEsAvAgfoIuzX2WdU5gCDM', '2026-09-13 20:14:17.828506');

-- --------------------------------------------------------

--
-- Table structure for table `profile`
--

CREATE TABLE `profile` (
  `id` uuid NOT NULL,
  `name` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `github` varchar(200) DEFAULT NULL,
  `linkedin` varchar(200) DEFAULT NULL,
  `portfolio` varchar(200) DEFAULT NULL,
  `remote_ready` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `profile`
--

INSERT INTO `profile` (`id`, `name`, `title`, `description`, `location`, `phone`, `email`, `github`, `linkedin`, `portfolio`, `remote_ready`) VALUES
('0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'Azadul Islam', 'Backend Developer', '', 'Binodpur, Rajshahi, Bangladesh', '+8801601026191', 'azadkh92558@gmail.com', 'https://github.com/Azadulislam', 'https://www.linkedin.com/in/azadul-islam-ai/', 'https://azadulislam.top/', 1);

-- --------------------------------------------------------

--
-- Table structure for table `profile_section`
--

CREATE TABLE `profile_section` (
  `id` bigint(20) NOT NULL,
  `profile_id` uuid NOT NULL,
  `section_id` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `profile_section`
--

INSERT INTO `profile_section` (`id`, `profile_id`, `section_id`) VALUES
(1, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '8b0e323a-4d16-43f7-a906-1d9597799365'),
(3, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381'),
(6, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '8c88df65-4458-42a7-84a1-247820ee0730'),
(15, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'b7f9417e-f145-4c73-aeb7-2fec57d7746a'),
(14, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '446d7558-bfec-4c42-a670-5bff275526dd'),
(17, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '95e7f001-759f-4f5e-a422-80bfc41ecc22'),
(2, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6'),
(11, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'f2d46ada-8da0-4200-ad79-ee26ebb2e853'),
(5, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '36b502eb-47c8-4a43-a0f9-fec13166d764');

-- --------------------------------------------------------

--
-- Table structure for table `profile_variation`
--

CREATE TABLE `profile_variation` (
  `id` bigint(20) NOT NULL,
  `profile_id` uuid NOT NULL,
  `variation_id` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `profile_variation`
--

INSERT INTO `profile_variation` (`id`, `profile_id`, `variation_id`) VALUES
(5, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(4, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(1, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(7, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(10, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(12, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(6, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(8, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '75227a61-e708-4a79-a754-a120e272808a'),
(9, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(2, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(11, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(3, '0b9d1fb8-3a3b-44e3-8563-88fe4143c3e3', '4e081ebf-a8f7-4b44-926b-f1441c809e9b');

-- --------------------------------------------------------

--
-- Table structure for table `section`
--

CREATE TABLE `section` (
  `id` uuid NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `order` int(11) DEFAULT NULL,
  `key` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `section`
--

INSERT INTO `section` (`id`, `title`, `description`, `order`, `key`) VALUES
('8b0e323a-4d16-43f7-a906-1d9597799365', 'Experience', '', 5, 'experience'),
('e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 'Projects', '', 5, 'projects'),
('8c88df65-4458-42a7-84a1-247820ee0730', 'Education', '', 6, 'education'),
('b7f9417e-f145-4c73-aeb7-2fec57d7746a', 'Certification', '', 4, 'certification'),
('446d7558-bfec-4c42-a670-5bff275526dd', 'Tools and Technology', '', 2, 'tools_and_technology'),
('95e7f001-759f-4f5e-a422-80bfc41ecc22', 'Reference', '', 9, 'reference'),
('ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 'Key Achievements', '', 3, 'technical_highlights'),
('f2d46ada-8da0-4200-ad79-ee26ebb2e853', 'Summery', '', 1, 'summery'),
('36b502eb-47c8-4a43-a0f9-fec13166d764', 'Language', '', 7, 'language');

-- --------------------------------------------------------

--
-- Table structure for table `section_item`
--

CREATE TABLE `section_item` (
  `id` uuid NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `link` varchar(200) DEFAULT NULL,
  `startdate` date DEFAULT NULL,
  `enddate` date DEFAULT NULL,
  `section_id` uuid NOT NULL,
  `order` int(11) DEFAULT NULL,
  `is_present` tinyint(1) NOT NULL,
  `organization` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `section_item`
--

INSERT INTO `section_item` (`id`, `title`, `description`, `link`, `startdate`, `enddate`, `section_id`, `order`, `is_present`, `organization`) VALUES
('248cfab1-ae7f-4231-9200-02c2ad383e42', 'LiveChat Platform', '<ul>\r\n	<li>Built a <strong>real-time collaboration and messaging platform</strong> using Laravel, Redis, and Reverb WebSockets.</li>\r\n	<li>Implemented <strong>threaded discussions, team messaging, RBAC, and approval workflows</strong>.</li>\r\n	<li>Designed a normalized <strong>MySQL database</strong> for projects, conversations, comments, and users.</li>\r\n	<li>Used <strong>Redis queues and caching</strong> to improve performance and real-time communication.</li>\r\n	<li>Developed scalable backend features following <strong>Laravel best practices</strong>.</li>\r\n</ul>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p><strong>Tech Stack:</strong> Laravel 13, Redis, Reverb, MySQL, Blade, JavaScript, Tailwind CSS</p>', 'https://github.com/Azadulislam/Laravel_chat_app', NULL, NULL, 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 5, 0, NULL),
('99adad7d-4971-4e0d-b9e1-042806bde1c2', 'MD Minhazul Alam Chowdhury', '<p>Mid Senior Level Python Developer, Infinitibit LTD.,<br />\r\nPhone: +8801891798387, Email: minhazchowdhury810@gmail.com</p>', NULL, NULL, NULL, '95e7f001-759f-4f5e-a422-80bfc41ecc22', 1, 0, NULL),
('2300e249-946f-4276-bccf-1034c74457f4', NULL, '<p><strong>Full-Stack Software Developer with 3+ </strong>years of professional experience building scalable web applications and enterprise SaaS solutions using<strong> Python (Django), Vue.js, MySQL, PostgreSQL, and REST APIs</strong>. Experienced in ERP, SAAS, POS, and business application development, database optimization, third-party API integration, cloud deployment, AI-assisted development and Workflow Automation. Passionate about writing clean, maintainable code and delivering high-performance software.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 4, 0, NULL),
('cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'Multi-Vendor Ecommerce Platform', '<ul>\r\n	<li>Designed a responsive&nbsp;user interface.</li>\r\n	<li>Built a multi-vendor e-commerce platform with payment integration and CMS features.</li>\r\n	<li>Developed authentication and order management modules.</li>\r\n	<li>Implemented payment gateway integration and CMS functionality.</li>\r\n</ul>\r\n\r\n<p><strong>Tech Stack:</strong>&nbsp;PHP, MySQL, HTML, SCSS, JavaScript, JQuery, AJAX</p>', 'https://azad-ecom.codeburstpro.com', NULL, NULL, 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 6, 0, NULL),
('5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'PHP Laravel developer', '<ul>\r\n	<li>Developed full-stack web applications using <strong>Laravel, MySQL, and REST APIs</strong>.</li>\r\n	<li>Built responsive, mobile-friendly user interfaces across devices.</li>\r\n	<li>Integrated third-party APIs and payment gateways.</li>\r\n	<li>Automated recurring workflows using <strong>Laravel Scheduler</strong>.</li>\r\n	<li>Deployed and maintained applications on DigitalOcean and shared hosting.</li>\r\n	<li>Troubleshot production issues and improved application reliability.</li>\r\n	<li>Delivered scalable software solutions for international clients.</li>\r\n</ul>', NULL, '2020-01-01', '2023-01-30', '8b0e323a-4d16-43f7-a906-1d9597799365', 4, 0, 'Fiver (Freelance)'),
('f71c76d1-8c97-4911-8ea9-16e022f15423', 'Diploma in Computer Technology', '', NULL, '2018-07-01', '2023-02-01', '8c88df65-4458-42a7-84a1-247820ee0730', 2, 0, 'Rajshahi Polytechnic Institute'),
('bad34324-0f8a-4adb-9c50-21737b901021', 'Tools:', '<p>Git, Docker,&nbsp;Laravel Sanctum, Passport, CI/CD <em>(<em>Basic knowledge &amp; willing to learn</em>), AWS <em>(Basic knowledge &amp; willing to learn)</em></em></p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 16, 0, NULL),
('6dc50cba-dbde-4648-92cb-221fad7b65d1', 'Md. Rakib Uzzaman', '<p>IT Officer, Ahsania Mission University of Science&nbsp;&amp;&nbsp;Technology,<br />\r\nPhone: +8801737346217, Email: rakib.uzzaman1232@gmail.com</p>', NULL, NULL, NULL, '95e7f001-759f-4f5e-a422-80bfc41ecc22', 3, 0, NULL),
('83dc2e26-8cbe-4add-90ea-26bbff7c1482', NULL, '<p><strong>Backend:</strong> PHP, Laravel, CodeIgniter, Python, Django, Django REST Framework</p>\r\n\r\n<p><strong>API Development:</strong> REST APIs, API Integration, Authentication, Authorization, JWT, Laravel Sanctum</p>\r\n\r\n<p><strong>Databases:</strong> MySQL, PostgreSQL, MongoDB, Database Design, Query Optimization, Indexing</p>\r\n\r\n<p><strong>Frontend:</strong> Vue.js, JavaScript, Tailwind CSS, Bootstrap</p>\r\n\r\n<p><strong>Caching &amp; Real-Time:</strong> Redis, Laravel Reverb, WebSockets, Queue Workers</p>\r\n\r\n<p><strong>DevOps &amp; Deployment:</strong> Git, GitHub, Docker, DigitalOcean, cPanel, Nginx</p>\r\n\r\n<p><strong>Payments:</strong> Stripe, Payment Gateway Integration, Webhooks, Recurring Subscriptions</p>\r\n\r\n<p><strong>Architecture:</strong> RBAC, Multi-Tenant Architecture, MVC, Scalable Backend Architecture</p>\r\n\r\n<p><strong>Tools:</strong> Postman, Composer, Vite, Laravel Scheduler</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 1, 0, NULL),
('38ba3fa5-0b56-4a7d-a4ad-28d2c0e1af51', NULL, '<p><strong>Backend:</strong> PHP, Laravel, Python, Django, REST APIs</p>\r\n\r\n<p><strong>Database:</strong> MySQL, PostgreSQL, MongoDB</p>\r\n\r\n<p><strong>Caching &amp; Queues:</strong> Redis, Laravel Queue, Celery</p>\r\n\r\n<p><strong>Architecture:</strong> RESTful APIs, MVC, Service Layer, Repository Pattern</p>\r\n\r\n<p><strong>Authentication:</strong> Laravel Sanctum, Token-based Authentication</p>\r\n\r\n<p><strong>Real-Time:</strong> Laravel Reverb, WebSockets</p>\r\n\r\n<p><strong>Frontend:</strong> Vue.js, Tailwind CSS</p>\r\n\r\n<p><strong>DevOps:</strong> Docker, Nginx, Linux, DigitalOcean, cPanel</p>\r\n\r\n<p><strong>Tools:</strong> Git, GitHub, Composer</p>\r\n\r\n<p><strong>Other:</strong> API Integration, Database Optimization, Performance Optimization, Image Processing</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 15, 0, NULL),
('5f9570ab-de63-4259-9817-2ab06d3598c6', 'Frontend:', '<p>VueJS 3, JavaScript, jQuery, AJAX, HTML5, CSS3, Bootstrap, Blade, Tailwind CSS</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 2, 0, NULL),
('c28d8fce-e305-4afe-9d63-2f5e7a572d81', 'Tools:', '<p>Git, GitHub, Docker, Composer, Redis, Nginx</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 11, 0, NULL),
('0eebb934-cb52-4803-bb85-30d88433342b', NULL, '<ul>\r\n	<li><strong>Backend:</strong> Python, Django, DRF, FastAPI,&nbsp;REST API, JWT Authentication, PHP, Laravel</li>\r\n	<li><strong>Frontend:</strong> Javascripts, Vue.js, React.js(basic), Blade, HTML5, CSS3, Tailwind CSS</li>\r\n	<li><strong>Database:</strong> MySQL, MariaDB, PostgreSQL</li>\r\n	<li><strong>Tools:</strong> Git, GitHub, Docker, Composer, Redis</li>\r\n</ul>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 19, 0, NULL),
('f3f06c9a-95e1-48f8-b0dc-343f63987c79', NULL, '<ul>\r\n	<li><strong>Backend:</strong> PHP, Laravel, Django, REST APIs</li>\r\n	<li><strong>Database:</strong> MySQL, PostgreSQL, MongoDB</li>\r\n	<li><strong>Frontend:</strong> JavaScript, Vue.js, HTML5, CSS3, Tailwind CSS</li>\r\n	<li><strong>Architecture:</strong> MVC, OOP, RESTful Architecture, RBAC, Multi-Tenant Architecture</li>\r\n	<li><strong>Performance:</strong> Query Optimization, Eager Loading, Pagination, Redis, Caching, Queues</li>\r\n	<li><strong>Real-Time:</strong> WebSockets, Laravel Reverb, Redis</li>\r\n	<li><strong>Authentication:</strong> Laravel Sanctum, JWT, Role-Based Access Control</li>\r\n	<li><strong>Tools:</strong> Git, GitHub, Docker, Nginx, Linux</li>\r\n	<li><strong>Third-Party Integration:</strong> Payment APIs, Email Services, External REST APIs</li>\r\n</ul>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 18, 0, NULL),
('2906fe32-719b-4022-9130-39efcd89989f', NULL, '<p><strong>Backend:</strong> PHP, Laravel, Python, Django, REST APIs</p>\r\n\r\n<p><strong>Database:</strong> MySQL, PostgreSQL, MongoDB</p>\r\n\r\n<p><strong>Caching &amp; Queues:</strong> Redis, Laravel Queue, Celery</p>\r\n\r\n<p><strong>Architecture:</strong> RESTful APIs, MVC, Service Layer, Repository Pattern</p>\r\n\r\n<p><strong>Authentication:</strong> Laravel Sanctum, Token-based Authentication</p>\r\n\r\n<p><strong>Real-Time:</strong> Laravel Reverb, WebSockets</p>\r\n\r\n<p><strong>Frontend:</strong> Vue.js, Tailwind CSS</p>\r\n\r\n<p><strong>DevOps:</strong> Docker, Nginx, Linux, DigitalOcean, cPanel</p>\r\n\r\n<p><strong>Tools:</strong> Git, GitHub, Composer</p>\r\n\r\n<p><strong>Other:</strong> API Integration, Database Optimization, Performance Optimization, Image Processing</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 17, 0, NULL),
('2d6c5e2e-b455-42b3-b729-3e8caa16e96d', 'Testing & Performance:', '<p>Query Optimization, Database Indexing, Caching, Eager Loading, Debugging, Performance Optimization</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 12, 0, NULL),
('b6ece32e-dce6-4863-a590-4a0d5827fc45', NULL, '<p><strong>Backend-Focused Full Stack Laravel Developer with 3+ years </strong>of professional experience building scalable web applications and SaaS platforms using <strong>Laravel, PHP, MySQL, Vue.js, and REST APIs</strong>. Experienced in<strong> backend architecture, query optimization, Redis, queues, schedulers, Reverb/WebSockets, Nginx, and third-party API integration</strong>. Strong at understanding and maintaining existing codebases, troubleshooting production issues, and delivering reliable, high-performance applications using modern AI-assisted development workflows.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 3, 0, NULL),
('7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'University Routine Management System', '<ul>\r\n	<li>Designed <strong>REST APIs</strong> for timetable generation and management.</li>\r\n	<li>Implemented conflict detection for classrooms, teachers, and schedules.</li>\r\n	<li>Developed <strong>JWT authentication</strong> and<strong> role-based authorization</strong> system.</li>\r\n	<li>Built <strong>Multi-tenant architecture</strong> supporting multiple departments.</li>\r\n	<li>Integrated AI-assisted routine generation from uploaded PDF schedules.</li>\r\n</ul>\r\n\r\n<p><strong>Tech Stack:&nbsp;</strong>Django, DRF, Vue.js, TailwindCSS</p>', 'https://routine.azadulislam.top/routine/routine-v1', NULL, NULL, 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 2, 0, NULL),
('c2391e63-a1c9-40bd-b962-5a62478e63a5', 'S. M. Emamul Arefin', '<p>System Administrator, ICC Communication LTD.,<br />\r\nPhone: 01722-538563, Email: earefin2008@gmail.com</p>', NULL, NULL, NULL, '95e7f001-759f-4f5e-a422-80bfc41ecc22', 2, 0, NULL),
('f0004c3f-4ab9-4fa3-9602-5e44acb5c2c6', NULL, '<p style=\"text-align:justify\">Backend Engineer with 3+ years of experience building scalable web applications, RESTful APIs, and backend services using PHP/Laravel and Python/Django. Experienced in database optimization, Redis caching, queues, background processing, authentication, and API development. Strong understanding of backend architecture, performance optimization, and production deployment. Interested in contributing to remote engineering teams and expanding expertise in Blockchain/Web3 technologies.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 1, 0, NULL),
('acde5720-9e74-461f-a15f-62ec52ecd716', NULL, '<p><strong>PHP, Laravel, MySQL, PostgreSQL, Redis, REST API Development, Docker, Git, Linux, Nginx, Vue.js, JavaScript, HTML, CSS, Queue Jobs, Reverb, Caching, Performance Optimization</strong></p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', NULL, 0, NULL),
('9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'Backend:', '<p>Python, Django, Django REST Framework, FastAPI,&nbsp;REST API,&nbsp;Authentication (JWT/Sanctum), PHP, Laravel</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 2, 0, NULL),
('ea9cb0ea-1d4a-482b-859a-71270d5dff2c', NULL, '<p style=\"text-align:justify\"><strong>Django/Python Backend Developer</strong> experienced in building scalable web applications and <strong>RESTful APIs</strong> using Python, <strong>Django</strong>, and <strong>Django REST Framework</strong>. Skilled in backend architecture, database optimization, authentication, RBAC, API development, third-party integrations, Redis, Docker, and <strong>PostgreSQL/MySQL</strong>. Strong experience in building maintainable, performance-focused backend systems.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 9, 0, NULL),
('f6a22639-5048-4410-8b5e-730dd3fe4b3d', 'Full Stack Software Consultant (Part time)', '<ul>\r\n	<li>Developed a UDP broadcasting system for real-time communication.</li>\r\n	<li>Built a full-stack Airport Management module with RBAC for secure access control.</li>\r\n	<li>Integrated a rule-based engine to automate flight resource allocation</li>\r\n</ul>', NULL, '2025-09-01', NULL, '8b0e323a-4d16-43f7-a906-1d9597799365', 1, 1, 'Unified Information System, Honkong (Remote)'),
('d78edfae-160e-475e-be99-733d862f44d3', 'Database:', '<p>MySQL, MariaDB, PostgreSQL</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 9, 0, NULL),
('5bcabb80-052c-4e60-98e1-73fea01e3a2f', 'Tools:', '<p>Git, GitHub, Composer, Postman, Redis, Nginx, DigitalOcean</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 4, 0, NULL),
('6f61b341-bdc8-4f1b-9fb8-76b4ec548bcb', NULL, '<p>Backend Software Engineer with <strong>4.5+ years of experience</strong> developing scalable web applications using Laravel, PHP, and modern backend technologies. Strong expertise in RESTful API development, database design, query optimization, authentication, caching, queues, and system performance tuning. Experienced with MySQL, PostgreSQL, Redis, Docker, Git, Vue.js integration, and building secure, maintainable applications following clean architecture and SOLID principles. Passionate about solving complex backend challenges and continuously learning modern technologies.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 8, 0, NULL),
('26a56568-24ef-4dd0-891c-79c121511838', NULL, '<p style=\"text-align:justify\">PHP/Laravel Backend Developer with 4.5<strong>+ years of experience</strong> building scalable web applications and RESTful APIs. Strong knowledge of <strong>PHP, Laravel, MySQL, REST APIs, OOP, MVC, Git, Redis, queues, and performance optimization</strong>. Experienced in third-party API integrations, database optimization, authentication, role-based access control, and real-time features. Skilled in developing clean, secure, maintainable backend systems and integrating APIs with web applications.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 5, 0, NULL),
('874a6b61-58c9-4438-9bce-7a3696d653ee', 'AD Blog Platform (Academic project)', '<ul>\r\n	<li>Developed a <strong>feature-rich blogging platform</strong> with Django, PostgreSQL, and Tailwind CSS.</li>\r\n	<li>Implemented <strong>RBAC</strong>, rich-text editing, nested comments, likes, search, filtering, and author dashboards.</li>\r\n	<li>Optimized backend performance using <strong>counter caching</strong>, session-based view tracking, and efficient Django ORM queries.</li>\r\n	<li>Automated environment setup with custom <strong>management commands</strong> for permissions and database seeding.</li>\r\n</ul>', 'https://github.com/Azadulislam/ad_blog', NULL, NULL, 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 2, 0, NULL),
('e5f06dd3-35cf-4896-9818-7eb246c2b60b', 'Frontend:', '<p>Vue.js, React (Basic), HTML5, CSS3, Tailwind CSS, Bootstrap</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 8, 0, NULL),
('5b7f1956-1b44-4cff-ba75-851939296e9e', 'Frontend:', '<p>Vue.js, JavaScript, TailwindCSS, Blade, React.js</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 4, 0, NULL),
('0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', 'B.Sc in Computer Science and Engineering', '', NULL, '2023-07-01', NULL, '8c88df65-4458-42a7-84a1-247820ee0730', 1, 1, 'Ahsania mission university of science and Technology'),
('0d4cddd8-309f-465a-9808-966976642433', 'API Integration:', '<p>REST APIs, Payment Gateway Integration, Third-Party APIs</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 10, 0, NULL),
('280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'Full Stack PHP Software Developer', '<ul>\r\n	<li>Developed and maintained <strong>REST APIs</strong> powering e-commerce and booking platforms.</li>\r\n	<li>Designed backend business logic for booking workflows, user accounts, and payment processing.</li>\r\n	<li>Optimized database queries and reduced response time from <strong>13s to 2s across 200K+</strong> records.</li>\r\n	<li>Integrated <strong>Stripe subscription billing</strong> with secure webhook processing and automated payment workflows.</li>\r\n</ul>', NULL, '2023-02-01', '2025-07-31', '8b0e323a-4d16-43f7-a906-1d9597799365', 2, 0, 'Fitlynk, Dubai (remote)'),
('b07d1d57-dd29-4b50-8275-9bac9e02a684', NULL, '<p style=\"text-align:justify\">PHP/Laravel Backend Developer with <strong>5+ years of experience</strong> building scalable web applications and RESTful APIs. Strong expertise in <strong>PHP, Laravel, MySQL, PostgreSQL, Redis, authentication, RBAC, API integration, database optimization, and performance tuning</strong>. Experienced in <strong>Vue.js integration, payment gateways, real-time communication with WebSockets and Laravel Reverb, and production deployment</strong>. Proven track record of delivering <strong>secure, maintainable, and high-performance backend solutions</strong>.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 6, 0, NULL),
('c5994394-4b47-462e-9022-a02f6c635f7f', 'Backend:', '<p>PHP, Python, JavaScript, SQL,&nbsp;Laravel, Django, Django REST Framework</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 1, 0, NULL),
('94a44264-9747-4e2b-87b3-a5ecfb821206', 'Signal and Telecommunication Engineering Department', '', NULL, '2022-10-10', '2023-01-01', 'b7f9417e-f145-4c73-aeb7-2fec57d7746a', 2, 0, 'Bangladesh Railway'),
('11397b18-a8cd-40f5-afbc-ac18f625d311', NULL, '<ul>\r\n	<li>Optimized <strong>Django/MySQL queries</strong>, eliminating N+1 issues and reducing response time by <strong>50%+</strong>.</li>\r\n	<li>Reduced query time from <strong>13s to 2s</strong> on <strong>200K+ records</strong> through indexing and query optimization.</li>\r\n	<li>Built scalable <strong>REST APIs</strong> using <strong>Django REST Framework</strong> and Laravel.</li>\r\n	<li>Improved data imports using <strong>bulk operations</strong>, reducing database load and memory usage.</li>\r\n	<li>Implemented <strong>RBAC</strong> and multi-tenant backend architectures.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with automated billing workflows.</li>\r\n	<li>Built real-time features using <strong>WebSockets, Redis, and Laravel Reverb</strong>.</li>\r\n	<li>Deployed and maintained backend applications on <strong>DigitalOcean, Nginx,&nbsp;Redis, and Supervisor</strong>.</li>\r\n</ul>', NULL, NULL, NULL, 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 1, 0, NULL),
('0f046381-f9c3-4633-96be-b9f5674e169c', 'Backend:', '<p>PHP, Laravel, Python, Django, DRF, FastAPI</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 1, 0, NULL),
('10f84af7-e785-43a7-a917-baf05d74f3f1', NULL, '<p><strong>Senior Laravel Developer with 5+</strong> years of professional experience designing, developing, and maintaining scalable web applications using <strong>PHP, Laravel, and MySQL</strong>. Strong expertise in b<strong>ackend architecture, RESTful API development, database design and optimization, Redis caching, queue systems</strong>, third-party API integration, and performance tuning. Proven track record of improving application performance by <strong>reducing database queries by over 90%</strong> and significantly decreasing response times through efficient query optimization and scalable system design. Experienced with Git-based development workflows, secure coding practices, MVC architecture, and collaborating with cross-functional teams to deliver reliable, high-quality software solutions.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 1, 0, NULL),
('8b0d82ff-86d0-46f7-a2a1-bd250c546c81', 'Tools:', '<p>Git, github, Docker, Redis, Composer, Nginx,&nbsp;ChatGPT, GitHub Copilot</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 4, 0, NULL),
('54c777ca-f9cd-419d-b5d1-c8a249db9e62', NULL, '<ul>\r\n	<li>Developed and maintained Laravel web applications using MVC architecture.</li>\r\n	<li>Built RESTful APIs for web and mobile applications.</li>\r\n	<li>Developed responsive interfaces with Vue.js, HTML5, CSS3, and Tailwind CSS.</li>\r\n	<li>Designed and optimized MySQL databases using Eloquent ORM and migrations.</li>\r\n	<li>Implemented authentication and authorization with Laravel Sanctum.</li>\r\n	<li>Integrated payment gateways and third-party APIs.</li>\r\n	<li>Optimized SQL queries, reducing response time and improving performance.</li>\r\n	<li>Used Laravel Queues and Redis for background job processing.</li>\r\n	<li>Collaborated with designers to build responsive, user-friendly interfaces.</li>\r\n	<li>Managed code using Git and GitHub.</li>\r\n	<li>Worked with Docker for local development and deployment consistency.</li>\r\n	<li>Participated in code reviews and maintained clean, reusable code.</li>\r\n</ul>', NULL, NULL, NULL, 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 5, 0, NULL),
('d139e52d-e955-4417-b642-caa74a4056f2', 'Online Course Management System (Academic Project)', '<ul>\r\n	<li>Built a multi-module online course platform with course enrollment, reviews, instructors, and student dashboards.</li>\r\n	<li>Used Django ORM optimization techniques (<code>select_related</code>, <code>prefetch_related</code>, annotations) to improve query performance.</li>\r\n	<li>Implemented authentication, CRUD operations, reporting, and custom database seeding commands.</li>\r\n	<li>Applied raw SQL alongside Django ORM for complex reporting requirements.</li>\r\n</ul>\r\n\r\n<p><strong>Technology:</strong>&nbsp;Django, PostgreSQL, Django ORM, Django Authentication</p>', 'https://github.com/Azadulislam/ad_tutorials', NULL, NULL, 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 2, 0, 'ad'),
('af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'MedibazarBD – Full-Stack E-commerce Platform', '<ul>\r\n	<li>Built a scalable e-commerce platform using Laravel, Vue.js, and REST APIs.</li>\r\n	<li>Optimized backend performance by reducing database queries from <strong>175 to 18 (~90%)</strong> and improving response time<strong> from 973ms to 480&ndash;580ms (~50% faster).</strong></li>\r\n	<li>Eliminated N+1 queries using eager loading, implemented cursor pagination, and optimized database queries for scalability.</li>\r\n	<li>Optimized product images for SEO and developed responsive user/admin interfaces with Tailwind CSS.</li>\r\n</ul>\r\n\r\n<p><strong>Tech Stack:</strong>&nbsp;Laravel, MySQL, Blade, HTML, Tailwind CSS, VueJS</p>', 'https://medibazarbd.com', NULL, NULL, 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 1, 0, NULL),
('fdeb92eb-ad64-4e7e-a003-d19f108ef523', 'Azzam Jarad', '<p>CTO, Fitlynk, Phone: +962 7 9919 1990, Email: azzamjarad@gmail.com</p>', NULL, NULL, NULL, '95e7f001-759f-4f5e-a422-80bfc41ecc22', 4, 0, NULL),
('58a7c268-812a-41b4-b1d8-d348caadb50a', 'MedibazarBD – E-commerce Platform', '<ul>\r\n	<li>Developed scalable <strong>backend services and RESTful APIs using Laravel</strong> for customer and admin applications.</li>\r\n	<li>Implemented secure <strong>authentication, business logic, product, order, and customer management</strong>.</li>\r\n	<li>Optimized <strong>MySQL queries and database performance</strong> to significantly improve API response times.</li>\r\n	<li>Implemented <strong>Laravel Queues, caching, and image processing</strong> for better application performance and scalability.</li>\r\n	<li>Integrated Laravel APIs with the <strong>Vue.js frontend</strong>.</li>\r\n</ul>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p><strong>Tech Stack:</strong> Laravel, PHP, MySQL, REST API, Redis/Queues, Vue.js, Tailwind CSS</p>', 'https://medibazarbd.com', NULL, NULL, 'e7fd8ff3-0d83-4d9d-98a8-20bdd9d9e381', 2, 0, NULL),
('820944d9-a79f-40b2-a68c-d636dbeadf3d', 'Backend:', '<p>PHP, Python, SQL, Laravel, Django, RESTful APIs, Eloquent ORM, Laravel Sanctum, Authentication &amp; Authorization, Queues &amp; Jobs,&nbsp;MVC, Object-Oriented Programming (OOP), Repository Pattern, Service Layer</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 7, 0, NULL),
('c3a1dc27-bb7e-4530-b356-d94d8aab9d63', 'Backend:', '<p>PHP 8, Laravel, REST API,&nbsp;MVC Architecture,&nbsp;Laravel, API Integration, Django, Python</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 1, 0, NULL),
('2102874d-9587-4664-a241-e1ef7670979a', NULL, '<p style=\"text-align:justify\"><strong>Laravel Developer with 4+</strong> years of experience building scalable web applications using Laravel, PHP, and MySQL. Skilled in RESTful API development, database optimization, Git, Redis, Tailwind CSS, and JavaScript. Focused on writing clean, secure, and maintainable code while continuously improving backend development skills.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 1, 0, NULL),
('5f7f9be7-e01d-4379-bd5f-e58d46ed308a', NULL, '<p style=\"text-align:justify\"><strong>Full Stack Laravel Developer</strong> with 4.5+ years of experience building secure, scalable, and high-performance web applications. Skilled in PHP, Laravel, RESTful API development, MySQL, Vue.js, JavaScript, HTML5, CSS3, and Tailwind CSS. Experienced in Eloquent ORM, database optimization, authentication with Laravel Sanctum, payment gateway integration, Redis, Docker, and Git. Strong understanding of MVC architecture, Object-Oriented Programming (OOP), and responsive web development. Passionate about writing clean, maintainable code and continuously learning modern technologies to deliver reliable enterprise and SaaS solutions.</p>', NULL, NULL, NULL, 'f2d46ada-8da0-4200-ad79-ee26ebb2e853', 7, 0, NULL),
('3a619188-6dac-4177-a478-eb221a542d83', 'Database:', '<p>MySQL, PostgreSQL, Eloquent ORM, Query Optimization, Redis, Queues, Jobs, Scheduling</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 14, 0, NULL),
('a184203b-62f3-4175-ba56-f3c6b4147a2b', NULL, '<ul>\r\n	<li>Developed scalable backend applications using Laravel and Django.</li>\r\n	<li>Designed and integrated secure RESTful APIs and third-party services.</li>\r\n	<li>Built AI-powered features using the OpenAI API.</li>\r\n	<li>Optimized MySQL/PostgreSQL queries to improve application performance.</li>\r\n	<li>Implemented Redis caching and queue processing for scalability.</li>\r\n	<li>Developed ERP and e-commerce systems with secure authentication.</li>\r\n	<li>Collaborated with Git/GitHub, following clean coding and best practices.</li>\r\n</ul>', NULL, NULL, NULL, 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 4, 0, NULL),
('641dba21-18c3-4d39-8d9d-f3ed06504e9b', NULL, '<ul>\r\n	<li>Built scalable REST APIs and backend systems for web applications.</li>\r\n	<li>Optimized complex SQL queries, reducing response times and improving application performance.</li>\r\n	<li>Developed secure authentication and authorization using Laravel Sanctum.</li>\r\n	<li>Implemented Redis caching, queues, scheduled jobs, and background task processing.</li>\r\n	<li>Integrated third-party APIs, payment gateways, and notification services.</li>\r\n	<li>Designed normalized database schemas and optimized MySQL/PostgreSQL performance.</li>\r\n	<li>Worked with Docker, Git, and Agile development practices.</li>\r\n	<li>Collaborated with frontend developers using Vue.js and REST APIs.</li>\r\n	<li>Debugged production issues and improved application reliability through profiling and optimization.</li>\r\n</ul>', NULL, NULL, NULL, 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 6, 0, NULL),
('a5d47a76-a107-486d-aea2-f5a0a78fea08', NULL, '<ul>\r\n	<li>Reduced database query response time from <strong>13s to 2s on 200K+ records</strong> through query optimization and indexing.</li>\r\n	<li>Built scalable REST APIs using <strong>Laravel and Django REST Framework</strong>.</li>\r\n	<li>Integrated <strong>Stripe recurring subscriptions</strong> with secure webhook-based billing workflows.</li>\r\n	<li>Developed real-time communication using <strong>Laravel Reverb, WebSockets, Redis, queues, and broadcasting</strong>.</li>\r\n	<li>Designed <strong>RBAC and multi-tenant architectures</strong> for production applications.</li>\r\n	<li>Improved application performance through database optimization, eager loading, caching, and efficient query strategies.</li>\r\n	<li>Implemented automated recurring tasks using <strong>Laravel Scheduler</strong>.</li>\r\n	<li>Developed production-ready backend systems integrating payment, authentication, database, and real-time services.</li>\r\n</ul>', NULL, NULL, NULL, 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 3, 0, NULL),
('04f44c89-0057-4182-b47a-f9436035a3d0', 'Web Design and Developmet', '', NULL, '2020-01-01', '2020-02-29', 'b7f9417e-f145-4c73-aeb7-2fec57d7746a', 1, 0, 'Mubin LImited'),
('9a489930-1c46-42d9-8048-faa930837307', 'Full Stack Web Development with Python, Django, React & AI', '', NULL, '2026-04-30', NULL, 'b7f9417e-f145-4c73-aeb7-2fec57d7746a', 0, 1, 'Ostad Limited'),
('6439f101-7608-4f40-aff5-fd5791ec1dc4', NULL, '<ul>\r\n	<li>Built and maintained scalable <strong>Laravel applications and REST APIs</strong>.</li>\r\n	<li>Optimized <strong>MySQL queries and API performance</strong> for production systems.</li>\r\n	<li>Implemented <strong>Redis, queues, caching, and background jobs</strong>.</li>\r\n	<li>Integrated third-party APIs and backend services securely.</li>\r\n	<li>Debugged production issues and improved application reliability.</li>\r\n	<li>Collaborated with frontend teams using <strong>Vue.js and REST APIs</strong>.</li>\r\n	<li>Followed <strong>OOP, MVC, SOLID, Git, and clean coding practices</strong>.</li>\r\n</ul>', NULL, NULL, NULL, 'ea01f885-d9c1-4350-ab69-d1d35faeb8a6', 2, 0, NULL),
('f07e376f-871d-47d3-a147-ffe559431fc4', 'Backend:', '<p>Laravel, PHP 8+, RESTful APIs, MVC, OOP,&nbsp;Design Patterns, SOLID Principles, Performance Optimization</p>', NULL, NULL, NULL, '446d7558-bfec-4c42-a670-5bff275526dd', 13, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `section_item_variation`
--

CREATE TABLE `section_item_variation` (
  `id` bigint(20) NOT NULL,
  `sectionitem_id` uuid NOT NULL,
  `variation_id` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `section_item_variation`
--

INSERT INTO `section_item_variation` (`id`, `sectionitem_id`, `variation_id`) VALUES
(82, '248cfab1-ae7f-4231-9200-02c2ad383e42', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(83, '248cfab1-ae7f-4231-9200-02c2ad383e42', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(81, '248cfab1-ae7f-4231-9200-02c2ad383e42', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(430, '248cfab1-ae7f-4231-9200-02c2ad383e42', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(271, '248cfab1-ae7f-4231-9200-02c2ad383e42', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(480, '248cfab1-ae7f-4231-9200-02c2ad383e42', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(95, '248cfab1-ae7f-4231-9200-02c2ad383e42', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(164, '248cfab1-ae7f-4231-9200-02c2ad383e42', '75227a61-e708-4a79-a754-a120e272808a'),
(213, '248cfab1-ae7f-4231-9200-02c2ad383e42', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(85, '248cfab1-ae7f-4231-9200-02c2ad383e42', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(361, '248cfab1-ae7f-4231-9200-02c2ad383e42', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(84, '248cfab1-ae7f-4231-9200-02c2ad383e42', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(106, '99adad7d-4971-4e0d-b9e1-042806bde1c2', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(103, '99adad7d-4971-4e0d-b9e1-042806bde1c2', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(272, '99adad7d-4971-4e0d-b9e1-042806bde1c2', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(618, '99adad7d-4971-4e0d-b9e1-042806bde1c2', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(165, '99adad7d-4971-4e0d-b9e1-042806bde1c2', '75227a61-e708-4a79-a754-a120e272808a'),
(258, '99adad7d-4971-4e0d-b9e1-042806bde1c2', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(108, '99adad7d-4971-4e0d-b9e1-042806bde1c2', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(107, '99adad7d-4971-4e0d-b9e1-042806bde1c2', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(246, '2300e249-946f-4276-bccf-1034c74457f4', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(76, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(77, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(75, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(431, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(274, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(99, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(166, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', '75227a61-e708-4a79-a754-a120e272808a'),
(215, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(364, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(78, 'cfbddab8-8d7b-481a-bfcd-12bb9b61bd8b', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(472, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(160, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(269, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(161, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(158, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(167, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', '75227a61-e708-4a79-a754-a120e272808a'),
(163, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(587, '5e71e39c-64b4-4e7b-9e6c-158ae2bbd1ad', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(51, 'f71c76d1-8c97-4911-8ea9-16e022f15423', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(30, 'f71c76d1-8c97-4911-8ea9-16e022f15423', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(22, 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(434, 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(276, 'f71c76d1-8c97-4911-8ea9-16e022f15423', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(485, 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(97, 'f71c76d1-8c97-4911-8ea9-16e022f15423', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(168, 'f71c76d1-8c97-4911-8ea9-16e022f15423', '75227a61-e708-4a79-a754-a120e272808a'),
(217, 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(23, 'f71c76d1-8c97-4911-8ea9-16e022f15423', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(366, 'f71c76d1-8c97-4911-8ea9-16e022f15423', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(24, 'f71c76d1-8c97-4911-8ea9-16e022f15423', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(438, 'bad34324-0f8a-4adb-9c50-21737b901021', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(320, '6dc50cba-dbde-4648-92cb-221fad7b65d1', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(325, '6dc50cba-dbde-4648-92cb-221fad7b65d1', '75227a61-e708-4a79-a754-a120e272808a'),
(322, '6dc50cba-dbde-4648-92cb-221fad7b65d1', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(327, '6dc50cba-dbde-4648-92cb-221fad7b65d1', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(351, '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(368, '83dc2e26-8cbe-4add-90ea-26bbff7c1482', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(437, '38ba3fa5-0b56-4a7d-a4ad-28d2c0e1af51', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(169, '5f9570ab-de63-4259-9817-2ab06d3598c6', '75227a61-e708-4a79-a754-a120e272808a'),
(426, 'c28d8fce-e305-4afe-9d63-2f5e7a572d81', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(557, '0eebb934-cb52-4803-bb85-30d88433342b', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(478, 'f3f06c9a-95e1-48f8-b0dc-343f63987c79', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(451, '2906fe32-719b-4022-9130-39efcd89989f', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(427, '2d6c5e2e-b455-42b3-b729-3e8caa16e96d', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(90, 'b6ece32e-dce6-4863-a590-4a0d5827fc45', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(279, '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(496, '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(130, '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(171, '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', '75227a61-e708-4a79-a754-a120e272808a'),
(220, '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(134, '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(455, '7fc90899-6e50-4dad-aaf4-4e1d18867a5b', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(435, 'c2391e63-a1c9-40bd-b962-5a62478e63a5', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(280, 'c2391e63-a1c9-40bd-b962-5a62478e63a5', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(619, 'c2391e63-a1c9-40bd-b962-5a62478e63a5', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(172, 'c2391e63-a1c9-40bd-b962-5a62478e63a5', '75227a61-e708-4a79-a754-a120e272808a'),
(259, 'c2391e63-a1c9-40bd-b962-5a62478e63a5', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(114, 'c2391e63-a1c9-40bd-b962-5a62478e63a5', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(372, 'c2391e63-a1c9-40bd-b962-5a62478e63a5', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(59, 'f0004c3f-4ab9-4fa3-9602-5e44acb5c2c6', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(224, '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(32, '9e267c87-cf1a-4e9f-b2ef-68abd8bfb858', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(538, 'ea9cb0ea-1d4a-482b-859a-71270d5dff2c', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(315, 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(151, 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(176, 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', '75227a61-e708-4a79-a754-a120e272808a'),
(225, 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(156, 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(607, 'f6a22639-5048-4410-8b5e-730dd3fe4b3d', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(424, 'd78edfae-160e-475e-be99-733d862f44d3', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(53, '6f61b341-bdc8-4f1b-9fb8-76b4ec548bcb', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(558, '6f61b341-bdc8-4f1b-9fb8-76b4ec548bcb', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(52, '26a56568-24ef-4dd0-891c-79c121511838', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(288, '874a6b61-58c9-4438-9bce-7a3696d653ee', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(506, '874a6b61-58c9-4438-9bce-7a3696d653ee', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(263, '874a6b61-58c9-4438-9bce-7a3696d653ee', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(262, '874a6b61-58c9-4438-9bce-7a3696d653ee', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(456, '874a6b61-58c9-4438-9bce-7a3696d653ee', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(423, 'e5f06dd3-35cf-4896-9818-7eb246c2b60b', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(289, '5b7f1956-1b44-4cff-ba75-851939296e9e', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(117, '5b7f1956-1b44-4cff-ba75-851939296e9e', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(229, '5b7f1956-1b44-4cff-ba75-851939296e9e', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(36, '5b7f1956-1b44-4cff-ba75-851939296e9e', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(143, '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(510, '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(142, '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(182, '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', '75227a61-e708-4a79-a754-a120e272808a'),
(147, '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(612, '0af9e5b0-3c0f-4a2f-8960-8e7d931041e1', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(425, '0d4cddd8-309f-465a-9808-966976642433', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(50, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(137, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(460, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(138, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(292, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(512, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(136, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(183, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', '75227a61-e708-4a79-a754-a120e272808a'),
(232, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(140, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(384, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(139, '280e23a8-0df5-4ccb-8bf0-98aa31328be3', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(403, 'b07d1d57-dd29-4b50-8275-9bac9e02a684', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(184, 'c5994394-4b47-462e-9022-a02f6c635f7f', '75227a61-e708-4a79-a754-a120e272808a'),
(465, '94a44264-9747-4e2b-87b3-a5ecfb821206', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(467, '94a44264-9747-4e2b-87b3-a5ecfb821206', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(461, '94a44264-9747-4e2b-87b3-a5ecfb821206', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(468, '94a44264-9747-4e2b-87b3-a5ecfb821206', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(464, '94a44264-9747-4e2b-87b3-a5ecfb821206', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(462, '94a44264-9747-4e2b-87b3-a5ecfb821206', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(469, '94a44264-9747-4e2b-87b3-a5ecfb821206', '75227a61-e708-4a79-a754-a120e272808a'),
(466, '94a44264-9747-4e2b-87b3-a5ecfb821206', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(471, '94a44264-9747-4e2b-87b3-a5ecfb821206', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(463, '94a44264-9747-4e2b-87b3-a5ecfb821206', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(470, '94a44264-9747-4e2b-87b3-a5ecfb821206', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(294, '11397b18-a8cd-40f5-afbc-ac18f625d311', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(516, '11397b18-a8cd-40f5-afbc-ac18f625d311', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(234, '11397b18-a8cd-40f5-afbc-ac18f625d311', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(73, '11397b18-a8cd-40f5-afbc-ac18f625d311', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(102, '0f046381-f9c3-4633-96be-b9f5674e169c', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(196, '10f84af7-e785-43a7-a917-baf05d74f3f1', '75227a61-e708-4a79-a754-a120e272808a'),
(353, '8b0d82ff-86d0-46f7-a2a1-bd250c546c81', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(421, '54c777ca-f9cd-419d-b5d1-c8a249db9e62', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(297, 'd139e52d-e955-4417-b642-caa74a4056f2', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(521, 'd139e52d-e955-4417-b642-caa74a4056f2', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(261, 'd139e52d-e955-4417-b642-caa74a4056f2', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(260, 'd139e52d-e955-4417-b642-caa74a4056f2', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(457, 'd139e52d-e955-4417-b642-caa74a4056f2', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(27, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(4, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(432, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(298, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(92, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(187, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', '75227a61-e708-4a79-a754-a120e272808a'),
(237, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(5, 'af7ed8fb-2ded-4c14-acdc-cb75eb488bf4', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(328, 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(330, 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(620, 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(335, 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', '75227a61-e708-4a79-a754-a120e272808a'),
(332, 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(337, 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(614, 'fdeb92eb-ad64-4e7e-a003-d19f108ef523', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(572, '58a7c268-812a-41b4-b1d8-d348caadb50a', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(524, '58a7c268-812a-41b4-b1d8-d348caadb50a', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(597, '58a7c268-812a-41b4-b1d8-d348caadb50a', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(63, '58a7c268-812a-41b4-b1d8-d348caadb50a', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(422, '820944d9-a79f-40b2-a68c-d636dbeadf3d', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(300, 'c3a1dc27-bb7e-4530-b356-d94d8aab9d63', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(86, '2102874d-9587-4664-a241-e1ef7670979a', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(420, '5f7f9be7-e01d-4379-bd5f-e58d46ed308a', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(436, '3a619188-6dac-4177-a478-eb221a542d83', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(342, 'a184203b-62f3-4175-ba56-f3c6b4147a2b', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(443, '641dba21-18c3-4d39-8d9d-f3ed06504e9b', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(615, '641dba21-18c3-4d39-8d9d-f3ed06504e9b', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(148, 'a5d47a76-a107-486d-aea2-f5a0a78fea08', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(192, 'a5d47a76-a107-486d-aea2-f5a0a78fea08', '75227a61-e708-4a79-a754-a120e272808a'),
(419, 'a5d47a76-a107-486d-aea2-f5a0a78fea08', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(49, '04f44c89-0057-4182-b47a-f9436035a3d0', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(28, '04f44c89-0057-4182-b47a-f9436035a3d0', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(19, '04f44c89-0057-4182-b47a-f9436035a3d0', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(433, '04f44c89-0057-4182-b47a-f9436035a3d0', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(304, '04f44c89-0057-4182-b47a-f9436035a3d0', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(535, '04f44c89-0057-4182-b47a-f9436035a3d0', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(98, '04f44c89-0057-4182-b47a-f9436035a3d0', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(193, '04f44c89-0057-4182-b47a-f9436035a3d0', '75227a61-e708-4a79-a754-a120e272808a'),
(243, '04f44c89-0057-4182-b47a-f9436035a3d0', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(20, '04f44c89-0057-4182-b47a-f9436035a3d0', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(400, '04f44c89-0057-4182-b47a-f9436035a3d0', 'c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e'),
(21, '04f44c89-0057-4182-b47a-f9436035a3d0', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(579, '9a489930-1c46-42d9-8048-faa930837307', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(581, '9a489930-1c46-42d9-8048-faa930837307', '245926f3-3cba-4bf5-9053-3be140d7351e'),
(575, '9a489930-1c46-42d9-8048-faa930837307', 'a51accfa-c55f-4599-a0d4-551cff17244b'),
(582, '9a489930-1c46-42d9-8048-faa930837307', 'c1a9e3a5-a8ec-4b06-86ce-73e4250c820f'),
(578, '9a489930-1c46-42d9-8048-faa930837307', '0ff2aff7-7e79-42da-93af-769b9a8c7037'),
(585, '9a489930-1c46-42d9-8048-faa930837307', 'ac4e6f38-eeca-484b-a0fb-7829b3891d91'),
(576, '9a489930-1c46-42d9-8048-faa930837307', '2e70eabd-f59b-4cd1-8009-79767db93b51'),
(583, '9a489930-1c46-42d9-8048-faa930837307', '75227a61-e708-4a79-a754-a120e272808a'),
(580, '9a489930-1c46-42d9-8048-faa930837307', 'e549edc1-9dab-44f9-afa3-c5bc2955668c'),
(586, '9a489930-1c46-42d9-8048-faa930837307', '9c2ac411-e784-4ac9-a450-d4bc8533ab66'),
(584, '9a489930-1c46-42d9-8048-faa930837307', '4e081ebf-a8f7-4b44-926b-f1441c809e9b'),
(123, '6439f101-7608-4f40-aff5-fd5791ec1dc4', '7a25ee2a-1699-4aff-a3b3-382070f3e216'),
(47, 'f07e376f-871d-47d3-a147-ffe559431fc4', '245926f3-3cba-4bf5-9053-3be140d7351e');

-- --------------------------------------------------------

--
-- Table structure for table `variation`
--

CREATE TABLE `variation` (
  `id` uuid NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `variation`
--

INSERT INTO `variation` (`id`, `title`, `description`) VALUES
('7a25ee2a-1699-4aff-a3b3-382070f3e216', 'Laravel PHP Developer', ''),
('245926f3-3cba-4bf5-9053-3be140d7351e', 'Backend Laravel Developer', ''),
('a51accfa-c55f-4599-a0d4-551cff17244b', 'Laravel Developer', NULL),
('c1a9e3a5-a8ec-4b06-86ce-73e4250c820f', 'Full Stack Laravel Developer', ''),
('0ff2aff7-7e79-42da-93af-769b9a8c7037', 'Full Stack Engineer', ''),
('ac4e6f38-eeca-484b-a0fb-7829b3891d91', 'Django software developer - devxhub', ''),
('2e70eabd-f59b-4cd1-8009-79767db93b51', 'Backend focused full-stack developer', ''),
('75227a61-e708-4a79-a754-a120e272808a', 'Senior Laravel Developer', ''),
('e549edc1-9dab-44f9-afa3-c5bc2955668c', 'Full-Stack Software Developer - Django', ''),
('9c2ac411-e784-4ac9-a450-d4bc8533ab66', 'Django Developer', NULL),
('c07b83fb-1649-4fd5-904f-e0bd9a4b8b0e', 'PHP developer', ''),
('4e081ebf-a8f7-4b44-926b-f1441c809e9b', 'Backend Developer', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `profile`
--
ALTER TABLE `profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profile_section`
--
ALTER TABLE `profile_section`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `profile_section_profile_id_section_id_cdd71e32_uniq` (`profile_id`,`section_id`),
  ADD KEY `profile_section_section_id_cabaa869_fk_section_id` (`section_id`);

--
-- Indexes for table `profile_variation`
--
ALTER TABLE `profile_variation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `profile_variation_profile_id_variation_id_a03bb350_uniq` (`profile_id`,`variation_id`),
  ADD KEY `profile_variation_variation_id_d476e90c_fk_variation_id` (`variation_id`);

--
-- Indexes for table `section`
--
ALTER TABLE `section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `section_item`
--
ALTER TABLE `section_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `section_item_section_id_315bf8a2_fk_section_id` (`section_id`);

--
-- Indexes for table `section_item_variation`
--
ALTER TABLE `section_item_variation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `section_item_variation_sectionitem_id_variation_id_14920715_uniq` (`sectionitem_id`,`variation_id`),
  ADD KEY `section_item_variation_variation_id_1a1e14a1_fk_variation_id` (`variation_id`);

--
-- Indexes for table `variation`
--
ALTER TABLE `variation`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=360;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `profile_section`
--
ALTER TABLE `profile_section`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `profile_variation`
--
ALTER TABLE `profile_variation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `section_item_variation`
--
ALTER TABLE `section_item_variation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=621;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `profile_section`
--
ALTER TABLE `profile_section`
  ADD CONSTRAINT `profile_section_profile_id_4da5ca4d_fk_profile_id` FOREIGN KEY (`profile_id`) REFERENCES `profile` (`id`),
  ADD CONSTRAINT `profile_section_section_id_cabaa869_fk_section_id` FOREIGN KEY (`section_id`) REFERENCES `section` (`id`);

--
-- Constraints for table `profile_variation`
--
ALTER TABLE `profile_variation`
  ADD CONSTRAINT `profile_variation_profile_id_a68889ca_fk_profile_id` FOREIGN KEY (`profile_id`) REFERENCES `profile` (`id`),
  ADD CONSTRAINT `profile_variation_variation_id_d476e90c_fk_variation_id` FOREIGN KEY (`variation_id`) REFERENCES `variation` (`id`);

--
-- Constraints for table `section_item`
--
ALTER TABLE `section_item`
  ADD CONSTRAINT `section_item_section_id_315bf8a2_fk_section_id` FOREIGN KEY (`section_id`) REFERENCES `section` (`id`);

--
-- Constraints for table `section_item_variation`
--
ALTER TABLE `section_item_variation`
  ADD CONSTRAINT `section_item_variati_sectionitem_id_8d7515c7_fk_section_i` FOREIGN KEY (`sectionitem_id`) REFERENCES `section_item` (`id`),
  ADD CONSTRAINT `section_item_variation_variation_id_1a1e14a1_fk_variation_id` FOREIGN KEY (`variation_id`) REFERENCES `variation` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
