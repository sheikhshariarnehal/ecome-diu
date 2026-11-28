-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 15, 2026 at 10:14 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `readyecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `address_type` varchar(255) DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  `area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `road_no` varchar(255) DEFAULT NULL,
  `flat_no` varchar(255) DEFAULT NULL,
  `house_no` varchar(255) DEFAULT NULL,
  `address_line` varchar(255) DEFAULT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `post_code` varchar(255) DEFAULT NULL,
  `latitude` varchar(255) DEFAULT NULL,
  `longitude` varchar(255) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `name`, `phone`, `customer_id`, `address_type`, `area`, `area_id`, `road_no`, `flat_no`, `house_no`, `address_line`, `address_line2`, `post_code`, `latitude`, `longitude`, `is_default`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Darian Ziemann', '270.582.8939', 10, 'office', 'Port Lempichester', 4, 'Wiza Extension', '9', '110877', '6956 Selena Overpass Apt. 554', '30549 Pfannerstill Islands Apt. 176', '13262', '-37.125566', '-74.175411', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(2, 'Tatyana Borer Sr.', '1-816-726-6289', 2, 'Home', 'New Lexus', 5, 'Hilda Flats', '5', '579351202', '3208 Reynolds Squares', '4209 Norval Roads Apt. 690', '18137-5676', '-25.511145', '-120.819469', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(3, 'Prof. Lea Brakus', '1-925-844-8836', 1, 'Home', 'Port Claire', 4, 'Wuckert Stream', '1', '129', '8655 Berge Fort Suite 102', '3955 Ludwig Heights', '94502-1799', '49.928734', '37.143113', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(4, 'Orrin Aufderhar', '+17202093671', 3, 'office', 'Schoentown', 10, 'Kihn Pike', '5', '1308723', '40328 Muller Causeway Suite 275', '8000 Kaycee Knolls', '10480-5791', '1.015221', '161.597937', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(5, 'Prof. Mekhi Bradtke', '1-747-245-6115', 8, 'other', 'Hillsfurt', 7, 'Dylan Island', '2', '16098', '81686 Alphonso Branch', '79490 Littel Drive', '35906', '-28.80935', '-66.235943', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(6, 'Prof. Brenda Vandervort', '+1.801.899.9631', 2, 'other', 'South Minervaland', 1, 'Hayden Estate', '6', '458159484', '90983 Schuppe Underpass', '92824 Gleason Streets', '75410', '-34.30694', '-132.718845', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(7, 'Ricky Champlin MD', '+1-843-354-6312', 4, 'office', 'Hermantown', 8, 'Nakia Inlet', '5', '378547', '3042 Coby Camp', '419 Berge Coves', '39603', '86.294551', '-85.575841', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(8, 'Prof. Cordie Nicolas DVM', '678-423-3347', 2, 'Home', 'Port Kennithshire', 6, 'Clovis Hills', '3', '8379440', '41722 Hamill Expressway Apt. 357', '6195 Shanel Parkway', '24768-5661', '87.931808', '98.059117', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(9, 'Destany Jacobs', '+1.854.979.9159', 4, 'office', 'South Erik', 2, 'Veum Shore', '1', '14737695', '87486 Gutkowski Locks Apt. 660', '410 Collins Park Apt. 937', '18426', '81.267913', '82.226097', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(10, 'Tia Homenick PhD', '1-270-616-1837', 6, 'office', 'North Lemuel', 4, 'Keegan Plains', '4', '836', '69194 Parker Crossing Apt. 084', '82507 Hettinger Roads Apt. 878', '46402', '-63.778858', '129.227971', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(11, 'George Homenick', '(689) 706-2884', 2, 'other', 'McGlynnville', 4, 'Keebler Ports', '3', '404117', '8185 Beier Route Suite 815', '95909 Mya Ville Apt. 612', '80465-8007', '31.869414', '19.576702', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(12, 'Oral Adams', '+1-872-383-4672', 7, 'other', 'Stanleyshire', 3, 'McCullough Village', '8', '2250111', '16859 Jerald Port Apt. 533', '3337 Loraine Run', '78133-3009', '74.553187', '-12.134172', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(13, 'Darlene Zemlak Sr.', '+19179650078', 9, 'other', 'Purdyfurt', 1, 'Thiel Meadow', '1', '72', '36750 Murazik Springs', '50551 Dorian Keys Suite 405', '08096', '-20.890505', '165.135155', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(14, 'Mr. Ethel Runolfsdottir IV', '1-773-788-0923', 6, 'Home', 'Gutmannchester', 10, 'Alexandro Centers', '3', '82', '841 Charley Rest Apt. 376', '41850 Schiller Port Suite 364', '98872-7606', '64.083039', '-3.336366', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(15, 'Evan Kris', '213-695-1528', 3, 'Home', 'New Bryonshire', 8, 'Hane Crescent', '4', '48518675', '543 O\'Kon Mountain', '97003 Adell Crossing Apt. 855', '34314', '4.520035', '-38.462066', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(16, 'Prof. Haylie Zemlak', '+1 (520) 790-4400', 9, 'other', 'East Tateville', 5, 'Lolita Knolls', '1', '854568', '83955 McKenzie Points Suite 706', '675 Bednar Inlet', '12615', '-69.354697', '22.343891', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(17, 'Prof. Mara Stoltenberg DVM', '1-984-627-3523', 2, 'other', 'West Alexandrea', 4, 'Eve Village', '6', '845', '755 Jayce Summit Apt. 269', '8943 Magnolia Islands', '31040', '-81.768918', '122.096724', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(18, 'Dr. Abdiel Abernathy', '501-572-2599', 5, 'office', 'West Kendrickville', 5, 'Magdalen Rapids', '4', '45002', '30490 Stroman Court', '3699 Dach Causeway', '53120', '-67.833448', '137.465753', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(19, 'Brooklyn Altenwerth', '+1.878.649.9200', 6, 'other', 'North Kayliton', 10, 'Angela Orchard', '2', '21', '95884 Waters Turnpike Apt. 337', '81866 Makayla Lakes', '83430', '-29.616654', '-142.306774', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(20, 'Dr. Virginie Beier Sr.', '207.389.9472', 3, 'Home', 'Justinaberg', 4, 'Tamia Lights', '2', '635', '99970 Kunze Curve', '9413 Reichel Lakes', '59375', '75.264958', '-75.988145', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(21, 'Ardith Hyatt PhD', '+1.281.660.4262', 4, 'Home', 'Meganeton', 8, 'Isabella Rest', '1', '86126', '3946 Cindy Stream Suite 723', '975 Adams Shores Apt. 120', '25538', '-75.535474', '76.066872', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(22, 'Billie Dach PhD', '661.309.8959', 10, 'office', 'Sengerfort', 2, 'Aracely Flats', '1', '778', '685 Dietrich Highway Suite 424', '1906 Hansen Port Apt. 399', '26261', '5.16283', '-34.118914', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(23, 'Fred Berge', '1-520-873-5108', 7, 'other', 'North Tevinton', 9, 'McGlynn Ferry', '5', '97200', '157 Lora Inlet Suite 961', '120 Candice Prairie Apt. 432', '33880', '12.768133', '178.643646', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(24, 'Violet Krajcik I', '270.421.4309', 8, 'other', 'Clarabellechester', 4, 'Koss Land', '2', '80', '2258 Dean Motorway Apt. 373', '7372 Clyde Passage Apt. 943', '81859', '69.767395', '146.588333', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(25, 'Aleen Cruickshank', '+18022136639', 10, 'Home', 'South Bessie', 3, 'Margaretta Extension', '4', '503927', '2763 Jolie Coves Suite 369', '5884 Holly Throughway', '87784', '-50.675419', '-139.464311', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(26, 'Imani Dach', '(458) 430-6567', 3, 'other', 'Lake Diegoshire', 5, 'Marks Fort', '3', '817', '71416 Gutkowski Circles Apt. 818', '66712 Favian Underpass Apt. 454', '24556-0750', '-78.1227', '63.240376', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(27, 'Therese Mayer', '361.204.5719', 1, 'office', 'Feestshire', 5, 'Nicolas Points', '8', '2112', '60211 Bode Wall Apt. 436', '16002 Jakob Dam', '80546', '-72.513483', '-120.29429', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(28, 'Larue Friesen', '864.518.5992', 10, 'Home', 'Lake Wilhelm', 5, 'Berge Skyway', '3', '8622', '236 Abby Vista', '1889 Camryn Trail', '81345', '-24.261499', '94.399095', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(29, 'Andreane Mohr', '+1-341-772-1641', 10, 'Home', 'Dorcasburgh', 9, 'Kariane Square', '9', '123264851', '685 Darrick Rapid', '2692 Tillman Common Apt. 061', '85635-6326', '80.687189', '-120.383566', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(30, 'Marjory Kuhic IV', '770-622-3852', 2, 'office', 'Lake Hoyt', 7, 'Hintz Highway', '2', '753', '61698 Ryann Pass', '826 Novella Flats', '93576', '-76.807568', '-4.182218', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(31, 'Kiana Bauch', '1-772-372-6338', 4, 'Home', 'Cristburgh', 4, 'Harber Mall', '6', '4736071', '953 Angie Trail Apt. 932', '8239 Hessel Vista', '97443-8322', '89.75057', '114.069692', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(32, 'Romaine Roob', '283-232-2127', 3, 'Home', 'New Albina', 4, 'Daniella Spring', '9', '34201836', '4972 Lyla Station Apt. 925', '875 Pfannerstill Gardens', '19740-5466', '-36.845464', '-130.350949', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(33, 'Leila Howell', '+1.210.330.1313', 4, 'Home', 'Meghanmouth', 10, 'Borer Common', '7', '48506', '47284 Abernathy View Suite 716', '9567 Alverta Mall', '47369-1548', '-55.571321', '87.028864', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(34, 'Miss Margarett Russel', '1-831-622-6357', 2, 'other', 'Demarcusville', 3, 'Braun Trafficway', '5', '391472580', '3043 Alfred Fields Apt. 728', '216 Quigley Streets', '61752-4789', '82.741219', '-27.410747', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(35, 'Karson Brekke', '(786) 578-3563', 7, 'other', 'North Tylerfurt', 4, 'Assunta Dam', '7', '35535', '8122 Sienna Manors', '1175 Bogan Plains Suite 441', '80866-1012', '-70.519666', '52.578633', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(36, 'Mr. Leo Corwin', '531-215-4326', 8, 'office', 'Reingershire', 3, 'Blanda Light', '9', '816', '4061 Vince Street Suite 530', '58186 Stanton Terrace Suite 238', '45954', '-89.300762', '-145.158767', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(37, 'Mr. Emory Toy', '1-484-785-3121', 1, 'office', 'Schmelerton', 2, 'Fadel Stravenue', '3', '3', '618 Brock Cape Apt. 981', '3994 Kunde Crescent Suite 473', '32034', '37.743755', '-80.062522', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(38, 'Dr. Rudolph Lebsack II', '+1.725.280.2553', 11, 'Home', 'Crookshaven', 3, 'Erwin Mission', '3', '8588458', '682 Nicolas Expressway Suite 161', '195 Hillard Key', '58943', '58.323557', '135.844573', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(39, 'Mr. Kennedy Wilderman V', '1-205-391-2044', 8, 'Home', 'Elvaview', 5, 'Dach Islands', '6', '6', '1114 Gorczany Common', '644 Emard Coves Suite 791', '78362-6807', '53.370929', '31.753154', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(40, 'Coty Boyer', '775.312.6279', 3, 'other', 'Langworthberg', 10, 'Alessandra Shoal', '6', '166463', '572 Ortiz Station Apt. 855', '74123 Reyes Ridge', '24574', '17.679525', '-97.281261', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(41, 'Neoma Boyle', '952.290.7456', 11, 'office', 'Darbybury', 8, 'Juana Freeway', '2', '5', '877 Wyman Route Apt. 762', '262 Carmel Land', '21998-1180', '-22.785271', '71.232652', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(42, 'Emerald O\'Kon', '(470) 532-6386', 4, 'other', 'Robertsview', 2, 'Renner Camp', '8', '122979490', '5713 Runte Orchard', '4651 Davis Fork Apt. 101', '99134-7533', '-28.96748', '-3.451385', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(43, 'Maryse Yundt', '984-282-7082', 7, 'Home', 'Dorotheahaven', 9, 'Elmore Loaf', '1', '5', '15658 Schmidt Vista Suite 042', '75103 Mario Fall Suite 919', '23250', '-1.115502', '44.895704', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(44, 'Jamal Hill', '754-324-2244', 3, 'Home', 'Port Anjali', 7, 'Stanley Coves', '3', '623', '42594 Alycia Dam', '38350 Jorge Flats Suite 808', '58406-7757', '70.602483', '-124.348436', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(45, 'Dr. Tommie Dietrich Sr.', '1-463-506-7160', 8, 'office', 'West Maritzachester', 3, 'McKenzie Hills', '1', '611332', '313 Thad Streets Suite 722', '406 Bergstrom Pass Suite 702', '89999', '29.181423', '-156.8418', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(46, 'Elisabeth Gaylord Jr.', '651-764-6668', 7, 'other', 'West Alexysbury', 1, 'Toy Run', '1', '43', '32406 Glover Mountain Suite 570', '79528 Moses Ford Apt. 272', '86561', '-43.775691', '137.188967', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(47, 'Tiana Skiles', '1-947-575-9018', 5, 'other', 'East Kyleigh', 2, 'Dicki Station', '7', '50544', '5137 Rath Radial Apt. 493', '2686 Hahn Square', '88046', '-56.078328', '133.780931', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(48, 'Prof. Erika Armstrong DDS', '+18622210424', 10, 'Home', 'Meghanburgh', 4, 'Gwen Summit', '7', '278', '399 Travon Causeway', '9618 Walter Land Suite 854', '06923', '-74.261059', '155.167571', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(49, 'Janae Hegmann', '1-540-440-2962', 10, 'other', 'East Selmerfurt', 3, 'Rodger Fork', '3', '86211', '987 Towne Cliff', '70728 Emmanuel Station', '43213-5661', '-24.491441', '15.57134', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(50, 'Miss Brigitte Wisoky MD', '+1 (740) 480-6614', 11, 'office', 'East Jeanne', 7, 'Reichert Island', '9', '730', '16839 Ella Mall Apt. 842', '3104 Zboncak Shoals', '03040', '67.743258', '-69.577985', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(51, 'Sigurd Medhurst', '+1.916.249.4794', 6, 'office', 'Gissellefurt', 10, 'Murray Trail', '4', '32577', '57875 Koepp Loaf Apt. 486', '50872 Consuelo Spur', '28224-6864', '-75.183326', '-143.195188', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(52, 'Damion Wiza', '+1 (928) 401-3181', 7, 'office', 'Burleystad', 3, 'Lauretta Land', '9', '73614195', '36286 Wilber Point', '2724 Eldora Shores Suite 122', '98823-7958', '85.975228', '173.841712', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(53, 'Astrid Nikolaus', '+12065694761', 9, 'other', 'South Crystel', 10, 'Wolf Mews', '4', '57436', '13232 Gabriel Trace', '2965 Rodriguez Isle Suite 791', '17690', '-86.078396', '-112.153688', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(54, 'Tommie Gutmann', '+1-401-950-6589', 7, 'Home', 'East Finntown', 4, 'Ryann Trail', '2', '271927', '400 Grady Fall', '399 Johns Road Apt. 861', '14463-3383', '37.185703', '-54.499709', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(55, 'Miss Ines Kuhn', '+1 (502) 978-0681', 11, 'other', 'Port Devante', 8, 'Aileen Harbors', '1', '46', '78991 Zetta Knolls Apt. 318', '27658 Hessel Wall', '01982-5517', '73.520158', '-7.620625', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(56, 'Dr. Wilburn Bernhard III', '1-731-554-5412', 5, 'other', 'North Terranceshire', 2, 'Cruickshank Lakes', '5', '502673', '26512 Vandervort Streets Apt. 130', '8387 Earnestine Land', '70358-3467', '-65.103836', '-156.202557', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(57, 'Jacklyn Olson', '847.343.0421', 10, 'other', 'Lake Emilianoview', 4, 'Rippin Lights', '1', '20678257', '474 Fay Prairie Apt. 855', '6907 Williamson Forks', '82897', '64.786939', '78.005794', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(58, 'Brooke Jones', '1-253-905-4848', 2, 'office', 'Bertland', 9, 'Francis Valley', '6', '6196028', '5364 Marquardt Unions', '575 Coby Inlet', '34816', '-10.922848', '-93.080823', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(59, 'Karianne Hauck DVM', '(213) 743-4692', 8, 'Home', 'South Talia', 9, 'Terrence Parkway', '5', '2231', '5373 Predovic Ville Apt. 057', '2917 Von Glen', '07851-7866', '-48.127862', '25.465548', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(60, 'Finn Lang V', '(320) 857-0390', 8, 'other', 'New Lulu', 6, 'Cummerata Spur', '9', '69766385', '239 Jenkins Ranch Apt. 916', '7805 Roberts Crest Suite 700', '87607-7600', '13.241021', '160.821909', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(61, 'Hazle Zieme', '1-352-525-1770', 11, 'other', 'Lorenzport', 1, 'Annabel Turnpike', '3', '9407', '27205 Aurelie Hill Suite 015', '596 Ayden Streets', '45656-8393', '11.924265', '-83.707175', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(62, 'Dr. Gerardo Keeling', '1-743-462-4216', 1, 'Home', 'South Sammyburgh', 8, 'Floy Unions', '8', '21763', '419 Monica Parkways', '295 Wiza Mall Suite 715', '10866', '27.607656', '63.582275', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(63, 'Dr. Robbie Lowe', '(878) 200-9154', 1, 'office', 'North Travisshire', 6, 'Sydnie Brooks', '2', '14647738', '2648 Schaefer Skyway Apt. 865', '615 Luna Way Suite 344', '66946', '27.734383', '7.183302', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(64, 'Lorna Franecki', '1-412-580-3511', 4, 'Home', 'New Valerieborough', 4, 'Auer Squares', '6', '8044868', '881 Annamae Forges Apt. 041', '75677 Lucie Lakes Suite 042', '59612', '-14.083965', '-172.32381', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(65, 'Aric Bayer MD', '810-906-6611', 8, 'other', 'Gerlachview', 1, 'Eloy Fields', '2', '816', '3702 Shields Valley', '73329 Tina Junctions Apt. 562', '37591-4260', '9.977065', '-179.310398', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(66, 'Edwina Ferry V', '(717) 627-2815', 9, 'other', 'North Miguel', 5, 'Kuhlman Wall', '9', '33', '64629 Macejkovic Harbors', '25690 Von Causeway Apt. 422', '82314', '-18.010651', '51.088482', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(67, 'Mina Bosco DVM', '747.551.2952', 1, 'other', 'Haagshire', 10, 'Kiel Bypass', '2', '46', '162 Kemmer Lock Apt. 240', '5159 Teagan Camp', '10225', '9.829446', '38.600741', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(68, 'Mike Mosciski', '+1.540.443.3069', 7, 'other', 'Lake Magdalena', 2, 'Romaguera Underpass', '4', '8118721', '7237 Pollich Vista', '3793 Judge Manor Apt. 001', '63835-2188', '45.111463', '-70.997944', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(69, 'Beth Volkman', '1-681-275-2127', 4, 'office', 'New Dameonstad', 2, 'Mabel Cliff', '8', '3070', '898 Pat Mill Apt. 972', '3065 Aubrey Coves Suite 931', '42868', '-65.947451', '43.116283', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(70, 'Viva Muller', '(309) 438-6098', 7, 'other', 'East Colleen', 5, 'Maritza Hollow', '9', '9737', '79995 Richard Row Apt. 683', '20740 Funk Fork', '96933-8532', '55.975325', '132.805293', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(71, 'Kelley Senger', '+15207425215', 10, 'office', 'Port Freddie', 2, 'O\'Hara Brooks', '5', '418835393', '9731 Keven Corners Apt. 305', '89477 Chesley Plains', '11632-4524', '-64.841204', '-88.970999', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(72, 'Mrs. Fay Batz', '(484) 519-4394', 9, 'office', 'Gradyland', 7, 'Antonietta Junctions', '9', '4260', '77994 Reichert Crest', '991 Layne Fall Suite 731', '13416-4712', '-30.602478', '-35.596817', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(73, 'Nikko Heidenreich', '319-884-8186', 8, 'office', 'South Bill', 6, 'Grayce Lakes', '8', '964069649', '27045 Kiera Orchard Apt. 727', '3108 Becker Hills Suite 666', '29873-8013', '-5.662874', '124.564506', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(74, 'Eriberto Bahringer', '563.824.5876', 9, 'other', 'Louveniashire', 7, 'Marcus Drive', '2', '443', '8550 Mayer View Apt. 803', '356 Emmerich Mill', '90635-8915', '-2.480178', '35.330161', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(75, 'Rhoda Kiehn', '240.422.6261', 10, 'office', 'Luciusberg', 2, 'Raheem Underpass', '7', '955', '48940 Reichel Bridge', '22651 Elwyn Springs', '27722-3561', '-42.5059', '-81.364804', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(76, 'Brycen O\'Conner', '248-283-5686', 7, 'Home', 'Sonyafort', 3, 'Von Mountains', '2', '644', '690 Krystel Highway Suite 253', '13683 Grady Station Suite 168', '00585-3827', '-61.881311', '178.270533', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(77, 'Alvera Adams', '872-927-1769', 9, 'Home', 'Medhursthaven', 8, 'VonRueden Mall', '2', '435841547', '498 Hintz Mills', '2574 Kuhn Ferry', '33272-9412', '1.50433', '150.924782', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(78, 'Mr. Emanuel Kozey III', '(224) 855-2131', 5, 'Home', 'Kihnhaven', 3, 'Beer Pass', '2', '6', '61320 Ritchie Via Apt. 817', '172 Prosacco Estate Suite 187', '64186-0347', '81.51809', '48.211861', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(79, 'Evelyn Greenfelder MD', '325-669-7207', 10, 'other', 'Violachester', 8, 'Dejah Plains', '5', '8737', '3366 Ray Squares Apt. 818', '1127 Keven Passage', '09613-5875', '24.804408', '-14.428407', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(80, 'Marion Fritsch', '+16617010377', 4, 'Home', 'Baumbachport', 9, 'Daniel Place', '1', '74122', '298 Hintz Walk', '606 Schultz Terrace Apt. 945', '52572', '19.624523', '78.426873', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(81, 'Palma Blick III', '443.499.5619', 2, 'other', 'New Kalehaven', 5, 'Hartmann Inlet', '6', '161193670', '6877 Carlee Streets', '356 Kozey Stravenue Apt. 297', '93285', '41.48132', '-17.959324', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(82, 'Saul Kunze', '209.448.8966', 11, 'office', 'Goodwinshire', 8, 'Rau Square', '3', '531944', '87444 Pouros Forest', '573 Charles Road Suite 106', '69564-8055', '87.770159', '-149.74631', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(83, 'Leonora West III', '931-597-5599', 3, 'other', 'Port Francisca', 1, 'Rosie Corner', '9', '9729458', '40189 Harvey Stravenue Apt. 180', '29055 Trystan Light', '65655-9321', '54.236802', '-11.563579', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(84, 'Dr. Cordell Koss DVM', '(806) 253-1240', 5, 'office', 'Hillmouth', 6, 'Anais Causeway', '7', '151896281', '9667 Bradtke Shore Suite 323', '797 Edyth Drive Suite 627', '91827-9813', '-63.019658', '-60.608906', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(85, 'Elisa Parker PhD', '+15855296721', 10, 'Home', 'Petraton', 8, 'Geovany Station', '5', '42280', '342 Beahan Fall Suite 433', '14178 Alvera View Suite 416', '10786', '-88.919303', '91.664925', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(86, 'Jayne Ullrich DDS', '321.467.2926', 10, 'Home', 'Joyceberg', 7, 'Barton Spur', '9', '14377409', '42108 Sibyl Squares', '16090 Schamberger Neck Suite 295', '17171-5878', '-46.301184', '141.257588', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(87, 'Dr. Hayley Stehr', '1-731-338-3615', 5, 'office', 'Jeraldhaven', 5, 'Ernie Roads', '5', '751', '9914 Romaguera Mission', '10147 Noel Extension', '66899', '89.70118', '-56.271212', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(88, 'Foster Gaylord', '+1-540-909-7428', 10, 'other', 'Konopelskistad', 10, 'Labadie Path', '7', '42264', '4177 Valerie Trace', '7362 Shanahan Park Suite 985', '42395-5413', '74.147396', '-172.142064', 0, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(89, 'Darrick Armstrong', '818-977-0602', 3, 'other', 'Marksshire', 1, 'Warren Vista', '9', '9', '34936 Allison Shoal Apt. 304', '9669 Myrtle Ramp Apt. 159', '19313', '18.476867', '64.346776', 1, NULL, '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(90, 'Ceasar Berge MD', '+1 (309) 726-7418', 1, 'Home', 'South Loyborough', 5, 'Dietrich Lakes', '2', '2608296', '885 Lowe Spur Suite 568', '76689 Hailie Isle', '54707', '17.094391', '-56.268988', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(91, 'Aileen Ernser', '+1 (270) 217-2073', 4, 'office', 'Hilpertchester', 7, 'Harrison Junctions', '7', '701684', '7709 Price Avenue Suite 105', '2583 Douglas Islands Suite 617', '99167-8465', '-21.738671', '168.936187', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(92, 'Bud Kautzer', '+1-985-271-5505', 7, 'Home', 'Eulahbury', 6, 'Johanna Lane', '9', '3666', '78534 Osbaldo Forges Suite 367', '8846 Rau Tunnel', '82852-4153', '-37.993904', '33.001943', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(93, 'Mr. Wilson Stracke', '458-297-3451', 6, 'Home', 'North Consuelo', 9, 'Stokes Rest', '7', '66782', '66893 Gerhold Circle', '33541 Medhurst River', '87108-4393', '-1.224345', '52.545995', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(94, 'Prof. Zane Walter', '+1.580.241.7682', 4, 'office', 'Bayleefurt', 10, 'Ondricka Parkway', '2', '267901', '528 Runolfsdottir Roads', '3409 Osvaldo Fields Apt. 363', '26455', '5.305669', '173.426969', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(95, 'Mrs. Elissa Wiza Sr.', '865-796-2552', 2, 'Home', 'West Garrickshire', 6, 'Dahlia Crest', '4', '11', '48528 Bernadine Centers', '70234 Feil Mews Suite 493', '32708', '16.881242', '-131.110315', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(96, 'Lorine Nicolas', '(248) 967-2826', 9, 'office', 'Delilahchester', 10, 'Francisca Skyway', '1', '15946743', '212 Gislason Streets Apt. 185', '6323 Prosacco Stravenue Suite 274', '46244-3315', '37.58742', '165.653316', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(97, 'Iva Skiles', '256-847-2679', 5, 'Home', 'West Blake', 9, 'Dana View', '5', '615', '984 Dee Square', '550 Kirlin Motorway', '16057', '-45.515523', '134.192121', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(98, 'Isabell Anderson V', '1-443-513-3493', 10, 'office', 'Lake Lawsonmouth', 7, 'Alberta Courts', '4', '699626', '694 Jonathon Divide Apt. 014', '9804 Marguerite Fork Suite 128', '95782-8747', '64.862204', '-99.498137', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(99, 'Kitty Hodkiewicz V', '1-920-918-3309', 9, 'office', 'Port Ubaldo', 6, 'Skiles Unions', '4', '49', '273 Kiel Summit', '13648 Nikita Mall', '00291', '-13.95106', '-107.163827', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(100, 'Elwyn Skiles', '(540) 987-6964', 5, 'other', 'Gerholdshire', 2, 'Eichmann Plains', '6', '79626', '323 Annie Mountain', '621 Concepcion Lights Suite 595', '34281', '64.613863', '163.171147', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(101, 'Edwina Lynch', '+1-458-367-2723', 1, 'office', 'Baumbachhaven', 8, 'Stan Rue', '3', '2', '351 Gwen Run', '6384 King Loaf Suite 807', '80130', '-4.597371', '73.326892', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(102, 'Prof. Gerald Kunde DDS', '(361) 838-3096', 9, 'Home', 'West Erin', 5, 'Champlin Street', '6', '82', '2089 Dicki Prairie Suite 306', '85609 Wilkinson Villages Suite 511', '50408', '78.600414', '70.847325', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(103, 'Dr. Ayana Wilderman V', '272-456-3113', 10, 'office', 'Boganshire', 2, 'Effertz Mills', '8', '277854', '57671 Enid Course Suite 248', '92693 Marquardt Tunnel Apt. 447', '10206', '-76.233854', '134.531953', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(104, 'Chet Medhurst PhD', '(720) 307-4348', 1, 'other', 'Fadelmouth', 7, 'Wyman Views', '7', '5924968', '46003 Dovie Union Suite 123', '3259 Karolann Spurs', '57359-3116', '-76.898812', '-173.669319', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(105, 'Leann Rosenbaum', '269-255-2293', 9, 'office', 'West Reese', 3, 'Paul Brook', '7', '7625', '974 Lockman Glen Suite 767', '179 Rosalinda Bypass', '19540', '-65.71002', '-132.309081', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(106, 'Antone Weber', '+1-551-813-3954', 2, 'Home', 'Goldnerfurt', 8, 'Savanna Fort', '5', '486840799', '1488 Fadel Landing Suite 493', '5429 Cruickshank Drives Apt. 407', '46563-0923', '66.267141', '-66.043857', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(107, 'Monserrate Glover', '(341) 588-4512', 8, 'office', 'South Mariana', 6, 'Marvin Dam', '7', '606597550', '560 Trinity Shoals', '1357 Upton Squares', '12279-1114', '82.609673', '59.352243', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(108, 'Doug Feil', '484.424.8635', 1, 'office', 'New Tatumville', 6, 'Lexi Forks', '5', '5', '68941 Salvador Park', '81053 Cormier Parkways', '07375-0459', '8.578902', '52.929032', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(109, 'Lesley McLaughlin', '+1.380.531.4876', 4, 'office', 'New Reecetown', 10, 'Vandervort Meadows', '2', '72144941', '4635 Bauch River', '8777 McGlynn Port Apt. 823', '65191', '-65.557866', '96.210067', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(110, 'Zita Smith', '+16189830594', 11, 'Home', 'East Nonaport', 7, 'Jewell Grove', '7', '10440', '679 Coralie Well Suite 464', '60328 Benedict Junctions Apt. 975', '13286-4250', '-39.94341', '-178.700026', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(111, 'Mohammad Simonis V', '747.440.0289', 3, 'office', 'West Huldaburgh', 5, 'McKenzie Mission', '4', '54972', '8026 Garret Square', '3200 Sylvia Ridges Apt. 157', '03331-1263', '13.103444', '-73.601942', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(112, 'Mrs. Burnice Treutel III', '+1 (860) 414-0390', 6, 'Home', 'East Carlos', 10, 'Bernier Isle', '4', '1867', '27319 Brekke Ridges', '8704 Marianna River', '03775-1075', '33.275918', '-152.400171', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(113, 'Miss Renee Predovic', '1-316-952-4910', 5, 'office', 'Tristonland', 2, 'Gusikowski Crossing', '1', '288573', '1859 Witting Run Suite 961', '2382 Theodora Tunnel Apt. 471', '34770', '-70.874427', '-38.706075', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(114, 'Jazmyne Breitenberg', '586-858-5458', 1, 'office', 'New Marietta', 10, 'Waylon Bypass', '8', '349970', '944 Jackeline Skyway Suite 161', '2984 Aracely Corner', '98303-8249', '28.056618', '29.890185', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(115, 'Eldora Nicolas', '413-278-0972', 2, 'other', 'New Trevorfort', 1, 'Angelita Burgs', '4', '5329477', '83569 Adrien Ridges', '10634 Lakin Isle Suite 615', '28706-6205', '-28.116646', '89.496002', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(116, 'Dr. Reggie Walter', '908.957.0173', 1, 'other', 'West Twila', 3, 'Halvorson Groves', '4', '0', '857 Hintz Field', '4718 Bogisich Circles', '57236', '-35.156651', '-136.363617', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(117, 'Bridgette Kiehn MD', '952-530-9441', 6, 'other', 'Trishaport', 2, 'Abbey Views', '4', '599008', '2266 Kristina Flats', '2709 Marlon Roads', '27028', '-6.239719', '97.104317', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(118, 'Dr. Myrtie Pagac II', '+19287808146', 7, 'office', 'Maxwellton', 3, 'Yoshiko Pine', '7', '4614311', '930 Halvorson Mountain Apt. 221', '73422 Faye Turnpike', '08495-4572', '-5.702054', '-170.643948', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(119, 'Abelardo Rice', '(769) 491-7299', 1, 'office', 'East Sigridborough', 5, 'Jairo Cove', '4', '68396434', '1069 Feeney Corners Suite 199', '463 Quigley Islands', '43417', '-55.113093', '47.62178', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(120, 'Dr. Noble Macejkovic II', '+1.281.293.5421', 9, 'other', 'East Marina', 2, 'Hermann Island', '1', '622040545', '297 Akeem Rue Suite 990', '90465 Stephon Locks', '22778', '37.784855', '61.419801', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(121, 'Prof. Carmelo Doyle DVM', '1-346-594-2111', 4, 'other', 'Lake Buford', 8, 'Ondricka Street', '1', '2278581', '823 Sienna Circles Suite 451', '44058 Fredrick Islands', '18740', '61.834491', '171.421042', 0, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55'),
(122, 'Elouise McKenzie', '(478) 453-8065', 2, 'office', 'South Lon', 7, 'Ritchie Gateway', '7', '300', '715 Johns Heights Apt. 007', '683 Danielle Forest Suite 628', '28630-2864', '-83.2743', '-162.535031', 1, NULL, '2026-10-13 10:34:55', '2026-10-13 10:34:55');

-- --------------------------------------------------------

--
-- Table structure for table `admin_coupons`
--

CREATE TABLE `admin_coupons` (
  `coupon_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ads`
--

CREATE TABLE `ads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `ads`
--

INSERT INTO `ads` (`id`, `title`, `media_id`, `status`, `created_at`, `updated_at`, `banner`) VALUES
(1, 'Special Deal', NULL, 1, '2026-10-13 10:52:44', '2026-10-13 10:52:44', 'files/1/ads-1.png'),
(2, 'Limited Edition', NULL, 1, '2026-10-13 10:52:44', '2026-10-13 10:52:44', 'files/1/banner/Banner-2.png');

-- --------------------------------------------------------

--
-- Table structure for table `areas`
--

CREATE TABLE `areas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `delivery_amount` double DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `distance` double DEFAULT 0,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `price_per_km` double DEFAULT NULL,
  `price_per_min` double DEFAULT NULL,
  `polygon_coordinates` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`polygon_coordinates`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `areas`
--

INSERT INTO `areas` (`id`, `name`, `delivery_amount`, `is_active`, `created_at`, `updated_at`, `distance`, `latitude`, `longitude`, `price_per_km`, `price_per_min`, `polygon_coordinates`) VALUES
(1, 'Stantonshire', 8, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(2, 'New Lina', 96, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(3, 'Port Ismael', 50, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(4, 'Kautzerton', 64, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(5, 'New Duncan', 91, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(6, 'North Deangelochester', 90, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(7, 'New Alphonsofort', 31, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(8, 'Mellieport', 35, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(9, 'Alexandriamouth', 95, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL),
(10, 'North Betsy', 24, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52', 0, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `media_id`, `shop_id`, `description`, `status`, `created_at`, `updated_at`, `banner`, `url`) VALUES
(33, 'Exclusive Smart Wearables & Audio', NULL, NULL, 'Up to 50% discount on top brand electronics', 1, '2026-10-13 15:31:47', '2026-10-13 15:31:47', 'files/1/banner/watch banner.png', '/products'),
(34, 'Trendy Fashion & Streetwear', NULL, NULL, 'Explore the newest arrival collection', 1, '2026-10-13 15:31:47', '2026-10-13 15:31:47', 'files/1/banner/Banner-2.png', '/products'),
(35, 'Exclusive Brand Specials & Mega Deals', NULL, NULL, 'Limited-time special prices across all departments', 1, '2026-10-13 15:31:47', '2026-10-13 15:31:47', 'files/1/ads-1.png', '/products');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `title_ar` varchar(255) DEFAULT NULL,
  `title_bn` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` longtext NOT NULL,
  `description_ar` longtext DEFAULT NULL,
  `description_bn` longtext DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `blog_thumbnail` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `user_id`, `title`, `title_ar`, `title_bn`, `slug`, `media_id`, `category_id`, `description`, `description_ar`, `description_bn`, `is_active`, `created_at`, `updated_at`, `blog_thumbnail`) VALUES
(1, 1, 'Id animi modi esse ut.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'id-animi-modi-esse-ut', 250, 9, 'Culpa repellendus excepturi similique officia nihil iste ex. Odio consequuntur ut rerum sequi et.\n\nUnde perferendis exercitationem blanditiis rerum soluta aut. Error molestiae nihil sint corrupti. Harum veniam et quia porro. Rerum ut occaecati distinctio.\n\nDolore illum nulla eum ullam aperiam ea aspernatur. Nisi voluptatem tenetur voluptatibus consectetur dolores sapiente consequatur. Harum unde eaque ex fuga voluptates qui omnis.\n\nVoluptatibus molestiae tenetur debitis minus a. Ab deserunt delectus eveniet ad est accusantium. Nostrum illum voluptates aut quia reprehenderit doloribus praesentium quia. Facere autem pariatur ratione est.\n\nId officia voluptas accusantium minima. Earum sint ipsum voluptatem ipsa. Mollitia ipsam ullam delectus sunt error.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 1, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(2, 1, 'Doloremque quidem nisi aut.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'doloremque-quidem-nisi-aut', 251, 6, 'Velit corrupti sed tempore ea. Recusandae tempora facere sapiente minima omnis rerum rem. Laudantium neque odit numquam iure vel aut. Incidunt quisquam sunt est et dolores aut voluptatum aut. Aut ut at dignissimos qui est nostrum sed.\n\nOfficia a aspernatur ipsa omnis dolor et qui. Est quia aut repudiandae qui. Aliquid placeat voluptates qui.\n\nSequi cum similique qui labore ad voluptas corporis. Tenetur ducimus maxime porro. Et molestias sequi voluptatem quia culpa. Repudiandae aut aspernatur quia molestiae temporibus.\n\nEt facilis nulla et eius voluptatem odio occaecati. Qui a aperiam voluptatibus ea exercitationem et. Voluptatem exercitationem et ullam quia nam ut magnam. Expedita provident quo asperiores et repellendus rerum enim.\n\nEnim aut saepe dicta atque. Quaerat est sunt asperiores sit dolorem. Nesciunt culpa excepturi id vel assumenda fuga aliquam.\n\nRepudiandae non ut enim est harum veniam. Et illo sit ut. Est voluptatem aliquid aut quia provident facere. Enim ipsum alias natus incidunt quis.\n\nQuam sed et vel aspernatur ex voluptates. Harum qui aut velit eaque. Optio et itaque dignissimos eum laudantium voluptas perspiciatis. Quas iusto quae fuga velit quam quos est.\n\nRepellendus impedit sit quas pariatur blanditiis at assumenda. Recusandae porro est eos ut. Est qui magnam natus est amet dolorem architecto veniam. Nisi autem magni quae adipisci veritatis temporibus voluptas.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(3, 1, 'Excepturi est unde ut sint.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'excepturi-est-unde-ut-sint', 252, 4, 'Sit rerum ea similique rerum ipsa omnis quia. Consequatur reprehenderit quae voluptas eius recusandae sit quis. Et aut quibusdam dicta quidem ut. Quia soluta eligendi minima iusto eveniet.\n\nVoluptatibus recusandae debitis nostrum. Accusantium in eligendi incidunt non. Omnis fuga laboriosam optio quia consectetur pariatur.\n\nOmnis tempora qui accusantium quidem ullam officia. Laborum sapiente et facere fuga dicta. Et deleniti tenetur in fuga consectetur cumque sed blanditiis. Suscipit aut vel dignissimos quam saepe incidunt quod. Repudiandae consequatur esse ex dicta laborum aut voluptas consequatur.\n\nMaxime officiis omnis tempora unde eos. Voluptatem rerum nihil odit amet. Quam velit molestias dolores inventore veritatis at. Voluptatem est sunt harum qui eos et.\n\nNostrum est voluptates asperiores eius sit voluptates. Et consectetur blanditiis iusto impedit iste harum ratione commodi. Ut omnis ut est dolores et expedita. Eum in harum accusantium aut.\n\nQuam tempora et rerum quidem quidem. Totam sequi labore nostrum assumenda rerum. Fugiat voluptatibus omnis est ea consectetur totam.\n\nMagnam dolor sunt fugit et. Architecto modi nihil iste nemo voluptatem est perferendis. Porro eveniet doloremque qui suscipit et.\n\nAsperiores quia recusandae explicabo neque numquam natus dolor non. Et deserunt sunt consectetur cumque non ut. Labore voluptate est est repellat non omnis.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 1, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(4, 1, 'Unde sint delectus dolorum excepturi soluta quibusdam.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'unde-sint-delectus-dolorum-excepturi-soluta-quibusdam', 253, 8, 'Ut iure omnis non repudiandae voluptas aut corporis provident. Sapiente sapiente magni laboriosam rem quis qui velit assumenda. Iste aut inventore eveniet.\n\nAutem et natus architecto sed inventore et nam. Ut error iste dolorem magnam deleniti ut repellendus sit. Minus velit ratione voluptatibus doloremque id est cum.\n\nSequi est veritatis dolor placeat rerum impedit. Dignissimos facilis accusantium cum asperiores recusandae rerum nihil. Sit qui id esse aliquid. Rerum sed ratione vero et unde.\n\nCorrupti nemo neque ut nobis doloremque. Id possimus cupiditate sunt nesciunt itaque commodi placeat. Perspiciatis suscipit temporibus aliquid sed maxime consequatur odio. Molestias nam quasi ut accusamus aut.\n\nAsperiores sed veritatis expedita hic incidunt. Est nihil consequatur sunt itaque eaque enim. Sed explicabo cumque esse qui iusto.\n\nSint aut voluptas perferendis aut rerum. Autem eum similique nam quibusdam asperiores reprehenderit.\n\nDolorem error eum quam rerum. Rem consequatur eligendi aperiam nulla suscipit. Molestiae quia facilis soluta ut minus iusto fugiat. Porro cum excepturi est nostrum.\n\nOptio et accusamus quos nesciunt et non. Nesciunt in et amet sint et enim. Possimus est molestiae tempora accusantium sint dignissimos. At consequuntur et totam qui id.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 1, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(5, 1, 'Voluptatibus incidunt totam dolor commodi sed.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'voluptatibus-incidunt-totam-dolor-commodi-sed', 254, 1, 'Modi quo cupiditate vel. Omnis quis velit nemo eius.\n\nEt quis a vel similique eos accusantium. Est quas aliquid eos aut et qui. Aut ea quisquam ea sed tenetur.\n\nCulpa est quis itaque dolorum. Consequatur sed aut sint tempore atque. Voluptas ipsam id quod soluta laudantium neque. Odit quis cupiditate in dolores et.\n\nAut iusto in aliquam veniam sint ipsum. Veritatis consequatur exercitationem ut optio dolores. Pariatur fugit minus saepe voluptatibus nihil aliquid.\n\nAperiam perferendis ut dolor sequi facilis qui voluptatum. Similique eos voluptatem tempora quasi consectetur. Ratione perferendis est quo natus beatae aspernatur harum. Quaerat iusto officia consectetur eum recusandae ipsa eius.\n\nPerferendis quia consequatur quidem hic quisquam. Natus nobis quo asperiores et laborum corrupti. Quo quia numquam et.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 1, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(6, 1, 'Unde distinctio iure in assumenda aliquam dolore facere.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'unde-distinctio-iure-in-assumenda-aliquam-dolore-facere', 255, 3, 'Soluta suscipit officia quia laudantium. Illo perferendis nihil sunt. Tempora qui error aperiam dignissimos perspiciatis.\n\nEt deserunt deleniti occaecati voluptatibus. Numquam ipsa occaecati sapiente fugit debitis minus. Labore qui nisi quia et quis sint suscipit. Ad id voluptatum at soluta tempora quod.\n\nDucimus adipisci alias id voluptatem rem facere. Dolores expedita ut autem in adipisci cum. Ut blanditiis perspiciatis vitae sed sed asperiores.\n\nSapiente eligendi et suscipit. At rerum omnis enim vel facilis qui minus. Omnis totam qui perferendis sint nihil quisquam tempora. Ipsam dolorem sint sit sed molestiae.\n\nDoloremque atque aspernatur ab cupiditate. Commodi perferendis dolores et recusandae ipsum. Assumenda in deserunt vel ipsum perferendis. Ex pariatur in omnis.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(7, 1, 'Veritatis voluptatem explicabo molestias ut inventore.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'veritatis-voluptatem-explicabo-molestias-ut-inventore', 256, 3, 'Ipsum eligendi voluptatum et eaque sit voluptatem. Maxime est consequatur asperiores officia voluptatem consequatur quidem. Maxime harum eligendi fugiat inventore possimus praesentium ut aut. Sunt sit atque placeat voluptatibus sed voluptatem aliquam ut.\n\nFugiat dicta rerum provident fugit vel omnis facilis. Aut illum eum aliquid nesciunt. Ipsa odit quae dolores fugit et molestiae aperiam.\n\nQui temporibus nulla vel saepe excepturi maiores et. Consectetur architecto reprehenderit eaque commodi rerum omnis. Itaque corporis mollitia corrupti. Nisi officia a libero nulla. Sed vel consequatur soluta natus porro dicta.\n\nVoluptatem dicta vel rem eaque. Qui consequatur eius odit ut. Sint perspiciatis velit odit expedita.\n\nRerum dolor distinctio animi repellendus quisquam et. Omnis et debitis tempora nihil fuga libero. Tempora repellat praesentium qui est.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(8, 1, 'Quasi nostrum qui aut ullam nobis.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'quasi-nostrum-qui-aut-ullam-nobis', 257, 5, 'Aut ut suscipit et non laborum omnis quisquam. Quo dolorum necessitatibus quia aut cumque temporibus. Voluptas ab iure est nulla expedita qui fugit.\n\nDistinctio consequatur unde et inventore. Aspernatur impedit atque sed voluptas corporis eveniet amet. Non eaque at enim est eligendi porro. Et illo minus dolor cum maiores eligendi.\n\nEst ut magni enim ut praesentium dolorem quibusdam. Fugiat et sed et est eos quam.\n\nUnde vel deleniti optio. Aut nemo nihil ea repellendus. Expedita non aut nesciunt.\n\nUt vitae atque sint in. Dolores provident impedit omnis necessitatibus earum culpa. Dolorem aut quod enim enim. Eius suscipit doloremque quia perferendis accusamus saepe unde.\n\nQui velit illo culpa laudantium dolores earum veritatis. Ut porro dolores odio cum omnis minima rem sint. Commodi tenetur numquam excepturi illum dolor.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(9, 1, 'Provident asperiores dolorem eaque ratione at quasi natus.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'provident-asperiores-dolorem-eaque-ratione-at-quasi-natus', 258, 4, 'Quo nisi incidunt amet magni maiores. Ea a quibusdam cupiditate dolores et. Ea deserunt aut et illum nisi ea.\n\nIllum rerum deleniti quidem beatae reiciendis excepturi. Aliquid quis autem quo vero atque cumque quasi. Qui sunt cumque inventore optio saepe tempore. Est quis possimus unde et.\n\nDeleniti unde aliquam porro ducimus. Ea asperiores temporibus delectus nobis laborum. Illo nulla distinctio ipsa et sint ullam. Qui qui cupiditate labore quia.\n\nQuo et maxime commodi eveniet voluptatibus. Rerum quos ut facere. Et tempore fuga quibusdam earum laboriosam at et. Harum aspernatur unde ut animi asperiores dignissimos reprehenderit. Debitis explicabo delectus quae quo aut minima provident.\n\nQuia laudantium hic rem voluptates. Incidunt itaque ut sit dolores aut. Iste facilis et nobis. Vitae accusamus minus aliquid ullam temporibus autem qui.\n\nEnim velit aperiam quo quia sapiente ex vel ut. Est qui qui ut sed non perferendis corporis illo. Est aut vitae et. Dolor eaque est dolorem facere nihil et et itaque.\n\nOmnis incidunt veritatis et molestiae nam nam impedit. Alias incidunt excepturi voluptatum est dolorem doloremque et consequuntur. Sit aliquid eum voluptatibus eos voluptatibus et quis.\n\nCorrupti ut iure consequuntur blanditiis. Consequatur distinctio ea et optio aut. Libero voluptatem repellat modi voluptatem.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(10, 1, 'Totam commodi qui libero odit.', 'مقالة تجريبية عن التسوق الإلكتروني', NULL, 'totam-commodi-qui-libero-odit', 259, 11, 'Et molestias fuga et quisquam vel ullam. Velit commodi praesentium placeat sed. Et ipsum mollitia rem quisquam possimus. Fugit et amet illo officiis fugit doloremque optio.\n\nEius voluptatem nulla aut delectus nisi expedita fugit qui. Rerum temporibus ea rerum voluptas consequatur maxime. Ut ut quam placeat non rerum quia molestiae. Maxime minima sed temporibus dolor.\n\nQuo consequuntur non iure accusantium est velit et. Beatae amet dicta ut quis. Dolorem sapiente dignissimos ut sunt quia. Quasi quam ad non rerum mollitia facilis.\n\nIpsa totam debitis placeat architecto. Commodi ut eligendi iste. Qui officiis autem nobis magnam ullam et.\n\nRepellat quas et dicta ut eos culpa. Cupiditate sed tenetur laudantium libero consequatur. Modi aut ut tempora fuga non natus. Hic et quos amet unde iste sit.\n\nPariatur ut et autem. Enim doloremque non et suscipit a ut. Ea voluptas consequatur cum molestias maxime error.\n\nDebitis ullam odit est dolore a sit qui. Exercitationem temporibus consequatur provident id. Dolore dolores est sunt libero dicta sapiente eos.', 'هذا محتوى عربي تجريبي للمقالة يساعد على اختبار عرض المدونات متعددة اللغات داخل المتجر.', NULL, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `blog_tags`
--

CREATE TABLE `blog_tags` (
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_views`
--

CREATE TABLE `blog_views` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `brand_thumbnail` varchar(255) DEFAULT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `name_bn` varchar(255) DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `brand_thumbnail`, `name_ar`, `name_bn`, `media_id`, `shop_id`, `is_active`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'Nike', 'nike', NULL, 'নাইকি', NULL, 53, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(2, 'Adidas', 'adidas', NULL, 'অ্যাডিডাস', NULL, 54, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(3, 'Apple', 'apple', NULL, 'অ্যাপল', NULL, 55, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(4, 'Samsung', 'samsung', NULL, 'স্যামসাং', NULL, 56, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(5, 'Sony', 'sony', NULL, 'সনি', NULL, 57, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(6, 'HP', 'hp', 'files/1/Brand/HP.jpg', 'এইচপি', NULL, 58, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(7, 'Dell', 'dell', 'files/1/Brand/Dell.jpg', 'ডেল', NULL, 59, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(8, 'Lenovo', 'lenovo', 'files/1/Brand/Lenovo.jpg', 'লেনোভো', NULL, 60, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(9, 'Canon', 'canon', 'files/1/Brand/Canon.jpg', 'ক্যানন', NULL, 61, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(10, 'LG', 'lg', 'files/1/Brand/LG.jpg', 'এলজি', NULL, 62, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(11, 'Microsoft', 'microsoft', NULL, 'মাইক্রোসফট', NULL, 63, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(12, 'Puma', 'puma', NULL, 'পুমা', NULL, 64, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(13, 'H&M', 'hm', NULL, 'এইচ অ্যান্ড এম', NULL, 65, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(14, 'Zara', 'zara', NULL, 'জারা', NULL, 66, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(15, 'Gucci', 'gucci', 'files/1/Brand/Gucci.jpg', 'গুচি', NULL, 67, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(16, 'Toyota', 'toyota', NULL, 'টয়োটা', NULL, 68, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(17, 'Honda', 'honda', 'files/1/Brand/Honda.jpg', 'হোন্ডা', NULL, 69, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(18, 'BMW', 'bmw', 'files/1/Brand/BMW.jpg', 'বিএমডব্লিউ', NULL, 70, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13'),
(19, 'Mercedes-Benz', 'mercedes-benz', 'files/1/Brand/Mercedes-Benz.jpg', 'মার্সিডিজ-বেঞ্জ', NULL, 71, 1, 1, 1, '2026-10-13 10:34:52', '2026-10-14 17:18:13');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `access_token` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_buy_now` tinyint(1) NOT NULL DEFAULT 0,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `color` varchar(255) DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `customer_id`, `access_token`, `product_id`, `shop_id`, `is_buy_now`, `quantity`, `color`, `size`, `unit`, `created_at`, `updated_at`) VALUES
(2, 1, '', 45, 4, 1, 1, '3', '1', 'l', '2026-10-14 08:41:33', '2026-10-14 08:41:33'),
(3, 1, '', 5, 2, 0, 1, '1', '1', 'jar', '2026-10-14 11:34:08', '2026-10-14 11:34:08'),
(4, 1, '', 113, 5, 0, 1, '4', '3', 'bottle', '2026-10-14 11:34:14', '2026-10-14 11:34:14'),
(5, 1, '', 98, 5, 0, 1, '1', '2', 'ml', '2026-10-14 11:34:20', '2026-10-14 11:34:20');

-- --------------------------------------------------------

--
-- Table structure for table `cart_access_tokens`
--

CREATE TABLE `cart_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `access_token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `name_bn` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `order_by` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `type` varchar(255) DEFAULT 'other',
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `description_ar` longtext DEFAULT NULL,
  `description_bn` longtext DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `category_thumbnail` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `name_ar`, `name_bn`, `icon`, `banner`, `order_by`, `type`, `media_id`, `description`, `description_ar`, `description_bn`, `status`, `created_at`, `updated_at`, `category_thumbnail`) VALUES
(1, 'Electronics', 'electronics', 'ইলেকট্রনিক্স', NULL, 'files/1/Icon/Electronics-Icon.png', NULL, 1, 'other', NULL, 'Explore premium Electronics products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত ইলেকট্রনিক্স পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Electronics-Icon.png'),
(2, 'Fashion & Clothing', 'fashion-clothing', 'ফ্যাশন ও পোশাক', NULL, 'files/1/Icon/Cloth-Icon.png', NULL, 2, 'other', NULL, 'Explore premium Fashion & Clothing products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত ফ্যাশন ও পোশাক পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Cloth-Icon.png'),
(3, 'Beauty & Personal Care', 'beauty-personal-care', 'সৌন্দর্য ও ব্যক্তিগত যত্ন', NULL, 'files/1/Icon/Beauty-Icon.png', NULL, 3, 'other', NULL, 'Explore premium Beauty & Personal Care products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত সৌন্দর্য ও ব্যক্তিগত যত্ন পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Beauty-Icon.png'),
(4, 'Home & Living', 'home-living', 'হোম ও লিভিং', NULL, 'files/1/Icon/Home-Appliance-Icon.png', NULL, 4, 'other', NULL, 'Explore premium Home & Living products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত হোম ও লিভিং পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Home-Appliance-Icon.png'),
(5, 'Grocery & Essentials', 'grocery-essentials', 'মুদি ও নিত্যপ্রয়োজনীয় পণ্য', NULL, 'files/1/Icon/Groceries-&-Essentials-Icon.png', NULL, 5, 'other', NULL, 'Explore premium Grocery & Essentials products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত মুদি ও নিত্যপ্রয়োজনীয় পণ্য পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Groceries-&-Essentials-Icon.png'),
(6, 'Toys & Games', 'toys-games', 'খেলনা ও গেমস', NULL, 'files/1/Icon/Toys-&-Games.png', NULL, 6, 'other', NULL, 'Explore premium Toys & Games products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত খেলনা ও গেমস পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Toys-&-Games.png'),
(7, 'Sports & Outdoors', 'sports-outdoors', 'খেলাধুলা ও আউটডোর', NULL, 'files/1/Icon/Sports-&-Outdo..png', NULL, 7, 'other', NULL, 'Explore premium Sports & Outdoors products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত খেলাধুলা ও আউটডোর পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Sports-&-Outdo..png'),
(8, 'Books & Stationery', 'books-stationery', 'বই ও স্টেশনারি', NULL, 'files/1/Icon/Books-Icon.png', NULL, 8, 'other', NULL, 'Explore premium Books & Stationery products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত বই ও স্টেশনারি পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(9, 'Automotive', 'automotive', 'অটোমোবাইল ও যানবাহন', NULL, 'files/1/Icon/Automotive-Icon.png', NULL, 9, 'other', NULL, 'Explore premium Automotive products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত অটোমোবাইল ও যানবাহন পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(10, 'Health & Wellness', 'health-wellness', 'স্বাস্থ্য ও সুস্থতা', NULL, 'files/1/Icon/Health-Icon.png', NULL, 10, 'other', NULL, 'Explore premium Health & Wellness products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত স্বাস্থ্য ও সুস্থতা পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Health-Icon.png'),
(11, 'Jewelry & Accessories', 'jewelry-accessories', 'গয়না ও এক্সেসরিজ', NULL, 'files/1/Jewelry & Accessories.png', NULL, 11, 'other', NULL, 'Explore premium Jewelry & Accessories products chosen for quality, value, and everyday convenience.', 'উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত গয়না ও এক্সেসরিজ পণ্যের সমাহার দেখুন।', NULL, 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Jewelry & Accessories.png'),
(12, 'Footwear & Shoes', 'footwear-shoes', 'Footwear & Shoes', NULL, 'files/1/Items/Footwear.png', NULL, 12, 'other', NULL, NULL, NULL, NULL, 1, '2026-10-14 06:10:21', '2026-10-14 06:10:21', 'files/1/Items/Footwear.png'),
(13, 'Watches & Accessories', 'watches-accessories', 'Watches & Accessories', NULL, 'files/1/Items/Watches.png', NULL, 13, 'other', NULL, NULL, NULL, NULL, 1, '2026-10-14 06:10:21', '2026-10-14 06:10:21', 'files/1/Items/Watches.png'),
(14, 'Kitchen & Dining', 'kitchen-dining', 'Kitchen & Dining', NULL, 'files/1/Items/Blender.png', NULL, 14, 'other', NULL, NULL, NULL, NULL, 1, '2026-10-14 06:10:21', '2026-10-14 06:10:21', 'files/1/Items/Blender.png'),
(15, 'Pet Supplies', 'pet-supplies', 'Pet Supplies', NULL, 'files/1/pet/Magic-CoCo-Coconut-Cat.png', NULL, 15, 'other', NULL, NULL, NULL, NULL, 1, '2026-10-14 06:10:21', '2026-10-14 06:10:21', 'files/1/pet/Magic-CoCo-Coconut-Cat.png'),
(16, 'Bags & Luggage', 'bags-luggage', 'Bags & Luggage', NULL, 'files/1/Items/Bags.png', NULL, 16, 'other', NULL, NULL, NULL, NULL, 1, '2026-10-14 06:10:21', '2026-10-14 06:10:21', 'files/1/Items/Bags.png');

-- --------------------------------------------------------

--
-- Table structure for table `category_subcategories`
--

CREATE TABLE `category_subcategories` (
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `sub_category_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `category_subcategories`
--

INSERT INTO `category_subcategories` (`category_id`, `sub_category_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(2, 16),
(2, 17),
(2, 18),
(2, 19),
(2, 20),
(2, 21),
(2, 22),
(2, 23),
(2, 24),
(2, 25),
(2, 26),
(2, 27),
(2, 28),
(2, 29),
(2, 30),
(3, 31),
(3, 32),
(3, 33),
(3, 34),
(3, 35),
(3, 36),
(3, 37),
(3, 38),
(3, 39),
(3, 40),
(3, 41),
(3, 42),
(3, 43),
(3, 44),
(3, 45),
(4, 46),
(4, 47),
(4, 48),
(4, 49),
(4, 50),
(4, 51),
(4, 52),
(4, 53),
(4, 54),
(4, 55),
(4, 56),
(4, 57),
(4, 58),
(4, 59),
(4, 60),
(5, 61),
(5, 62),
(5, 63),
(5, 64),
(5, 65),
(5, 66),
(5, 67),
(5, 68),
(5, 69),
(5, 70),
(5, 71),
(5, 72),
(5, 73),
(5, 74),
(5, 75),
(6, 76),
(6, 77),
(6, 78),
(6, 79),
(6, 80),
(6, 81),
(6, 82),
(6, 83),
(6, 84),
(6, 85),
(6, 86),
(6, 87),
(6, 88),
(6, 89),
(6, 90),
(7, 91),
(7, 92),
(7, 93),
(7, 94),
(7, 95),
(7, 96),
(7, 97),
(7, 98),
(7, 99),
(7, 100),
(7, 101),
(7, 102),
(7, 103),
(7, 104),
(7, 105),
(8, 106),
(8, 107),
(8, 108),
(8, 109),
(8, 110),
(8, 111),
(8, 112),
(8, 113),
(8, 114),
(8, 115),
(8, 116),
(8, 117),
(8, 118),
(8, 119),
(8, 120),
(9, 121),
(9, 122),
(9, 123),
(9, 124),
(9, 125),
(9, 126),
(9, 127),
(9, 128),
(9, 129),
(9, 130),
(9, 131),
(9, 132),
(9, 133),
(9, 134),
(9, 135),
(10, 136),
(10, 137),
(10, 138),
(10, 139),
(10, 140),
(10, 141),
(10, 142),
(10, 143),
(10, 144),
(10, 145),
(10, 146),
(10, 147),
(10, 148),
(10, 149),
(10, 150),
(11, 151),
(11, 152),
(11, 153),
(11, 154),
(11, 155),
(11, 29),
(11, 156),
(11, 157),
(11, 158),
(11, 159),
(11, 160),
(11, 161),
(11, 162),
(11, 163),
(11, 164);

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `color_code` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `colors`
--

INSERT INTO `colors` (`id`, `name`, `name_ar`, `shop_id`, `color_code`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Red', NULL, 1, '#ff0000', 1, NULL, NULL),
(2, 'Green', NULL, 1, '#00ff00', 1, NULL, NULL),
(3, 'Blue', NULL, 1, '#0000ff', 1, NULL, NULL),
(4, 'Yellow', NULL, 1, '#ffff00', 1, NULL, NULL),
(5, 'Black', NULL, 1, '#000000', 1, NULL, NULL),
(6, 'White', NULL, 1, '#ffffff', 1, NULL, NULL),
(7, 'Orange', NULL, 1, '#ffa500', 1, NULL, NULL),
(8, 'Multicolour', NULL, 1, '#ffffff', 1, NULL, NULL),
(9, 'Grey', NULL, 1, '#808080', 1, NULL, NULL),
(10, 'Pink', NULL, 1, '#ffc0cb', 1, NULL, NULL),
(11, 'Purple', NULL, 1, '#800080', 1, NULL, NULL),
(12, 'Brown', NULL, 1, '#a52a2a', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

CREATE TABLE `contact_us` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(255) DEFAULT NULL,
  `messenger` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `contact_us`
--

INSERT INTO `contact_us` (`id`, `phone`, `email`, `whatsapp`, `messenger`, `address`, `created_at`, `updated_at`) VALUES
(1, '+8801700000000', 'suport@shopora.com', '+8801700000000', 'https://m.me/readyecommerce', 'Dhaka, Bangladesh', '2026-10-13 10:34:59', '2026-10-14 05:44:07');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `numeric_code` varchar(5) DEFAULT NULL,
  `phone_code` varchar(10) DEFAULT NULL,
  `capital` varchar(255) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `currency_name` varchar(255) DEFAULT NULL,
  `currency_symbol` varchar(255) DEFAULT NULL,
  `native` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `latitude` varchar(30) DEFAULT NULL,
  `longitude` varchar(30) DEFAULT NULL,
  `emoji` varchar(20) DEFAULT NULL,
  `emojiU` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `name`, `numeric_code`, `phone_code`, `capital`, `currency`, `currency_name`, `currency_symbol`, `native`, `region`, `latitude`, `longitude`, `emoji`, `emojiU`, `is_active`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Afghanistan', '004', '93', 'Kabul', 'AFN', 'Afghan afghani', '؋', 'افغانستان', 'Asia', '-74.65000000', '4.48000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(2, 'Antigua and Barbuda', '028', '1', 'St. John\'s', 'XCD', 'Eastern Caribbean dollar', '$', 'Antigua and Barbuda', 'Americas', '17.05000000', '-61.80000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(3, 'Argentina', '032', '54', 'Buenos Aires', 'ARS', 'Argentine peso', '$', 'Argentina', 'Americas', '-34.00000000', '-64.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(4, 'Armenia', '051', '374', 'Yerevan', 'AMD', 'Armenian dram', '֏', 'Հայաստան', 'Asia', '40.00000000', '45.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(5, 'Aruba', '533', '297', 'Oranjestad', 'AWG', 'Aruban florin', 'ƒ', 'Aruba', 'Americas', '12.50000000', '-69.96666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(6, 'Australia', '036', '61', 'Canberra', 'AUD', 'Australian dollar', '$', 'Australia', 'Oceania', '-27.00000000', '133.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(7, 'Austria', '040', '43', 'Vienna', 'EUR', 'Euro', '€', 'Österreich', 'Europe', '47.33333333', '13.33333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(8, 'Azerbaijan', '031', '994', 'Baku', 'AZN', 'Azerbaijani manat', 'm', 'Azərbaycan', 'Asia', '40.50000000', '47.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(9, 'Bahrain', '048', '973', 'Manama', 'BHD', 'Bahraini dinar', '.د.ب', '‏البحرين', 'Asia', '26.00000000', '50.55000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(10, 'Bangladesh', '050', '880', 'Dhaka', 'BDT', 'Bangladeshi taka', '৳', 'Bangladesh', 'Asia', '24.00000000', '90.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(11, 'Barbados', '052', '1', 'Bridgetown', 'BBD', 'Barbadian dollar', 'Bds$', 'Barbados', 'Americas', '13.16666666', '-59.53333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(12, 'Belarus', '112', '375', 'Minsk', 'BYN', 'Belarusian ruble', 'Br', 'Белару́сь', 'Europe', '53.00000000', '28.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(13, 'Belgium', '056', '32', 'Brussels', 'EUR', 'Euro', '€', 'België', 'Europe', '50.83333333', '4.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(14, 'Belize', '084', '501', 'Belmopan', 'BZD', 'Belize dollar', '$', 'Belize', 'Americas', '17.25000000', '-88.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(15, 'Benin', '204', '229', 'Porto-Novo', 'XOF', 'West African CFA franc', 'CFA', 'Bénin', 'Africa', '9.50000000', '2.25000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(16, 'Bermuda', '060', '1', 'Hamilton', 'BMD', 'Bermudian dollar', '$', 'Bermuda', 'Americas', '32.33333333', '-64.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(17, 'Bhutan', '064', '975', 'Thimphu', 'BTN', 'Bhutanese ngultrum', 'Nu.', 'ʼbrug-yul', 'Asia', '27.50000000', '90.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(18, 'Bolivia', '068', '591', 'Sucre', 'BOB', 'Bolivian boliviano', 'Bs.', 'Bolivia', 'Americas', '-10.00000000', '-55.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(19, 'British Indian Ocean Territory', '086', '246', 'Diego Garcia', 'USD', 'United States dollar', '$', 'British Indian Ocean Territory', 'Africa', '60.00000000', '-95.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(20, 'Cape Verde', '132', '238', 'Praia', 'CVE', 'Cape Verdean escudo', '$', 'Cabo Verde', 'Africa', '-30.00000000', '-71.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(21, 'China', '156', '86', 'Beijing', 'CNY', 'Chinese yuan', '¥', '中国', 'Asia', '35.00000000', '105.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(22, 'Christmas Island', '162', '61', 'Flying Fish Cove', 'AUD', 'Australian dollar', '$', 'Christmas Island', 'Oceania', '-10.50000000', '105.66666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(23, 'Cocos (Keeling) Islands', '166', '61', 'West Island', 'AUD', 'Australian dollar', '$', 'Cocos (Keeling) Islands', 'Oceania', '-12.50000000', '96.83333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(24, 'Colombia', '170', '57', 'Bogotá', 'COP', 'Colombian peso', '$', 'Colombia', 'Americas', '4.00000000', '-72.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(25, 'Comoros', '174', '269', 'Moroni', 'KMF', 'Comorian franc', 'CF', 'Komori', 'Africa', '-12.16666666', '44.25000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(26, 'Congo', '178', '242', 'Brazzaville', 'XAF', 'Central African CFA franc', 'FC', 'République du Congo', 'Africa', '-1.00000000', '15.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(27, 'Cook Islands', '184', '682', 'Avarua', 'NZD', 'Cook Islands dollar', '$', 'Cook Islands', 'Oceania', '-21.23333333', '-159.76666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(28, 'Costa Rica', '188', '506', 'San Jose', 'CRC', 'Costa Rican colón', '₡', 'Costa Rica', 'Americas', '10.00000000', '-84.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(29, 'Cote D\'Ivoire (Ivory Coast)', '384', '225', 'Yamoussoukro', 'XOF', 'West African CFA franc', 'CFA', NULL, 'Africa', '8.00000000', '-5.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(30, 'Croatia', '191', '385', 'Zagreb', 'HRK', 'Croatian kuna', 'kn', 'Hrvatska', 'Europe', '45.16666666', '15.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(31, 'Cuba', '192', '53', 'Havana', 'CUP', 'Cuban peso', '$', 'Cuba', 'Americas', '21.50000000', '-80.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(32, 'Curaçao', '531', '599', 'Willemstad', 'ANG', 'Netherlands Antillean guilder', 'ƒ', 'Curaçao', 'Americas', '12.11666700', '-68.93333300', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(33, 'Cyprus', '196', '357', 'Nicosia', 'EUR', 'Euro', '€', 'Κύπρος', 'Europe', '35.00000000', '33.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(34, 'Czech Republic', '203', '420', 'Prague', 'CZK', 'Czech koruna', 'Kč', 'Česká republika', 'Europe', '49.75000000', '15.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(35, 'Democratic Republic of the Congo', '180', '243', 'Kinshasa', 'CDF', 'Congolese Franc', 'FC', 'République démocratique du Congo', 'Africa', '0.00000000', '25.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(36, 'Denmark', '208', '45', 'Copenhagen', 'DKK', 'Danish krone', 'Kr.', 'Danmark', 'Europe', '56.00000000', '10.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(37, 'Djibouti', '262', '253', 'Djibouti', 'DJF', 'Djiboutian franc', 'Fdj', 'Djibouti', 'Africa', '11.50000000', '43.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(38, 'Dominica', '212', '1', 'Roseau', 'XCD', 'Eastern Caribbean dollar', '$', 'Dominica', 'Americas', '15.41666666', '-61.33333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(39, 'Dominican Republic', '214', '1', 'Santo Domingo', 'DOP', 'Dominican peso', '$', 'República Dominicana', 'Americas', '19.00000000', '-70.66666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(40, 'Ecuador', '218', '593', 'Quito', 'USD', 'United States dollar', '$', 'Ecuador', 'Americas', '-2.00000000', '-77.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(41, 'Egypt', '818', '20', 'Cairo', 'EGP', 'Egyptian pound', 'ج.م', 'مصر‎', 'Africa', '27.00000000', '30.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(42, 'El Salvador', '222', '503', 'San Salvador', 'USD', 'United States dollar', '$', 'El Salvador', 'Americas', '13.83333333', '-88.91666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(43, 'Equatorial Guinea', '226', '240', 'Malabo', 'XAF', 'Central African CFA franc', 'FCFA', 'Guinea Ecuatorial', 'Africa', '2.00000000', '10.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(44, 'Eritrea', '232', '291', 'Asmara', 'ERN', 'Eritrean nakfa', 'Nfk', 'ኤርትራ', 'Africa', '15.00000000', '39.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(45, 'Estonia', '233', '372', 'Tallinn', 'EUR', 'Euro', '€', 'Eesti', 'Europe', '59.00000000', '26.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(46, 'Eswatini', '748', '268', 'Mbabane', 'SZL', 'Lilangeni', 'E', 'Swaziland', 'Africa', '-26.50000000', '31.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(47, 'Ethiopia', '231', '251', 'Addis Ababa', 'ETB', 'Ethiopian birr', 'Nkf', 'ኢትዮጵያ', 'Africa', '8.00000000', '38.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(48, 'Falkland Islands', '238', '500', 'Stanley', 'FKP', 'Falkland Islands pound', '£', 'Falkland Islands', 'Americas', '-51.75000000', '-59.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(49, 'Faroe Islands', '234', '298', 'Torshavn', 'DKK', 'Danish krone', 'Kr.', 'Føroyar', 'Europe', '62.00000000', '-7.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(50, 'Fiji Islands', '242', '679', 'Suva', 'FJD', 'Fijian dollar', 'FJ$', 'Fiji', 'Oceania', '-18.00000000', '175.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(51, 'Finland', '246', '358', 'Helsinki', 'EUR', 'Euro', '€', 'Suomi', 'Europe', '64.00000000', '26.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(52, 'France', '250', '33', 'Paris', 'EUR', 'Euro', '€', 'France', 'Europe', '46.00000000', '2.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(53, 'French Guiana', '254', '594', 'Cayenne', 'EUR', 'Euro', '€', 'Guyane française', 'Americas', '4.00000000', '-53.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(54, 'French Polynesia', '258', '689', 'Papeete', 'XPF', 'CFP franc', '₣', 'Polynésie française', 'Oceania', '-15.00000000', '-140.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(55, 'French Southern Territories', '260', '262', 'Port-aux-Francais', 'EUR', 'Euro', '€', 'Territoire des Terres australes et antarctiques fr', 'Africa', '-49.25000000', '69.16700000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(56, 'Gabon', '266', '241', 'Libreville', 'XAF', 'Central African CFA franc', 'FCFA', 'Gabon', 'Africa', '-1.00000000', '11.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(57, 'Georgia', '268', '995', 'Tbilisi', 'GEL', 'Georgian lari', 'ლ', 'საქართველო', 'Asia', '42.00000000', '43.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(58, 'Germany', '276', '49', 'Berlin', 'EUR', 'Euro', '€', 'Deutschland', 'Europe', '51.00000000', '9.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(59, 'Ghana', '288', '233', 'Accra', 'GHS', 'Ghanaian cedi', 'GH₵', 'Ghana', 'Africa', '8.00000000', '-2.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(60, 'Gibraltar', '292', '350', 'Gibraltar', 'GIP', 'Gibraltar pound', '£', 'Gibraltar', 'Europe', '36.13333333', '-5.35000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(61, 'Greece', '300', '30', 'Athens', 'EUR', 'Euro', '€', 'Ελλάδα', 'Europe', '39.00000000', '22.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(62, 'Greenland', '304', '299', 'Nuuk', 'DKK', 'Danish krone', 'Kr.', 'Kalaallit Nunaat', 'Americas', '72.00000000', '-40.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(63, 'Grenada', '308', '1', 'St. George\'s', 'XCD', 'Eastern Caribbean dollar', '$', 'Grenada', 'Americas', '12.11666666', '-61.66666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(64, 'Guadeloupe', '312', '590', 'Basse-Terre', 'EUR', 'Euro', '€', 'Guadeloupe', 'Americas', '16.25000000', '-61.58333300', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(65, 'Guam', '316', '1', 'Hagatna', 'USD', 'US Dollar', '$', 'Guam', 'Oceania', '13.46666666', '144.78333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(66, 'Guatemala', '320', '502', 'Guatemala City', 'GTQ', 'Guatemalan quetzal', 'Q', 'Guatemala', 'Americas', '15.50000000', '-90.25000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(67, 'Guernsey and Alderney', '831', '44', 'St Peter Port', 'GBP', 'British pound', '£', 'Guernsey', 'Europe', '49.46666666', '-2.58333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(68, 'Guinea', '324', '224', 'Conakry', 'GNF', 'Guinean franc', 'FG', 'Guinée', 'Africa', '11.00000000', '-10.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(69, 'Guinea-Bissau', '624', '245', 'Bissau', 'XOF', 'West African CFA franc', 'CFA', 'Guiné-Bissau', 'Africa', '12.00000000', '-15.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(70, 'Guyana', '328', '592', 'Georgetown', 'GYD', 'Guyanese dollar', '$', 'Guyana', 'Americas', '5.00000000', '-59.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(71, 'Haiti', '332', '509', 'Port-au-Prince', 'HTG', 'Haitian gourde', 'G', 'Haïti', 'Americas', '19.00000000', '-72.41666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(72, 'Heard Island and McDonald Islands', '334', '672', '', 'AUD', 'Australian dollar', '$', 'Heard Island and McDonald Islands', '', '-53.10000000', '72.51666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(73, 'Honduras', '340', '504', 'Tegucigalpa', 'HNL', 'Honduran lempira', 'L', 'Honduras', 'Americas', '15.00000000', '-86.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(74, 'Hong Kong S.A.R.', '344', '852', 'Hong Kong', 'HKD', 'Hong Kong dollar', '$', '香港', 'Asia', '22.25000000', '114.16666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(75, 'Hungary', '348', '36', 'Budapest', 'HUF', 'Hungarian forint', 'Ft', 'Magyarország', 'Europe', '47.00000000', '20.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(76, 'Iceland', '352', '354', 'Reykjavik', 'ISK', 'Icelandic króna', 'kr', 'Ísland', 'Europe', '65.00000000', '-18.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(77, 'India', '356', '91', 'New Delhi', 'INR', 'Indian rupee', '₹', 'भारत', 'Asia', '20.00000000', '77.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(78, 'Indonesia', '360', '62', 'Jakarta', 'IDR', 'Indonesian rupiah', 'Rp', 'Indonesia', 'Asia', '-5.00000000', '120.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(79, 'Iran', '364', '98', 'Tehran', 'IRR', 'Iranian rial', '﷼', 'ایران', 'Asia', '32.00000000', '53.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(80, 'Iraq', '368', '964', 'Baghdad', 'IQD', 'Iraqi dinar', 'د.ع', 'العراق', 'Asia', '33.00000000', '44.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(81, 'Ireland', '372', '353', 'Dublin', 'EUR', 'Euro', '€', 'Éire', 'Europe', '53.00000000', '-8.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(82, 'Israel', '376', '972', 'Jerusalem', 'ILS', 'Israeli new shekel', '₪', 'יִשְׂרָאֵל', 'Asia', '31.50000000', '34.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(83, 'Italy', '380', '39', 'Rome', 'EUR', 'Euro', '€', 'Italia', 'Europe', '42.83333333', '12.83333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(84, 'Jamaica', '388', '1', 'Kingston', 'JMD', 'Jamaican dollar', 'J$', 'Jamaica', 'Americas', '18.25000000', '-77.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(85, 'Japan', '392', '81', 'Tokyo', 'JPY', 'Japanese yen', '¥', '日本', 'Asia', '36.00000000', '138.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(86, 'Jersey', '832', '44', 'Saint Helier', 'GBP', 'British pound', '£', 'Jersey', 'Europe', '49.25000000', '-2.16666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(87, 'Jordan', '400', '962', 'Amman', 'JOD', 'Jordanian dinar', 'ا.د', 'الأردن', 'Asia', '31.00000000', '36.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(88, 'Kazakhstan', '398', '7', 'Astana', 'KZT', 'Kazakhstani tenge', 'лв', 'Қазақстан', 'Asia', '48.00000000', '68.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(89, 'Kenya', '404', '254', 'Nairobi', 'KES', 'Kenyan shilling', 'KSh', 'Kenya', 'Africa', '1.00000000', '38.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(90, 'Kiribati', '296', '686', 'Tarawa', 'AUD', 'Australian dollar', '$', 'Kiribati', 'Oceania', '1.41666666', '173.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(91, 'Kosovo', '926', '383', 'Pristina', 'EUR', 'Euro', '€', 'Republika e Kosovës', 'Europe', '29.50000000', '45.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(92, 'Kyrgyzstan', '417', '996', 'Bishkek', 'KGS', 'Kyrgyzstani som', 'лв', 'Кыргызстан', 'Asia', '41.00000000', '75.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(93, 'Laos', '418', '856', 'Vientiane', 'LAK', 'Lao kip', '₭', 'ສປປລາວ', 'Asia', '18.00000000', '105.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(94, 'Latvia', '428', '371', 'Riga', 'EUR', 'Euro', '€', 'Latvija', 'Europe', '57.00000000', '25.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(95, 'Lebanon', '422', '961', 'Beirut', 'LBP', 'Lebanese pound', '£', 'لبنان', 'Asia', '33.83333333', '35.83333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(96, 'Lesotho', '426', '266', 'Maseru', 'LSL', 'Lesotho loti', 'L', 'Lesotho', 'Africa', '-29.50000000', '28.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(97, 'Liberia', '430', '231', 'Monrovia', 'LRD', 'Liberian dollar', '$', 'Liberia', 'Africa', '6.50000000', '-9.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(98, 'Libya', '434', '218', 'Tripolis', 'LYD', 'Libyan dinar', 'د.ل', '‏ليبيا', 'Africa', '25.00000000', '17.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(99, 'Liechtenstein', '438', '423', 'Vaduz', 'CHF', 'Swiss franc', 'CHf', 'Liechtenstein', 'Europe', '47.26666666', '9.53333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(100, 'Lithuania', '440', '370', 'Vilnius', 'EUR', 'Euro', '€', 'Lietuva', 'Europe', '56.00000000', '24.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(101, 'Luxembourg', '442', '352', 'Luxembourg', 'EUR', 'Euro', '€', 'Luxembourg', 'Europe', '49.75000000', '6.16666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(102, 'Macau S.A.R.', '446', '853', 'Macao', 'MOP', 'Macanese pataca', '$', '澳門', 'Asia', '22.16666666', '113.55000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(103, 'Madagascar', '450', '261', 'Antananarivo', 'MGA', 'Malagasy ariary', 'Ar', 'Madagasikara', 'Africa', '-20.00000000', '47.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(104, 'Malawi', '454', '265', 'Lilongwe', 'MWK', 'Malawian kwacha', 'MK', 'Malawi', 'Africa', '-13.50000000', '34.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(105, 'Malaysia', '458', '60', 'Kuala Lumpur', 'MYR', 'Malaysian ringgit', 'RM', 'Malaysia', 'Asia', '2.50000000', '112.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(106, 'Maldives', '462', '960', 'Male', 'MVR', 'Maldivian rufiyaa', 'Rf', 'Maldives', 'Asia', '3.25000000', '73.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(107, 'Mali', '466', '223', 'Bamako', 'XOF', 'West African CFA franc', 'CFA', 'Mali', 'Africa', '17.00000000', '-4.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(108, 'Malta', '470', '356', 'Valletta', 'EUR', 'Euro', '€', 'Malta', 'Europe', '35.83333333', '14.58333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(109, 'Man (Isle of)', '833', '44', 'Douglas, Isle of Man', 'GBP', 'British pound', '£', 'Isle of Man', 'Europe', '54.25000000', '-4.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(110, 'Marshall Islands', '584', '692', 'Majuro', 'USD', 'United States dollar', '$', 'M̧ajeļ', 'Oceania', '9.00000000', '168.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(111, 'Martinique', '474', '596', 'Fort-de-France', 'EUR', 'Euro', '€', 'Martinique', 'Americas', '14.66666700', '-61.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(112, 'Mauritania', '478', '222', 'Nouakchott', 'MRO', 'Mauritanian ouguiya', 'MRU', 'موريتانيا', 'Africa', '20.00000000', '-12.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(113, 'Mauritius', '480', '230', 'Port Louis', 'MUR', 'Mauritian rupee', '₨', 'Maurice', 'Africa', '-20.28333333', '57.55000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(114, 'Mayotte', '175', '262', 'Mamoudzou', 'EUR', 'Euro', '€', 'Mayotte', 'Africa', '-12.83333333', '45.16666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(115, 'Mexico', '484', '52', 'Ciudad de México', 'MXN', 'Mexican peso', '$', 'México', 'Americas', '23.00000000', '-102.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(116, 'Micronesia', '583', '691', 'Palikir', 'USD', 'United States dollar', '$', 'Micronesia', 'Oceania', '6.91666666', '158.25000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(117, 'Moldova', '498', '373', 'Chisinau', 'MDL', 'Moldovan leu', 'L', 'Moldova', 'Europe', '47.00000000', '29.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(118, 'Monaco', '492', '377', 'Monaco', 'EUR', 'Euro', '€', 'Monaco', 'Europe', '43.73333333', '7.40000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(119, 'Mongolia', '496', '976', 'Ulan Bator', 'MNT', 'Mongolian tögrög', '₮', 'Монгол улс', 'Asia', '46.00000000', '105.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(120, 'Montenegro', '499', '382', 'Podgorica', 'EUR', 'Euro', '€', 'Црна Гора', 'Europe', '42.50000000', '19.30000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(121, 'Montserrat', '500', '1', 'Plymouth', 'XCD', 'Eastern Caribbean dollar', '$', 'Montserrat', 'Americas', '16.75000000', '-62.20000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(122, 'Morocco', '504', '212', 'Rabat', 'MAD', 'Moroccan dirham', 'DH', 'المغرب', 'Africa', '32.00000000', '-5.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(123, 'Mozambique', '508', '258', 'Maputo', 'MZN', 'Mozambican metical', 'MT', 'Moçambique', 'Africa', '-18.25000000', '35.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(124, 'Myanmar', '104', '95', 'Nay Pyi Taw', 'MMK', 'Burmese kyat', 'K', 'မြန်မာ', 'Asia', '22.00000000', '98.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(125, 'Namibia', '516', '264', 'Windhoek', 'NAD', 'Namibian dollar', '$', 'Namibia', 'Africa', '-22.00000000', '17.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(126, 'Nauru', '520', '674', 'Yaren', 'AUD', 'Australian dollar', '$', 'Nauru', 'Oceania', '-0.53333333', '166.91666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(127, 'Nepal', '524', '977', 'Kathmandu', 'NPR', 'Nepalese rupee', '₨', 'नपल', 'Asia', '28.00000000', '84.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(128, 'Netherlands', '528', '31', 'Amsterdam', 'EUR', 'Euro', '€', 'Nederland', 'Europe', '52.50000000', '5.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(129, 'New Caledonia', '540', '687', 'Noumea', 'XPF', 'CFP franc', '₣', 'Nouvelle-Calédonie', 'Oceania', '-21.50000000', '165.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(130, 'New Zealand', '554', '64', 'Wellington', 'NZD', 'New Zealand dollar', '$', 'New Zealand', 'Oceania', '-41.00000000', '174.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(131, 'Nicaragua', '558', '505', 'Managua', 'NIO', 'Nicaraguan córdoba', 'C$', 'Nicaragua', 'Americas', '13.00000000', '-85.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(132, 'Niger', '562', '227', 'Niamey', 'XOF', 'West African CFA franc', 'CFA', 'Niger', 'Africa', '16.00000000', '8.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(133, 'Nigeria', '566', '234', 'Abuja', 'NGN', 'Nigerian naira', '₦', 'Nigeria', 'Africa', '10.00000000', '8.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(134, 'Niue', '570', '683', 'Alofi', 'NZD', 'New Zealand dollar', '$', 'Niuē', 'Oceania', '-19.03333333', '-169.86666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(135, 'Norfolk Island', '574', '672', 'Kingston', 'AUD', 'Australian dollar', '$', 'Norfolk Island', 'Oceania', '-29.03333333', '167.95000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(136, 'North Korea', '408', '850', 'Pyongyang', 'KPW', 'North Korean Won', '₩', '북한', 'Asia', '40.00000000', '127.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(137, 'North Macedonia', '807', '389', 'Skopje', 'MKD', 'Denar', 'ден', 'Северна Македонија', 'Europe', '41.83333333', '22.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(138, 'Northern Mariana Islands', '580', '1', 'Saipan', 'USD', 'United States dollar', '$', 'Northern Mariana Islands', 'Oceania', '15.20000000', '145.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(139, 'Norway', '578', '47', 'Oslo', 'NOK', 'Norwegian krone', 'kr', 'Norge', 'Europe', '62.00000000', '10.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(140, 'Oman', '512', '968', 'Muscat', 'OMR', 'Omani rial', '.ع.ر', 'عمان', 'Asia', '21.00000000', '57.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(141, 'Pakistan', '586', '92', 'Islamabad', 'PKR', 'Pakistani rupee', '₨', 'Pakistan', 'Asia', '30.00000000', '70.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(142, 'Palau', '585', '680', 'Melekeok', 'USD', 'United States dollar', '$', 'Palau', 'Oceania', '7.50000000', '134.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(143, 'Palestinian Territory Occupied', '275', '970', 'East Jerusalem', 'ILS', 'Israeli new shekel', '₪', 'فلسطين', 'Asia', '31.90000000', '35.20000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(144, 'Panama', '591', '507', 'Panama City', 'PAB', 'Panamanian balboa', 'B/.', 'Panamá', 'Americas', '9.00000000', '-80.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(145, 'Papua New Guinea', '598', '675', 'Port Moresby', 'PGK', 'Papua New Guinean kina', 'K', 'Papua Niugini', 'Oceania', '-6.00000000', '147.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(146, 'Paraguay', '600', '595', 'Asuncion', 'PYG', 'Paraguayan guarani', '₲', 'Paraguay', 'Americas', '-23.00000000', '-58.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(147, 'Peru', '604', '51', 'Lima', 'PEN', 'Peruvian sol', 'S/.', 'Perú', 'Americas', '-10.00000000', '-76.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(148, 'Philippines', '608', '63', 'Manila', 'PHP', 'Philippine peso', '₱', 'Pilipinas', 'Asia', '13.00000000', '122.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(149, 'Pitcairn Island', '612', '870', 'Adamstown', 'NZD', 'New Zealand dollar', '$', 'Pitcairn Islands', 'Oceania', '-25.06666666', '-130.10000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(150, 'Poland', '616', '48', 'Warsaw', 'PLN', 'Polish złoty', 'zł', 'Polska', 'Europe', '52.00000000', '20.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(151, 'Portugal', '620', '351', 'Lisbon', 'EUR', 'Euro', '€', 'Portugal', 'Europe', '39.50000000', '-8.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(152, 'Puerto Rico', '630', '1', 'San Juan', 'USD', 'United States dollar', '$', 'Puerto Rico', 'Americas', '18.25000000', '-66.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(153, 'Qatar', '634', '974', 'Doha', 'QAR', 'Qatari riyal', 'ق.ر', 'قطر', 'Asia', '25.50000000', '51.25000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(154, 'Reunion', '638', '262', 'Saint-Denis', 'EUR', 'Euro', '€', 'La Réunion', 'Africa', '-21.15000000', '55.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(155, 'Romania', '642', '40', 'Bucharest', 'RON', 'Romanian leu', 'lei', 'România', 'Europe', '46.00000000', '25.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(156, 'Russia', '643', '7', 'Moscow', 'RUB', 'Russian ruble', '₽', 'Россия', 'Europe', '60.00000000', '100.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(157, 'Rwanda', '646', '250', 'Kigali', 'RWF', 'Rwandan franc', 'FRw', 'Rwanda', 'Africa', '-2.00000000', '30.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(158, 'Saint Helena', '654', '290', 'Jamestown', 'SHP', 'Saint Helena pound', '£', 'Saint Helena', 'Africa', '-15.95000000', '-5.70000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(159, 'Saint Kitts and Nevis', '659', '1', 'Basseterre', 'XCD', 'Eastern Caribbean dollar', '$', 'Saint Kitts and Nevis', 'Americas', '17.33333333', '-62.75000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(160, 'Saint Lucia', '662', '1', 'Castries', 'XCD', 'Eastern Caribbean dollar', '$', 'Saint Lucia', 'Americas', '13.88333333', '-60.96666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(161, 'Saint Pierre and Miquelon', '666', '508', 'Saint-Pierre', 'EUR', 'Euro', '€', 'Saint-Pierre-et-Miquelon', 'Americas', '46.83333333', '-56.33333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(162, 'Saint Vincent and the Grenadines', '670', '1', 'Kingstown', 'XCD', 'Eastern Caribbean dollar', '$', 'Saint Vincent and the Grenadines', 'Americas', '13.25000000', '-61.20000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(163, 'Saint-Barthelemy', '652', '590', 'Gustavia', 'EUR', 'Euro', '€', 'Saint-Barthélemy', 'Americas', '18.50000000', '-63.41666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(164, 'Saint-Martin (French part)', '663', '590', 'Marigot', 'EUR', 'Euro', '€', 'Saint-Martin', 'Americas', '18.08333333', '-63.95000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(165, 'Samoa', '882', '685', 'Apia', 'WST', 'Samoan tālā', 'SAT', 'Samoa', 'Oceania', '-13.58333333', '-172.33333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(166, 'San Marino', '674', '378', 'San Marino', 'EUR', 'Euro', '€', 'San Marino', 'Europe', '43.76666666', '12.41666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(167, 'Sao Tome and Principe', '678', '239', 'Sao Tome', 'STD', 'Dobra', 'Db', 'São Tomé e Príncipe', 'Africa', '1.00000000', '7.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(168, 'Saudi Arabia', '682', '966', 'Riyadh', 'SAR', 'Saudi riyal', '﷼', 'المملكة العربية السعودية', 'Asia', '25.00000000', '45.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(169, 'Senegal', '686', '221', 'Dakar', 'XOF', 'West African CFA franc', 'CFA', 'Sénégal', 'Africa', '14.00000000', '-14.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(170, 'Serbia', '688', '381', 'Belgrade', 'RSD', 'Serbian dinar', 'din', 'Србија', 'Europe', '44.00000000', '21.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(171, 'Seychelles', '690', '248', 'Victoria', 'SCR', 'Seychellois rupee', 'SRe', 'Seychelles', 'Africa', '-4.58333333', '55.66666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(172, 'Sierra Leone', '694', '232', 'Freetown', 'SLL', 'Sierra Leonean leone', 'Le', 'Sierra Leone', 'Africa', '8.50000000', '-11.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(173, 'Singapore', '702', '65', 'Singapur', 'SGD', 'Singapore dollar', '$', 'Singapore', 'Asia', '1.36666666', '103.80000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(174, 'Sint Maarten (Dutch part)', '534', '1721', 'Philipsburg', 'ANG', 'Netherlands Antillean guilder', 'ƒ', 'Sint Maarten', 'Americas', '18.03333300', '-63.05000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(175, 'Slovakia', '703', '421', 'Bratislava', 'EUR', 'Euro', '€', 'Slovensko', 'Europe', '48.66666666', '19.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(176, 'Slovenia', '705', '386', 'Ljubljana', 'EUR', 'Euro', '€', 'Slovenija', 'Europe', '46.11666666', '14.81666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(177, 'Solomon Islands', '090', '677', 'Honiara', 'SBD', 'Solomon Islands dollar', 'Si$', 'Solomon Islands', 'Oceania', '-8.00000000', '159.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(178, 'Somalia', '706', '252', 'Mogadishu', 'SOS', 'Somali shilling', 'Sh.so.', 'Soomaaliya', 'Africa', '10.00000000', '49.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(179, 'South Africa', '710', '27', 'Pretoria', 'ZAR', 'South African rand', 'R', 'South Africa', 'Africa', '-29.00000000', '24.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(180, 'South Georgia', '239', '500', 'Grytviken', 'GBP', 'British pound', '£', 'South Georgia', 'Americas', '-54.50000000', '-37.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(181, 'South Korea', '410', '82', 'Seoul', 'KRW', 'Won', '₩', '대한민국', 'Asia', '37.00000000', '127.50000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(182, 'South Sudan', '728', '211', 'Juba', 'SSP', 'South Sudanese pound', '£', 'South Sudan', 'Africa', '7.00000000', '30.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(183, 'Spain', '724', '34', 'Madrid', 'EUR', 'Euro', '€', 'España', 'Europe', '40.00000000', '-4.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(184, 'Sri Lanka', '144', '94', 'Colombo', 'LKR', 'Sri Lankan rupee', 'Rs', 'śrī laṃkāva', 'Asia', '7.00000000', '81.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(185, 'Sudan', '729', '249', 'Khartoum', 'SDG', 'Sudanese pound', '.س.ج', 'السودان', 'Africa', '15.00000000', '30.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(186, 'Suriname', '740', '597', 'Paramaribo', 'SRD', 'Surinamese dollar', '$', 'Suriname', 'Americas', '4.00000000', '-56.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(187, 'Svalbard and Jan Mayen Islands', '744', '47', 'Longyearbyen', 'NOK', 'Norwegian Krone', 'kr', 'Svalbard og Jan Mayen', 'Europe', '78.00000000', '20.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(188, 'Sweden', '752', '46', 'Stockholm', 'SEK', 'Swedish krona', 'kr', 'Sverige', 'Europe', '62.00000000', '15.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(189, 'Switzerland', '756', '41', 'Bern', 'CHF', 'Swiss franc', 'CHf', 'Schweiz', 'Europe', '47.00000000', '8.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(190, 'Syria', '760', '963', 'Damascus', 'SYP', 'Syrian pound', 'LS', 'سوريا', 'Asia', '35.00000000', '38.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(191, 'Taiwan', '158', '886', 'Taipei', 'TWD', 'New Taiwan dollar', '$', '臺灣', 'Asia', '23.50000000', '121.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(192, 'Tajikistan', '762', '992', 'Dushanbe', 'TJS', 'Tajikistani somoni', 'SM', 'Тоҷикистон', 'Asia', '39.00000000', '71.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(193, 'Tanzania', '834', '255', 'Dodoma', 'TZS', 'Tanzanian shilling', 'TSh', 'Tanzania', 'Africa', '-6.00000000', '35.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(194, 'Thailand', '764', '66', 'Bangkok', 'THB', 'Thai baht', '฿', 'ประเทศไทย', 'Asia', '15.00000000', '100.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(195, 'The Bahamas', '044', '1', 'Nassau', 'BSD', 'Bahamian dollar', 'B$', 'Bahamas', 'Americas', '24.25000000', '-76.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(196, 'The Gambia ', '270', '220', 'Banjul', 'GMD', 'Gambian dalasi', 'D', 'Gambia', 'Africa', '13.46666666', '-16.56666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(197, 'Timor-Leste', '626', '670', 'Dili', 'USD', 'United States dollar', '$', 'Timor-Leste', 'Asia', '-8.83333333', '125.91666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(198, 'Togo', '768', '228', 'Lome', 'XOF', 'West African CFA franc', 'CFA', 'Togo', 'Africa', '8.00000000', '1.16666666', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(199, 'Tokelau', '772', '690', '', 'NZD', 'New Zealand dollar', '$', 'Tokelau', 'Oceania', '-9.00000000', '-172.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(200, 'Tonga', '776', '676', 'Nuku\'alofa', 'TOP', 'Tongan paʻanga', '$', 'Tonga', 'Oceania', '-20.00000000', '-175.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(201, 'Trinidad and Tobago', '780', '1', 'Port of Spain', 'TTD', 'Trinidad and Tobago dollar', '$', 'Trinidad and Tobago', 'Americas', '11.00000000', '-61.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(202, 'Tunisia', '788', '216', 'Tunis', 'TND', 'Tunisian dinar', 'ت.د', 'تونس', 'Africa', '34.00000000', '9.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(203, 'Turkey', '792', '90', 'Ankara', 'TRY', 'Turkish lira', '₺', 'Türkiye', 'Asia', '39.00000000', '35.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(204, 'Turkmenistan', '795', '993', 'Ashgabat', 'TMT', 'Turkmenistan manat', 'T', 'Türkmenistan', 'Asia', '40.00000000', '60.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(205, 'Turks and Caicos Islands', '796', '1', 'Cockburn Town', 'USD', 'United States dollar', '$', 'Turks and Caicos Islands', 'Americas', '21.75000000', '-71.58333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(206, 'Tuvalu', '798', '688', 'Funafuti', 'AUD', 'Australian dollar', '$', 'Tuvalu', 'Oceania', '-8.00000000', '178.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(207, 'Uganda', '800', '256', 'Kampala', 'UGX', 'Ugandan shilling', 'USh', 'Uganda', 'Africa', '1.00000000', '32.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(208, 'Ukraine', '804', '380', 'Kyiv', 'UAH', 'Ukrainian hryvnia', '₴', 'Україна', 'Europe', '49.00000000', '32.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(209, 'United Arab Emirates', '784', '971', 'Abu Dhabi', 'AED', 'United Arab Emirates dirham', 'إ.د', 'دولة الإمارات العربية المتحدة', 'Asia', '24.00000000', '54.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(210, 'United Kingdom', '826', '44', 'London', 'GBP', 'British pound', '£', 'United Kingdom', 'Europe', '54.00000000', '-2.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(211, 'United States', '840', '1', 'Washington', 'USD', 'United States dollar', '$', 'United States', 'Americas', '38.00000000', '-97.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(212, 'United States Minor Outlying Islands', '581', '1', '', 'USD', 'United States dollar', '$', 'United States Minor Outlying Islands', 'Americas', '0.00000000', '0.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(213, 'Uruguay', '858', '598', 'Montevideo', 'UYU', 'Uruguayan peso', '$', 'Uruguay', 'Americas', '-33.00000000', '-56.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(214, 'Uzbekistan', '860', '998', 'Tashkent', 'UZS', 'Uzbekistani soʻm', 'лв', 'O‘zbekiston', 'Asia', '41.00000000', '64.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(215, 'Vanuatu', '548', '678', 'Port Vila', 'VUV', 'Vanuatu vatu', 'VT', 'Vanuatu', 'Oceania', '-16.00000000', '167.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(216, 'Vatican City State (Holy See)', '336', '379', 'Vatican City', 'EUR', 'Euro', '€', 'Vaticano', 'Europe', '41.90000000', '12.45000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(217, 'Venezuela', '862', '58', 'Caracas', 'VES', 'Bolívar', 'Bs', 'Venezuela', 'Americas', '8.00000000', '-66.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(218, 'Vietnam', '704', '84', 'Hanoi', 'VND', 'Vietnamese đồng', '₫', 'Việt Nam', 'Asia', '16.16666666', '107.83333333', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(219, 'Virgin Islands (British)', '092', '1', 'Road Town', 'USD', 'United States dollar', '$', 'British Virgin Islands', 'Americas', '18.43138300', '-64.62305000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(220, 'Virgin Islands (US)', '850', '1', 'Charlotte Amalie', 'USD', 'United States dollar', '$', 'United States Virgin Islands', 'Americas', '18.34000000', '-64.93000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(221, 'Wallis and Futuna Islands', '876', '681', 'Mata Utu', 'XPF', 'CFP franc', '₣', 'Wallis et Futuna', 'Oceania', '-13.30000000', '-176.20000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(222, 'Western Sahara', '732', '212', 'El-Aaiun', 'MAD', 'Moroccan Dirham', 'MAD', 'الصحراء الغربية', 'Africa', '24.50000000', '-13.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(223, 'Yemen', '887', '967', 'Sanaa', 'YER', 'Yemeni rial', '﷼', 'اليَمَن', 'Asia', '15.00000000', '48.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(224, 'Zambia', '894', '260', 'Lusaka', 'ZMW', 'Zambian kwacha', 'ZK', 'Zambia', 'Africa', '-15.00000000', '30.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(225, 'Zimbabwe', '716', '263', 'Harare', 'ZWL', 'Zimbabwe Dollar', '$', 'Zimbabwe', 'Africa', '-20.00000000', '30.00000000', NULL, NULL, 1, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `discount` double NOT NULL,
  `min_amount` double NOT NULL,
  `started_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `expired_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `limit_for_user` int(11) DEFAULT 10,
  `max_discount_amount` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `shop_id`, `type`, `discount`, `min_amount`, `started_at`, `expired_at`, `is_active`, `created_at`, `updated_at`, `deleted_at`, `limit_for_user`, `max_discount_amount`) VALUES
(1, '62627610', 7, 'Percentage', 11.54, 26.52, '1981-07-12 22:40:30', '1976-03-11 17:19:35', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(2, '49619502', 2, 'Amount', 12.78, 29.74, '2022-02-23 03:40:04', '1993-11-20 17:44:44', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(3, '82822006', 6, 'Amount', 7.82, 89.58, '1970-04-23 12:27:26', '2002-02-16 04:46:15', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(4, '57757594', 11, 'Amount', 10.67, 79.48, '1983-05-13 00:25:50', '1983-11-26 10:55:14', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(5, '88379956', 2, 'Amount', 8.28, 75.5, '1995-03-14 05:32:31', '1995-05-07 05:07:46', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(6, '60915140', 5, 'Amount', 15.57, 50.13, '2002-03-27 23:11:48', '1990-10-29 09:20:00', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(7, '51866502', 9, 'Amount', 15.44, 96.65, '2004-05-26 05:12:23', '1971-06-22 08:54:34', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(8, '88781031', 5, 'Amount', 19.67, 83.45, '1987-12-12 02:26:16', '2007-05-21 15:00:29', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(9, '86963670', 12, 'Amount', 9.48, 21.55, '1972-04-17 20:52:01', '1982-09-05 06:40:09', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(10, '76958953', 2, 'Percentage', 19.57, 87.61, '1981-07-16 20:38:03', '2012-01-16 16:46:03', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(11, '16419596', 6, 'Amount', 14.65, 86.87, '2020-12-30 16:28:10', '1998-05-31 09:31:35', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(12, '72734124', 6, 'Percentage', 16.84, 83.13, '2013-01-14 21:09:06', '1992-06-08 07:10:47', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(13, '52064393', 10, 'Amount', 11.84, 90.8, '2019-04-05 19:37:20', '2011-04-05 02:35:24', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(14, '61855419', 12, 'Amount', 19.9, 91.65, '2010-12-29 11:58:20', '2008-01-15 04:10:15', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(15, '28401895', 7, 'Amount', 14.07, 18, '2002-12-25 17:50:56', '1979-12-30 07:16:54', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(16, '57850695', 10, 'Amount', 16.32, 80.72, '2010-10-27 15:16:00', '1983-07-11 07:55:18', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(17, '63164253', 11, 'Percentage', 8.39, 58.21, '1979-09-29 17:46:34', '2000-10-31 16:32:31', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(18, '22027521', 7, 'Amount', 18.27, 40.52, '1982-12-20 09:56:57', '1970-11-09 22:59:07', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(19, '67857033', 8, 'Amount', 14.15, 41.09, '1980-05-02 08:20:41', '2010-10-28 12:25:48', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(20, '99237827', 4, 'Amount', 16.57, 66.5, '1973-10-25 04:04:11', '1991-08-12 00:32:16', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(21, '61699418', 8, 'Amount', 19.08, 75.87, '2026-05-30 12:47:05', '1983-07-19 17:19:24', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(22, '70217145', 8, 'Amount', 5.64, 77.91, '2009-11-13 15:03:09', '1988-08-23 10:14:37', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(23, '27665683', 11, 'Percentage', 16.08, 81.87, '2006-02-24 07:42:50', '2002-05-22 07:07:47', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(24, '75167289', 10, 'Percentage', 17.18, 83.09, '1970-01-28 05:19:58', '2001-02-19 19:26:48', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(25, '32414489', 12, 'Amount', 18.45, 17.46, '2022-01-01 11:20:45', '1983-12-15 07:40:24', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(26, '37609601', 1, 'Percentage', 8.6, 69.6, '2019-02-04 03:28:41', '2015-01-10 18:03:17', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(27, '68928993', 1, 'Amount', 5.3, 64.83, '1995-08-09 11:48:23', '2024-12-24 04:58:23', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(28, '37315333', 3, 'Percentage', 15.72, 68.19, '2000-06-07 23:06:39', '1987-12-25 08:08:11', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(29, '47580414', 5, 'Amount', 12.96, 41.18, '2013-05-19 05:08:15', '2020-05-28 15:32:37', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(30, '60368182', 4, 'Percentage', 11.46, 58.99, '2005-07-08 13:57:52', '2006-01-28 16:28:55', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(31, '90218979', 3, 'Percentage', 16.26, 86, '1985-11-02 17:45:56', '1975-02-11 13:51:36', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(32, '93025157', 2, 'Amount', 11.18, 50.33, '1981-04-12 16:15:52', '2008-01-27 20:23:00', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(33, '18151625', 5, 'Percentage', 10.28, 63.17, '2001-08-11 07:28:53', '1982-11-06 10:54:03', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(34, '10825365', 3, 'Amount', 10.12, 55.62, '2007-07-05 01:25:24', '2005-09-09 14:41:51', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(35, '41893509', 9, 'Amount', 15.67, 65.24, '2026-03-16 10:31:38', '1991-05-15 11:23:36', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(36, '13038004', 8, 'Amount', 8.84, 84.89, '1980-12-03 07:22:35', '2023-11-02 20:51:59', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(37, '44134987', 1, 'Amount', 6.24, 66.16, '1996-01-24 07:05:33', '1993-02-04 06:41:24', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(38, '84222885', 12, 'Amount', 12.2, 40.11, '1976-04-23 18:01:13', '2010-04-07 00:43:22', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(39, '86846264', 8, 'Percentage', 13.19, 57.72, '1979-02-28 01:49:03', '1988-04-19 17:01:20', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(40, '13471893', 1, 'Percentage', 13.64, 90.38, '1997-11-16 04:35:58', '1983-03-28 17:26:23', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(41, '84514166', 12, 'Amount', 16.84, 84.71, '1981-07-21 05:56:57', '1987-04-23 11:01:44', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(42, '84924155', 6, 'Amount', 7.59, 14.11, '2021-02-07 22:15:38', '2019-10-26 00:40:24', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(43, '96298204', 9, 'Percentage', 15.64, 20.36, '2001-02-11 04:11:38', '2020-01-28 06:58:56', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(44, '14212279', 11, 'Percentage', 10.56, 29.47, '1985-05-15 04:15:54', '2018-10-07 13:09:38', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(45, '36417208', 9, 'Amount', 14.95, 51.32, '1972-04-12 18:00:55', '1970-02-19 13:17:40', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(46, '28947225', 6, 'Amount', 10.84, 21.69, '2008-07-27 15:50:17', '2022-11-05 17:49:00', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(47, '81130122', 8, 'Percentage', 9.96, 25.88, '2025-12-16 17:26:25', '2011-03-31 19:18:13', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(48, '44121890', 8, 'Amount', 17.75, 58.16, '2021-12-12 00:36:18', '1996-03-27 15:37:53', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(49, '59527961', 4, 'Percentage', 12.03, 16.39, '1995-01-25 20:17:11', '1974-01-10 06:12:03', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(50, '35939421', 2, 'Percentage', 14.49, 63.72, '1996-11-25 22:34:57', '1996-01-08 16:13:16', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(51, '51413504', 9, 'Amount', 17.95, 53.85, '2017-06-14 23:20:23', '1999-01-06 23:09:17', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(52, '56101385', 10, 'Percentage', 6.55, 84.96, '1978-04-22 01:27:34', '1985-03-26 23:53:21', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(53, '47898248', 4, 'Percentage', 5.57, 89.29, '1982-12-15 14:31:34', '1988-01-31 00:55:05', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(54, '91458230', 2, 'Amount', 17.98, 97.15, '1995-11-18 06:58:15', '1992-03-11 11:25:52', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(55, '10724529', 10, 'Amount', 11.12, 18.94, '2001-01-03 07:17:02', '2007-05-15 04:55:27', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(56, '15982625', 5, 'Amount', 16.84, 63.55, '1982-11-15 03:55:09', '1978-10-16 08:45:11', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(57, '58245371', 3, 'Percentage', 12.29, 66.26, '1991-12-30 22:33:08', '2013-06-17 05:22:42', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(58, '80892564', 12, 'Amount', 15.72, 17.71, '1993-05-09 14:39:32', '2018-10-31 03:20:08', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(59, '93558521', 5, 'Percentage', 11.07, 94.71, '2003-06-29 22:25:17', '2000-04-09 21:12:32', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(60, '18768299', 7, 'Percentage', 10.97, 40.97, '2008-02-04 17:31:52', '1973-12-20 01:42:15', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(61, '63873154', 12, 'Amount', 10.13, 43.97, '2008-06-16 13:56:56', '1988-05-19 19:46:27', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(62, '83670384', 5, 'Percentage', 18.02, 11.71, '2025-11-02 14:36:25', '1985-07-29 21:18:52', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL),
(63, '33666509', 4, 'Percentage', 15.69, 19.92, '1995-06-05 16:05:19', '2004-10-29 13:59:09', 1, '2026-10-13 10:34:54', '2026-10-13 10:34:54', NULL, 10, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `coupon_collects`
--

CREATE TABLE `coupon_collects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `coupon_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courier_trackings`
--

CREATE TABLE `courier_trackings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pre_order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `consignment_id` varchar(255) DEFAULT NULL,
  `tracking_code` varchar(255) DEFAULT NULL,
  `courier_name` varchar(255) NOT NULL DEFAULT 'SteadFast',
  `status` varchar(255) NOT NULL DEFAULT 'in_review',
  `note` text DEFAULT NULL,
  `delivery_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status_history` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`status_history`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `symbol` varchar(255) NOT NULL,
  `rate` varchar(255) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `name`, `code`, `symbol`, `rate`, `is_active`, `is_default`, `created_at`, `updated_at`) VALUES
(3, 'USD', NULL, '$', '0.0083', 1, 0, '2026-10-13 10:34:44', '2026-10-13 17:30:00'),
(5, 'BDT', 'BDT', '৳', '1', 1, 1, '2026-10-13 17:26:06', '2026-10-13 17:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 4, '2026-10-13 10:34:46', '2026-10-13 10:34:46'),
(2, 5, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(3, 6, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(4, 7, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(5, 8, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(6, 9, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(7, 10, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(8, 11, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(9, 12, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(10, 13, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(11, 14, '2026-10-13 10:34:48', '2026-10-13 10:34:48');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_charges`
--

CREATE TABLE `delivery_charges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `min_qty` int(11) DEFAULT NULL,
  `max_qty` int(11) DEFAULT NULL,
  `charge` double NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `device_keys`
--

CREATE TABLE `device_keys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `device_type` varchar(255) DEFAULT 'android',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `drivers`
--

CREATE TABLE `drivers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `total_cash_collected` double NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `drivers`
--

INSERT INTO `drivers` (`id`, `user_id`, `total_cash_collected`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 15, 0, '2026-10-13 10:34:48', '2026-10-13 10:34:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `driver_locations`
--

CREATE TABLE `driver_locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `driver_id` bigint(20) UNSIGNED NOT NULL,
  `latitude` varchar(255) DEFAULT NULL,
  `longitude` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `driver_orders`
--

CREATE TABLE `driver_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `driver_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `assign_for` varchar(255) DEFAULT NULL,
  `is_accept` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `cash_collect` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `driver_pre_orders`
--

CREATE TABLE `driver_pre_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `driver_id` bigint(20) UNSIGNED NOT NULL,
  `pre_order_id` bigint(20) UNSIGNED NOT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `assign_for` varchar(255) DEFAULT NULL,
  `is_accept` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`id`, `customer_id`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 9, 72, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(2, 4, 49, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(3, 8, 65, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(4, 4, 25, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(5, 1, 110, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(6, 11, 32, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(7, 7, 2, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(8, 10, 48, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(9, 7, 135, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(10, 11, 97, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(11, 3, 150, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(12, 7, 54, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(13, 8, 57, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(14, 3, 47, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(15, 7, 123, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(16, 11, 148, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(17, 3, 140, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(18, 9, 148, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(19, 9, 67, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(20, 2, 6, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(21, 6, 58, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(22, 5, 81, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(23, 3, 102, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(24, 7, 49, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(25, 8, 145, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(26, 8, 142, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(27, 9, 93, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(28, 10, 64, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(29, 5, 84, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(30, 6, 79, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(31, 9, 45, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(32, 11, 79, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(33, 9, 44, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(34, 5, 23, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(35, 1, 76, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(36, 6, 99, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(37, 4, 98, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(38, 4, 140, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(39, 10, 79, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(40, 2, 76, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(41, 6, 54, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(42, 1, 122, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(43, 7, 70, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(44, 3, 140, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(45, 8, 143, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(46, 3, 54, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(47, 7, 65, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(48, 1, 102, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(49, 5, 83, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(50, 6, 148, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(51, 8, 11, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(52, 7, 18, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(53, 10, 15, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(54, 1, 50, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(55, 3, 53, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(56, 8, 20, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(57, 4, 39, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(58, 1, 73, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(59, 8, 79, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(60, 8, 14, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(61, 8, 107, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(62, 5, 87, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(63, 3, 139, '2026-10-13 10:34:59', '2026-10-13 10:34:59');

-- --------------------------------------------------------

--
-- Table structure for table `flash_sales`
--

CREATE TABLE `flash_sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `start_time` time NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_time` time NOT NULL,
  `end_date` date DEFAULT NULL,
  `discount` double NOT NULL DEFAULT 0,
  `min_discount` double DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `description` varchar(255) DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `flash_sale_products`
--

CREATE TABLE `flash_sale_products` (
  `flash_sale_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `price` double DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `sale_quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `footers`
--

CREATE TABLE `footers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `ar_title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `footers`
--

INSERT INTO `footers` (`id`, `title`, `ar_title`, `description`, `order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, 0, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(2, 'Shop', 'متجر', NULL, 1, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(3, 'Customer Service', 'خدمة العملاء', NULL, 2, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(4, 'Company', 'شركة', NULL, 3, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(5, 'Download Our App', 'تحميل التطبيق', NULL, 4, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45');

-- --------------------------------------------------------

--
-- Table structure for table `footer_items`
--

CREATE TABLE `footer_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `footer_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'link',
  `title` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `ar_title` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `shop_type` varchar(255) NOT NULL DEFAULT 'single',
  `target` varchar(255) NOT NULL DEFAULT '_self',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `order` int(11) NOT NULL DEFAULT 0,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `footer_items`
--

INSERT INTO `footer_items` (`id`, `footer_id`, `type`, `title`, `icon`, `ar_title`, `url`, `shop_type`, `target`, `is_active`, `order`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 1, 'logo', NULL, NULL, NULL, NULL, 'single', '_self', 1, 0, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(2, 1, 'text', 'The ultimate all-in-one solution for your eCommerce business worldwide.', NULL, 'الحل الأمثل الشامل لأعمال التجارة الإلكترونية الخاصة بك في جميع أنحاء العالم', NULL, 'single', '_self', 1, 1, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(3, 1, 'phone', '+880123456789', NULL, '+880123456789', NULL, 'single', '_self', 1, 2, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(4, 1, 'email', 'admin@example.com', NULL, 'admin@example.com', NULL, 'single', '_self', 1, 3, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(5, 1, 'social_links', NULL, NULL, NULL, NULL, 'single', '_self', 1, 4, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(6, 2, 'link', 'All Products', 'layout-grid', 'جميع المنتجات', '/products', 'single', '_self', 1, 0, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(7, 2, 'link', 'Digital Products', 'monitor', 'المنتجات الرقمية', '/', 'single', '_self', 1, 1, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(8, 2, 'link', 'Top Rated Products', 'star', 'المنتجات الأعلى تقييماً', '/most-popular', 'single', '_self', 1, 2, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(9, 2, 'link', 'Best Deals', 'tag', 'أفضل العروض', '/best-deal', 'single', '_self', 1, 3, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(13, 3, 'link', 'Help Center', 'headset', 'مركز المساعدة', '/support', 'single', '_self', 1, 0, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(15, 3, 'link', 'Easy Returns', 'refresh-cw', 'إرجاع سهل', '/return-policy', 'single', '_self', 1, 2, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(16, 3, 'link', 'Shipping Policy', 'truck', 'سياسة الشحن', '/shipping-policy', 'single', '_self', 1, 3, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(17, 3, 'link', 'Payment Methods', 'credit-card', 'طرق الدفع', '/', 'single', '_self', 1, 4, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(18, 3, 'link', 'FAQ', 'circle-help', 'الأسئلة الشائعة', '/', 'single', '_self', 1, 5, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(19, 3, 'link', 'Contact Us', 'mail', 'اتصل بنا', '/contact-us', 'single', '_self', 1, 6, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(20, 4, 'link', 'About Us', 'users', 'من نحن', '/about-us', 'single', '_self', 1, 0, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(22, 4, 'link', 'Blog', 'file-text', 'المدونة', '/blogs', 'single', '_self', 1, 2, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(23, 4, 'link', 'Terms & Conditions', 'scroll-text', 'الشروط والاحكام', '/terms-and-conditions', 'single', '_self', 1, 3, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(24, 4, 'link', 'Privacy Policy', 'shield-check', 'سياسة الخصوصية', '/privacy-policy', 'single', '_self', 1, 4, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(25, 4, 'link', 'Return & Refund Policy', 'rotate-ccw', 'سياسة الإرجاع والاسترداد', '/return-policy', 'single', '_self', 1, 5, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(26, 4, 'link', 'Become a Seller', 'store', 'صاحب متجر', '/shop/register', 'multi', '_blank', 1, 6, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(27, 5, 'app_store', NULL, NULL, NULL, NULL, 'single', '_self', 1, 0, 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45');

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

CREATE TABLE `galleries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `total_image` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `generate_settings`
--

CREATE TABLE `generate_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `logo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `dark_logo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `favicon_id` bigint(20) UNSIGNED DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `meta_pixel_id` varchar(32) DEFAULT NULL,
  `meta_pixel_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `meta_capi_access_token` text DEFAULT NULL,
  `meta_test_event_code` varchar(64) DEFAULT NULL,
  `google_playstore_url` varchar(255) DEFAULT NULL,
  `show_download_app` tinyint(1) NOT NULL DEFAULT 1,
  `app_store_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency` varchar(255) DEFAULT NULL,
  `currency_id` bigint(20) UNSIGNED DEFAULT NULL,
  `currency_position` varchar(255) DEFAULT NULL,
  `direction` varchar(255) DEFAULT NULL,
  `show_footer` tinyint(1) NOT NULL DEFAULT 1,
  `footer_phone` varchar(255) DEFAULT NULL,
  `footer_email` varchar(255) DEFAULT NULL,
  `primary_color` varchar(255) NOT NULL DEFAULT '#8b5cf6',
  `secondary_color` varchar(255) NOT NULL DEFAULT '#ede9fe',
  `business_based_on` varchar(255) NOT NULL DEFAULT 'commission',
  `commission` double NOT NULL DEFAULT 10,
  `commission_type` varchar(255) DEFAULT 'percentage',
  `commission_charge` varchar(255) NOT NULL DEFAULT 'per_order',
  `shop_pos` tinyint(1) NOT NULL DEFAULT 1,
  `shop_register` tinyint(1) NOT NULL DEFAULT 1,
  `shop_type` varchar(255) DEFAULT 'multi' COMMENT 'multi, single',
  `new_product_approval` tinyint(1) NOT NULL DEFAULT 1,
  `update_product_approval` tinyint(1) NOT NULL DEFAULT 1,
  `min_withdraw` double DEFAULT NULL,
  `max_withdraw` double DEFAULT NULL,
  `withdraw_request` int(11) DEFAULT NULL,
  `footer_text` varchar(255) DEFAULT NULL,
  `footer_description` varchar(255) DEFAULT NULL,
  `footer_logo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `footer_qrcode_id` bigint(20) UNSIGNED DEFAULT NULL,
  `app_logo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `show_sku` tinyint(1) NOT NULL DEFAULT 0,
  `default_delivery_charge` double NOT NULL DEFAULT 0,
  `cash_on_delivery` tinyint(1) NOT NULL DEFAULT 1,
  `online_payment` tinyint(1) NOT NULL DEFAULT 1,
  `return_order_within_days` int(11) DEFAULT 3,
  `show_product_stock` tinyint(1) NOT NULL DEFAULT 0,
  `product_description` text DEFAULT NULL,
  `page_description` text DEFAULT NULL,
  `blog_description` varchar(255) DEFAULT NULL,
  `low_stock_alert` tinyint(1) NOT NULL DEFAULT 1,
  `low_stock_mail_notification` tinyint(1) NOT NULL DEFAULT 0,
  `fcm_web_config` text DEFAULT NULL,
  `low_stock_alert_quantity` int(11) NOT NULL DEFAULT 3,
  `is_weight_charge` tinyint(1) NOT NULL DEFAULT 0,
  `is_distance_charge` tinyint(1) NOT NULL DEFAULT 1,
  `is_delivery_free` tinyint(1) NOT NULL DEFAULT 0,
  `footer_payment_img_id` bigint(20) UNSIGNED DEFAULT NULL,
  `footer_bg_image_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `generate_settings`
--

INSERT INTO `generate_settings` (`id`, `name`, `title`, `logo_id`, `dark_logo_id`, `favicon_id`, `mobile`, `email`, `address`, `meta_pixel_id`, `meta_pixel_enabled`, `meta_capi_access_token`, `meta_test_event_code`, `google_playstore_url`, `show_download_app`, `app_store_url`, `created_at`, `updated_at`, `currency`, `currency_id`, `currency_position`, `direction`, `show_footer`, `footer_phone`, `footer_email`, `primary_color`, `secondary_color`, `business_based_on`, `commission`, `commission_type`, `commission_charge`, `shop_pos`, `shop_register`, `shop_type`, `new_product_approval`, `update_product_approval`, `min_withdraw`, `max_withdraw`, `withdraw_request`, `footer_text`, `footer_description`, `footer_logo_id`, `footer_qrcode_id`, `app_logo_id`, `show_sku`, `default_delivery_charge`, `cash_on_delivery`, `online_payment`, `return_order_within_days`, `show_product_stock`, `product_description`, `page_description`, `blog_description`, `low_stock_alert`, `low_stock_mail_notification`, `fcm_web_config`, `low_stock_alert_quantity`, `is_weight_charge`, `is_distance_charge`, `is_delivery_free`, `footer_payment_img_id`, `footer_bg_image_id`) VALUES
(1, 'Laravel', 'Laravel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, NULL, '2026-10-13 10:34:44', '2026-10-14 19:06:42', '৳', 5, 'prefix', 'ltr', 1, '+880123456789', NULL, '#f97316', '#ffedd5', 'commission', 10, 'percentage', 'per_order', 1, 1, 'multi', 1, 1, NULL, NULL, NULL, 'All right reserved by company', 'The ultimate all-in-one solution for your eCommerce business worldwide.', NULL, NULL, NULL, 0, 0, 1, 1, 3, 0, 'Product name: {product_name}. Short description: {short_description}. Write a long, SEO-friendly product description that includes relevant keywords, highlights unique features, and encourages buyers to take action.', 'The page title is {title}. Generate a well-structured, professional, and legally appropriate long content for this page, ensuring it covers all important points relevant to {title}.', 'The blog title is {title}. Generate a well-structured, professional, and legally appropriate long content for this blog, ensuring it covers all important points relevant to {title}.', 1, 0, NULL, 3, 0, 1, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `google_re_captchas`
--

CREATE TABLE `google_re_captchas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `site_key` text NOT NULL,
  `secret_key` text NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `direction` varchar(255) DEFAULT 'ltr'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `title`, `name`, `created_at`, `updated_at`, `direction`) VALUES
(1, 'বাংলা', 'bn', '2026-10-13 16:01:34', '2026-10-13 16:01:34', 'ltr'),
(2, 'English', 'en', '2026-10-13 16:13:46', '2026-10-13 16:13:46', 'ltr');

-- --------------------------------------------------------

--
-- Table structure for table `legal_pages`
--

CREATE TABLE `legal_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `title_ar` varchar(255) DEFAULT NULL,
  `title_bn` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `description_ar` longtext DEFAULT NULL,
  `description_bn` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `legal_pages`
--

INSERT INTO `legal_pages` (`id`, `title`, `title_ar`, `title_bn`, `slug`, `description`, `description_ar`, `description_bn`, `created_at`, `updated_at`) VALUES
(1, 'Privacy Policy', 'গোপনীয়তা নীতি', NULL, 'privacy-policy', '<h2>Privacy Policy</h2><p>We value your privacy and are committed to protecting your personal data. This Privacy Policy describes how we collect, use, and safeguard information when you use our e-commerce platform.</p><h3>1. Information We Collect</h3><p>We collect information you provide directly to us when creating an account, placing an order, or contacting customer support. This includes your name, email address, phone number, shipping address, and payment confirmation details.</p><h3>2. How We Use Your Information</h3><p>Your information is used solely to process transactions, deliver orders, send order notifications, prevent fraudulent activities, and improve your overall shopping experience.</p><h3>3. Data Protection & Security</h3><p>We implement industry-standard encryption and security protocols to ensure that your personal credentials and order history remain strictly confidential.</p><h3>4. Contact Us</h3><p>If you have any questions regarding your personal information, please reach out to our support team.</p>', '<h2>গোপনীয়তা নীতি</h2><p>আমরা আপনার তথ্যের গোপনীয়তাকে সর্বোচ্চ গুরুত্ব দিয়ে থাকি। এই গোপনীয়তা নীতিমালায় উল্লেখ করা হয়েছে যে আমাদের প্ল্যাটফর্ম ব্যবহার করার সময় আমরা কীভাবে আপনার তথ্য সংগ্রহ, সংরক্ষণ ও সুরক্ষিত রাখি।</p><h3>১. সংগৃহীত তথ্য</h3><p>অ্যাকাউন্ট তৈরি, অর্ডার প্রদান বা কাস্টমার সাপোর্টে যোগাযোগের সময় আপনার নাম, ইমেইল, মোবাইল নম্বর এবং ডেলিভারির ঠিকানা সংগ্রহ করা হয়।</p><h3>২. তথ্যের ব্যবহার</h3><p>আপনার সংগৃহীত তথ্য কেবল অর্ডার প্রক্রিয়াকরণ, দ্রুত ডেলিভারি নিশ্চিতকরণ এবং মানসম্পন্ন সেবা প্রদানের কাজে ব্যবহার করা হয়।</p><h3>৩. তথ্য নিরাপত্তা</h3><p>আপনার ব্যক্তিগত তথ্য এবং লেনদেনের নিরাপত্তা নিশ্চিত করতে আমরা আধুনিক এনক্রিপশন ও তথ্য সুরক্ষা ব্যবস্থা মেনে চলি।</p><h3>৪. যোগাযোগ</h3><p>গোপনীয়তা নীতিমালা সংক্রান্ত যেকোনো জিজ্ঞাসা বা প্রশ্নের জন্য আমাদের সাপোর্ট সেন্টারে যোগাযোগ করুন।</p>', NULL, '2026-10-13 10:34:44', '2026-10-14 17:17:48'),
(2, 'Terms of Service', 'ব্যবহারের শর্তাবলী', NULL, 'terms-and-conditions', '<h2>Terms of Service</h2><p>Welcome to our platform. By accessing or using our services, you agree to comply with and be bound by the following terms and conditions.</p><h3>1. Account Responsibilities</h3><p>Users are responsible for maintaining the confidentiality of their account credentials and for all activities that occur under their account.</p><h3>2. Products and Pricing</h3><p>All product descriptions, pricing, and availability are subject to change without prior notice. We make every effort to display accurate product details and images.</p><h3>3. Orders & Cancellation</h3><p>We reserve the right to refuse or cancel any order for reasons such as product unavailability, pricing errors, or suspected unauthorized or illegal transactions.</p><h3>4. Governing Law</h3><p>These terms and conditions are governed by and construed in accordance with applicable commercial and e-commerce laws.</p>', '<h2>ব্যবহারের শর্তাবলী</h2><p>আমাদের প্ল্যাটফর্মে আপনাকে স্বাগতম। আমাদের পরিষেবাগুলো ব্যবহারের মাধ্যমে আপনি নিচের শর্তাবলীর প্রতি সম্মতি প্রকাশ করছেন।</p><h3>১. অ্যাকাউন্টের দায়িত্ব</h3><p>আপনার অ্যাকাউন্টের পাসওয়ার্ড এবং তথ্যের নিরাপত্তা বজায় রাখা আপনার দায়িত্ব। কোনো অননুমোদিত ব্যবহারের ক্ষেত্রে অবিলম্বে আমাদের জানান।</p><h3>২. পণ্য এবং মূল্য</h3><p>ওয়েবসাইটে প্রদর্শিত পণ্যের বিবরণ ও মূল্য যেকোনো সময় পরিবর্তিত হতে পারে। আমরা পণ্যের সঠিক তথ্য নিশ্চিত করার সর্বোচ্চ চেষ্টা করি।</p><h3>৩. অর্ডার বাতিল ও সংশোধন</h3><p>পণ্যের অপর্যাপ্ত স্টক, মূল্যের অনিচ্ছাকৃত ত্রুটি বা সন্দেহজনক লেনদেনের ক্ষেত্রে অর্ডার সংশোধন বা বাতিল করার অধিকার সংরক্ষিত থাকে।</p><h3>৪. আইনগত বিধান</h3><p>এই নীতিমালা দেশের প্রচলিত ইলেকট্রনিক কমার্স এবং ডিজিটাল নিরাপত্তা আইনের আলোকে পরিচালিত হয়।</p>', NULL, '2026-10-13 10:34:44', '2026-10-14 17:17:48'),
(3, 'Return policy / Refund Policy', 'রিটার্ন ও রিফান্ড নীতি', NULL, 'return-and-refund-policy', '<h2>Return & Refund Policy</h2><p>We strive to ensure complete customer satisfaction with every purchase. If you are not satisfied with your item, we are here to help.</p><h3>1. Return Eligibility</h3><p>Products can be returned within 7 days of delivery if they are damaged, defective, or incorrect. Items must be unused, in their original packaging, and with all tags intact.</p><h3>2. Refund Process</h3><p>Once your returned item is received and inspected, we will notify you of the approval or rejection of your refund. Approved refunds will be credited back to your original payment method within 5-7 business days.</p><h3>3. Non-Returnable Items</h3><p>Perishable goods, personal hygiene products, and downloadable digital items are not eligible for returns.</p>', '<h2>রিটার্ন ও রিফান্ড নীতি</h2><p>গ্রাহকদের সন্তুষ্টি আমাদের প্রধান অগ্রাধিকার। পণ্য গ্রহণের পর কোনো সমস্যা দেখা দিলে আপনি সহজ প্রক্রিয়ায় রিটার্ন বা রিফান্ড গ্রহণ করতে পারবেন।</p><h3>১. রিটার্নের যোগ্যতা</h3><p>ত্রুটিযুক্ত, ক্ষতিগ্রস্ত বা ভুল পণ্য প্রাপ্তির ক্ষেত্রে ডেলিভারির ৭ দিনের মধ্যে রিটার্নের অনুরোধ করা যাবে। পণ্যটি অব্যবহৃত এবং মূল প্যাকেটিংসহ থাকতে হবে।</p><h3>২. রিফান্ড প্রদান</h3><p>রিটার্নকৃত পণ্য যাচাই-বাছাইয়ের পর অনুমোদিত হলে ৫-৭ কার্যদিবসের মধ্যে আপনার মূল পেমেন্ট মাধ্যমে অথবা ডিজিটাল ওয়ালেটে টাকা ফেরত দেওয়া হবে।</p><h3>৩. অফেরতযোগ্য পণ্য</h3><p>ব্যক্তিগত স্বাস্থ্য বা হাইজিন পণ্য এবং ডিজিটাল পণ্য রিটার্ন বা রিফান্ডের আওতাভুক্ত নয়।</p>', NULL, '2026-10-13 10:34:44', '2026-10-14 17:17:48'),
(4, 'Shipping & Delivery Policy', 'শিপিং ও ডেলিভারি নীতি', NULL, 'shipping-and-delivery-policy', '<h2>Shipping & Delivery Policy</h2><p>We provide fast and secure delivery across all supported regions to bring your favorite products right to your doorstep.</p><h3>1. Delivery Timelines</h3><p>Standard delivery typically takes 2-3 business days within metropolitan areas and 3-5 business days for other regional destinations.</p><h3>2. Shipping Charges</h3><p>Shipping costs are calculated at checkout based on package weight, delivery location, and selected shipping tier.</p><h3>3. Order Tracking</h3><p>Once your order is dispatched, a tracking number and link will be provided via SMS and email to monitor your package in real-time.</p>', '<h2>শিপিং ও ডেলিভারি নীতি</h2><p>আমরা সর্বোচ্চ দ্রুততা ও নিরাপত্তার সাথে দেশব্যাপী আপনার অর্ডারকৃত পণ্য পৌঁছে দিতে প্রতিশ্রুতিবদ্ধ।</p><h3>১. ডেলিভারির সময়সীমা</h3><p>মেট্রোপলিটন এলাকায় সাধারণত ২-৩ কার্যদিবস এবং অন্যান্য জেলায় ৩-৫ কার্যদিবসের মধ্যে ডেলিভারি সম্পন্ন হয়।</p><h3>২. ডেলিভারি চার্জ</h3><p>ডেলিভারির অবস্থান এবং পণ্যের ওজনের ওপর ভিত্তি করে চেকআউটের সময় ডেলিভারি চার্জ নির্ধারিত হয়।</p><h3>৩. অর্ডার ট্র্যাকিং</h3><p>পণ্য কুরিয়ারে হস্তান্তরের পর ট্র্যাকিং কোড এসএমএস এবং ইমেলের মাধ্যমে প্রদান করা হবে, যার মাধ্যমে আপনি সরাসরি অর্ডারের অবস্থান জানতে পারবেন।</p>', NULL, '2026-10-13 10:34:44', '2026-10-14 17:17:48'),
(5, 'About Us', 'আমাদের সম্পর্কে', NULL, 'about-us', '<h2>About Us</h2><p>Welcome to our online marketplace, your premier destination for quality lifestyle, electronics, fashion, and everyday essentials.</p><p>Founded with a vision to redefine online shopping, our mission is to empower sellers and deliver authentic, top-tier products to customers with unrivaled speed, reliability, and service.</p><h3>Why Shop With Us?</h3><ul><li><strong>Authentic Products:</strong> 100% genuine items directly sourced from verified brands and trusted merchants.</li><li><strong>Secure Checkout:</strong> Industry-standard payment gateways ensuring effortless and safe transactions.</li><li><strong>Dedicated Support:</strong> Friendly 24/7 customer assistance ready to answer your inquiries.</li></ul>', '<h2>আমাদের সম্পর্কে</h2><p>আমাদের অনলাইন শপিং প্ল্যাটফর্মে আপনাকে স্বাগতম। গুণগত মানসম্পন্ন গ্যাজেট, ফ্যাশন এবং দৈনন্দিন প্রয়োজনীয় পণ্যের বিশ্বস্ত গন্তব্য।</p><p>গ্রাহকদের জন্য একটি নির্ভরযোগ্য, সহজ এবং চমৎকার শপিং অভিজ্ঞতা গড়ে তোলাই আমাদের মূল লক্ষ্য। আমরা সরাসরি ভেরিফায়েড বিক্রেতা ও ব্র্যান্ডের থেকে আসল পণ্য সরবরাহ নিশ্চিত করি।</p><h3>আমাদের বিশেষত্ব:</h3><ul><li><strong>১০০% আসল পণ্য:</strong> শীর্ষস্থানীয় ব্র্যান্ড ও বিশ্বস্ত বিক্রেতাদের থেকে সংগৃহীত।</li><li><strong>নিরাপদ লেনদেন:</strong> আধুনিক ও সুরক্ষিত পেমেন্ট গেটওয়ের মাধ্যমে সহজ কেনাকাটা।</li><li><strong>সার্বক্ষণিক সহায়তা:</strong> আপনার যেকোনো প্রয়োজনে আমাদের কাস্টমার কেয়ার টিম সর্বদা প্রস্তুত।</li></ul>', NULL, '2026-10-13 10:34:44', '2026-10-14 17:17:48');

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(45) DEFAULT 'image',
  `name` text DEFAULT NULL,
  `original_name` varchar(255) DEFAULT NULL,
  `src` text NOT NULL,
  `extention` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `type`, `name`, `original_name`, `src`, `extention`, `created_at`, `updated_at`) VALUES
(1, 'image', 'dolorem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(2, 'image', 'error', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:46', '2026-10-13 10:34:46'),
(3, 'image', 'labore', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:46', '2026-10-13 10:34:46'),
(4, 'image', 'minus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:46', '2026-10-13 10:34:46'),
(5, 'image', 'dolorem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:46', '2026-10-13 10:34:46'),
(6, 'image', 'molestias', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:46', '2026-10-13 10:34:46'),
(7, 'image', 'omnis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:47', '2026-10-13 10:34:47'),
(8, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:47', '2026-10-13 10:34:47'),
(9, 'image', 'qui', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:47', '2026-10-13 10:34:47'),
(10, 'image', 'reprehenderit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:47', '2026-10-13 10:34:47'),
(11, 'image', 'laudantium', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:47', '2026-10-13 10:34:47'),
(12, 'image', 'excepturi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:47', '2026-10-13 10:34:47'),
(13, 'image', 'aspernatur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(14, 'image', 'sed', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(15, 'image', 'qui', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(16, 'image', 'amet', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(17, 'image', 'sunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(18, 'image', 'beatae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(19, 'image', 'suscipit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(20, 'image', 'possimus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(21, 'image', 'dolor', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(22, 'image', 'vitae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(23, 'image', 'sunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(24, 'image', 'ratione', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(25, 'image', 'fuga', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(26, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(27, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(28, 'image', 'dolor', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:49', '2026-10-13 10:34:49'),
(29, 'image', 'exercitationem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(30, 'image', 'perspiciatis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(31, 'image', 'ab', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(32, 'image', 'nemo', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(33, 'image', 'ut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(34, 'image', 'facilis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(35, 'image', 'adipisci', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(36, 'image', 'ipsam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(37, 'image', 'nostrum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(38, 'image', 'est', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(39, 'image', 'fugit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(40, 'image', 'sequi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(41, 'image', 'aut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(42, 'image', 'rerum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(43, 'image', 'nemo', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:50', '2026-10-13 10:34:50'),
(44, 'image', 'dolorum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(45, 'image', 'vel', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(46, 'image', 'laboriosam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(47, 'image', 'quia', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(48, 'image', 'repellendus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(49, 'image', 'quam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(50, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(51, 'image', 'accusantium', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(52, 'image', 'quia', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:51', '2026-10-13 10:34:51'),
(53, 'image', 'distinctio', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(54, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(55, 'image', 'impedit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(56, 'image', 'dolorum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(57, 'image', 'consequatur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(58, 'image', 'sunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(59, 'image', 'dolor', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(60, 'image', 'natus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(61, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(62, 'image', 'sit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(63, 'image', 'molestiae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(64, 'image', 'recusandae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(65, 'image', 'eos', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(66, 'image', 'qui', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(67, 'image', 'sit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(68, 'image', 'eum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(69, 'image', 'ea', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(70, 'image', 'exercitationem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(71, 'image', 'qui', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(72, 'image', 'aut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(73, 'image', 'sit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(74, 'image', 'delectus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(75, 'image', 'eos', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(76, 'image', 'nemo', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(77, 'image', 'ut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(78, 'image', 'facere', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(79, 'image', 'harum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(80, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(81, 'image', 'quasi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(82, 'image', 'expedita', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(83, 'image', 'sit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(84, 'image', 'earum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(85, 'image', 'natus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(86, 'image', 'non', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(87, 'image', 'repellat', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(88, 'image', 'ullam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(89, 'image', 'at', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(90, 'image', 'voluptatem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(91, 'image', 'voluptatum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(92, 'image', 'vel', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(93, 'image', 'placeat', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(94, 'image', 'nisi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(95, 'image', 'laborum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(96, 'image', 'tempore', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(97, 'image', 'tempore', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(98, 'image', 'ullam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(99, 'image', 'dolore', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(100, 'image', 'ad', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(101, 'image', 'repellendus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(102, 'image', 'vitae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(103, 'image', 'est', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(104, 'image', 'nulla', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(105, 'image', 'voluptas', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(106, 'image', 'asperiores', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(107, 'image', 'debitis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(108, 'image', 'sequi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(109, 'image', 'non', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(110, 'image', 'molestiae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(111, 'image', 'voluptatem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(112, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(113, 'image', 'vitae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(114, 'image', 'quasi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(115, 'image', 'nostrum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(116, 'image', 'beatae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(117, 'image', 'corrupti', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(118, 'image', 'dolor', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(119, 'image', 'ducimus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(120, 'image', 'laborum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(121, 'image', 'est', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(122, 'image', 'aspernatur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(123, 'image', 'delectus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(124, 'image', 'quis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(125, 'image', 'velit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(126, 'image', 'alias', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(127, 'image', 'eligendi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(128, 'image', 'non', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(129, 'image', 'aut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(130, 'image', 'ducimus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(131, 'image', 'qui', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(132, 'image', 'ullam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(133, 'image', 'velit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(134, 'image', 'ut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(135, 'image', 'quod', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(136, 'image', 'nesciunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(137, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(138, 'image', 'sint', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(139, 'image', 'voluptas', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(140, 'image', 'quo', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(141, 'image', 'quia', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(142, 'image', 'voluptates', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(143, 'image', 'molestiae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(144, 'image', 'et', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(145, 'image', 'voluptate', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(146, 'image', 'cumque', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(147, 'image', 'veritatis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(148, 'image', 'cum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(149, 'image', 'totam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(150, 'image', 'delectus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(151, 'image', 'tenetur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(152, 'image', 'explicabo', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(153, 'image', 'esse', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(154, 'image', 'dolorem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(155, 'image', 'alias', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(156, 'image', 'exercitationem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(157, 'image', 'non', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(158, 'image', 'vitae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(159, 'image', 'amet', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(160, 'image', 'voluptatem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(161, 'image', 'dolores', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(162, 'image', 'optio', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(163, 'image', 'nam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(164, 'image', 'accusamus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(165, 'image', 'asperiores', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(166, 'image', 'ut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(167, 'image', 'laborum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(168, 'image', 'commodi', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(169, 'image', 'rerum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(170, 'image', 'rem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(171, 'image', 'qui', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(172, 'image', 'asperiores', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(173, 'image', 'distinctio', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(174, 'image', 'doloremque', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(175, 'image', 'dolorem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(176, 'image', 'quia', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(177, 'image', 'rerum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(178, 'image', 'eius', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(179, 'image', 'exercitationem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(180, 'image', 'ducimus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(181, 'image', 'expedita', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(182, 'image', 'quis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(183, 'image', 'vel', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(184, 'image', 'est', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(185, 'image', 'ab', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(186, 'image', 'nobis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(187, 'image', 'nam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(188, 'image', 'repellendus', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(189, 'image', 'dicta', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(190, 'image', 'ut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(191, 'image', 'fuga', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:53', '2026-10-13 10:34:53'),
(192, 'image', 'omnis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(193, 'image', 'dolores', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(194, 'image', 'asperiores', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(195, 'image', 'iste', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(196, 'image', 'illum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(197, 'image', 'sit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(198, 'image', 'aut', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(199, 'image', 'rem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(200, 'image', 'inventore', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(201, 'image', 'reiciendis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(202, 'image', 'eius', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(203, 'image', 'incidunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(204, 'image', 'voluptatem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(205, 'image', 'officiis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(206, 'image', 'corporis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(207, 'image', 'magni', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(208, 'image', 'nesciunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(209, 'image', 'rerum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(210, 'image', 'dignissimos', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(211, 'image', 'sit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(212, 'image', 'sunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(213, 'image', 'eaque', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(214, 'image', 'adipisci', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(215, 'image', 'sint', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(216, 'image', 'vel', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(217, 'image', 'a', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(218, 'image', 'quam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(219, 'image', 'corrupti', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(220, 'image', 'exercitationem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(221, 'image', 'consequatur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(222, 'image', 'illum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(223, 'image', 'reprehenderit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(224, 'image', 'omnis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(225, 'image', 'in', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(226, 'image', 'veritatis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(227, 'image', 'est', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(228, 'image', 'beatae', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(229, 'image', 'eum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(230, 'image', 'corporis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(231, 'image', 'numquam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(232, 'image', 'dolorem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(233, 'image', 'porro', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(234, 'image', 'vel', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(235, 'image', 'aspernatur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(236, 'image', 'voluptas', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(237, 'image', 'sunt', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(238, 'image', 'quis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(239, 'image', 'reprehenderit', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(240, 'image', 'labore', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(241, 'image', 'alias', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(242, 'image', 'ab', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(243, 'image', 'veritatis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(244, 'image', 'optio', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(245, 'image', 'iste', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(246, 'image', 'facilis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(247, 'image', 'rerum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(248, 'image', 'quisquam', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(249, 'image', 'vel', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:54', '2026-10-13 10:34:54'),
(250, 'image', 'tenetur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(251, 'image', 'consequatur', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(252, 'image', 'est', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(253, 'image', 'voluptatem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(254, 'image', 'autem', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(255, 'image', 'iste', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(256, 'image', 'perspiciatis', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(257, 'image', 'aliquid', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(258, 'image', 'vel', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(259, 'image', 'non', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(260, 'image', 'ipsum', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(261, 'image', 'est', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(262, 'image', 'neque', NULL, 'default/dummy-profile.png', 'png', '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(263, 'image', '9m1vU6LUdLTxt0M8tYOqijxmovCtDUdcXc8M7t7k.png', NULL, 'shops/logo/9m1vU6LUdLTxt0M8tYOqijxmovCtDUdcXc8M7t7k.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(264, 'image', 'FSVF2ASIOKiYRhVeLynPzUnoBuUODh6J0pJURkcd.png', NULL, 'shops/logo/FSVF2ASIOKiYRhVeLynPzUnoBuUODh6J0pJURkcd.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(265, 'image', 'LtPWevbPJOBd6zq2O73BjCK3Bo2h2jVXubWuKqZB.png', NULL, 'shops/logo/LtPWevbPJOBd6zq2O73BjCK3Bo2h2jVXubWuKqZB.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(266, 'image', 'MAgC0I2DBfmltPzp2Bl4Lv9tLLKRmAAX0COBNzG4.png', NULL, 'shops/logo/MAgC0I2DBfmltPzp2Bl4Lv9tLLKRmAAX0COBNzG4.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(267, 'image', 'ilS6Jhh8iHGoJFj5riixedLh8lFzrQBcJUTfo1oB.png', NULL, 'shops/logo/ilS6Jhh8iHGoJFj5riixedLh8lFzrQBcJUTfo1oB.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(268, 'image', 'irxYLZDztLY9ZrPxBS4JMawlDvFdlXKy3XJCl1NK.png', NULL, 'shops/logo/irxYLZDztLY9ZrPxBS4JMawlDvFdlXKy3XJCl1NK.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(269, 'image', 'oGVpde6T9YZG2rPFku08YJo2MIU6uexiXePXSKuL.png', NULL, 'shops/logo/oGVpde6T9YZG2rPFku08YJo2MIU6uexiXePXSKuL.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(270, 'image', 'vwVYVKThgYUkeyxnZOoOighYtIzGiuihbBjkUT5f.png', NULL, 'shops/logo/vwVYVKThgYUkeyxnZOoOighYtIzGiuihbBjkUT5f.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(271, 'image', '9m1vU6LUdLTxt0M8tYOqijxmovCtDUdcXc8M7t7k.png', NULL, 'shops/logo/9m1vU6LUdLTxt0M8tYOqijxmovCtDUdcXc8M7t7k.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(272, 'image', 'FSVF2ASIOKiYRhVeLynPzUnoBuUODh6J0pJURkcd.png', NULL, 'shops/logo/FSVF2ASIOKiYRhVeLynPzUnoBuUODh6J0pJURkcd.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(273, 'image', 'LtPWevbPJOBd6zq2O73BjCK3Bo2h2jVXubWuKqZB.png', NULL, 'shops/logo/LtPWevbPJOBd6zq2O73BjCK3Bo2h2jVXubWuKqZB.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(274, 'image', 'MAgC0I2DBfmltPzp2Bl4Lv9tLLKRmAAX0COBNzG4.png', NULL, 'shops/logo/MAgC0I2DBfmltPzp2Bl4Lv9tLLKRmAAX0COBNzG4.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(275, 'image', 'ilS6Jhh8iHGoJFj5riixedLh8lFzrQBcJUTfo1oB.png', NULL, 'shops/logo/ilS6Jhh8iHGoJFj5riixedLh8lFzrQBcJUTfo1oB.png', NULL, '2026-10-13 10:48:21', '2026-10-13 10:48:21'),
(276, 'image', 'Screenshot 2026-10-13 225020.png', NULL, 'users/profile/ggm3lJ3PDalmy8hnLmFdy0HiAc54CdxQk682F6bj.png', NULL, '2026-10-13 16:53:55', '2026-10-13 16:53:55'),
(277, 'image', 'Screenshot 2026-10-13 225020.png', NULL, 'shops/logo/oCYSC9bRoTD1OB16tETHjreFoTa2V32I7Cq9YnzR.png', NULL, '2026-10-13 16:53:56', '2026-10-13 16:53:56'),
(278, 'image', 'Screenshot 2026-10-13 221442.png', NULL, 'shops/banner/dPd3WQiz32CubAJ6cWAf5XJ6BJZbwk34ybQBKYCO.png', NULL, '2026-10-13 16:53:56', '2026-10-13 16:53:56');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `ar_name` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `original_name` varchar(255) DEFAULT NULL,
  `original_url` varchar(255) DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `target` varchar(255) NOT NULL DEFAULT '_self',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_external` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `name`, `ar_name`, `url`, `title`, `original_name`, `original_url`, `order`, `target`, `is_active`, `is_default`, `is_external`, `created_at`, `updated_at`) VALUES
(1, 'Home', 'الرئيسية', '/', 'Home', 'Home', '/', 1, '_self', 1, 1, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(2, 'Products', 'المنتجات', '/products', 'Products', 'Products', '/products', 2, '_self', 1, 1, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(3, 'Shops', 'المتاجر', '/shops', 'Shops', 'Shops', '/shops', 4, '_self', 1, 1, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(4, 'Brands', 'ماركة', '/brands', 'Brands', 'Brands', '/brands', 5, '_self', 1, 1, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(5, 'Contact', 'اتصل بنا', '/contact-us', 'Contact', 'Contact', '/contact-us', 7, '_self', 1, 1, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45'),
(6, 'Blogs', 'المدونات', '/blogs', 'Blogs', 'Blogs', '/blogs', 8, '_self', 1, 1, 0, '2026-10-13 10:34:45', '2026-10-13 10:34:45');

-- --------------------------------------------------------

--
-- Table structure for table `meta_pixel_events`
--

CREATE TABLE `meta_pixel_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_name` varchar(255) NOT NULL,
  `event_id` varchar(255) DEFAULT NULL,
  `page_url` varchar(2048) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `guest_name` varchar(255) DEFAULT NULL,
  `guest_email` varchar(255) DEFAULT NULL,
  `product_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`product_ids`)),
  `product_name` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_name` varchar(255) DEFAULT NULL,
  `value` decimal(12,2) DEFAULT NULL,
  `currency` varchar(8) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2019_08_19_000000_create_failed_jobs_table', 1),
(2, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(3, '2024_01_16_000214_create_permission_tables', 1),
(4, '2024_01_16_000324_create_media_table', 1),
(5, '2024_01_16_000454_create_users_table', 1),
(6, '2024_01_16_104638_create_customers_table', 1),
(7, '2024_01_16_105000_create_categories_table', 1),
(8, '2024_01_16_105234_create_shops_table', 1),
(9, '2024_01_16_105314_create_brands_table', 1),
(10, '2024_01_16_105346_create_products_table', 1),
(11, '2024_01_16_110908_create_banners_table', 1),
(12, '2024_01_16_111152_create_reviews_table', 1),
(13, '2024_01_16_112138_create_addresses_table', 1),
(14, '2024_01_16_112545_create_coupons_table', 1),
(15, '2024_01_16_115937_create_shop_categories_table', 1),
(16, '2024_01_17_002344_create_colors_table', 1),
(17, '2024_01_17_072702_create_product_colors_table', 1),
(18, '2024_01_17_073458_create_sizes_table', 1),
(19, '2024_01_17_073725_create_units_table', 1),
(20, '2024_01_17_074135_create_product_units_table', 1),
(21, '2024_01_17_074229_create_product_sizes_table', 1),
(22, '2024_01_17_074745_create_verify_otps_table', 1),
(23, '2024_01_17_075503_create_product_thumbnails_table', 1),
(24, '2024_01_17_080646_create_product_categories_table', 1),
(25, '2024_01_17_092300_create_favorites_table', 1),
(26, '2024_01_17_112948_create_orders_table', 1),
(27, '2024_01_17_114308_create_order_products_table', 1),
(28, '2024_01_23_045138_create_legal_pages_table', 1),
(29, '2024_01_23_045412_create_supports_table', 1),
(30, '2024_01_27_072753_create_generate_settings_table', 1),
(31, '2024_02_29_111443_add_is_approve_column_to_products_table', 1),
(32, '2024_03_05_113904_add_unit_id_to_products_table', 1),
(33, '2024_03_06_101936_add_price_column_to_product_sizes_table', 1),
(34, '2024_03_10_110137_add_currency_column_to_generale_setting_table', 1),
(35, '2024_03_12_040056_add_code_to_products_table', 1),
(36, '2024_03_16_075329_add_order_id_to_reviews_table', 1),
(37, '2024_03_17_063030_change_shop_id_to_coupons_table', 1),
(38, '2024_03_17_100252_create_coupon_collects_table', 1),
(39, '2024_03_18_082804_add_footer_column_to_generale_settings_table', 1),
(40, '2024_03_20_031250_add_column_to_coupons_table', 1),
(41, '2024_03_20_032311_create_admin_coupons_table', 1),
(42, '2024_03_23_111543_create_notifications_table', 1),
(43, '2024_03_24_094629_create_payment_gateways_table', 1),
(44, '2024_03_25_104034_create_payments_table', 1),
(45, '2024_03_25_104350_create_order_payments_table', 1),
(46, '2024_03_25_114533_create_contact_uses_table', 1),
(47, '2024_03_27_164439_add_column_to_payments_table', 1),
(48, '2024_03_28_095034_add_column_to_generate_settings_table', 1),
(49, '2024_03_30_092829_create_wallets_table', 1),
(50, '2024_03_30_093648_create_transactions_table', 1),
(51, '2024_03_30_094238_create_withdraws_table', 1),
(52, '2024_03_30_104019_add_column_to_orders_table', 1),
(53, '2024_03_31_083538_add_column_to_notifications_table', 1),
(54, '2024_04_19_173548_add_shop_type_column_to_generate_settings_table', 1),
(55, '2024_04_21_121936_create_carts_table', 1),
(56, '2024_04_28_104356_create_drivers_table', 1),
(57, '2024_04_29_104509_create_drivers_orders_table', 1),
(58, '2024_04_29_113150_add_vehicle_type_column_to_users_table', 1),
(59, '2024_04_29_164336_create_device_keys_table', 1),
(60, '2024_04_30_114459_add_cash_collect_to_driver_order_table', 1),
(61, '2024_04_30_121054_add_total_cash_collect_to_drivers_table', 1),
(62, '2024_05_14_154411_create_recent_views_table', 1),
(63, '2024_05_15_111324_create_flash_sales_table', 1),
(64, '2024_05_15_115849_create_flash_sale_products_table', 1),
(65, '2024_05_16_112807_add_column_to_supports_table', 1),
(66, '2024_05_16_116825_add_column_to_flash_sale_products_table', 1),
(67, '2024_05_18_111152_add_off_day_to_shops_table', 1),
(68, '2024_05_18_163651_add_column_to_generate_settings_table', 1),
(69, '2024_05_19_122837_add_column_to_generate_settings_table', 1),
(70, '2024_05_20_163704_create_ads_table', 1),
(71, '2024_05_21_155258_create_delivery_charges_table', 1),
(72, '2024_05_21_191749_create_social_links_table', 1),
(73, '2024_05_26_131755_create_support_tickets_table', 1),
(74, '2024_05_26_131930_create_support_ticket_messages_table', 1),
(75, '2024_05_26_135940_create_support_ticket_attachment_table', 1),
(76, '2024_05_28_103844_create_ticket_issue_types_table', 1),
(77, '2024_05_30_182019_add_column_to_generate_settings_table', 1),
(78, '2024_06_05_165137_add_column_to_media_table', 1),
(79, '2024_06_08_154510_create_galleries_table', 1),
(80, '2024_06_09_103825_create_sub_categories_table', 1),
(81, '2024_06_09_110839_create_category_subcategories_table', 1),
(82, '2024_06_09_132729_create_product_subcategorys_table', 1),
(83, '2024_06_22_095856_create_s_m_s_configs_table', 1),
(84, '2024_06_23_154709_add_column_to_generate_settings_table', 1),
(85, '2024_06_24_133734_add_column_to_carts_table', 1),
(86, '2024_06_25_110336_add_column_to_generate_settings_table', 1),
(87, '2024_06_25_114728_add_column_to_reviews_table', 1),
(88, '2024_06_27_112507_add_column_to_categories_table', 1),
(89, '2024_06_29_104005_add_column_to_categories_table', 1),
(90, '2024_06_29_104453_add_column_to_sub_categories_table', 1),
(91, '2024_06_29_114916_add_column_to_brands_table', 1),
(92, '2024_06_29_114927_add_column_to_colors_table', 1),
(93, '2024_06_29_114939_add_column_to_sizes_table', 1),
(94, '2024_06_29_115100_add_column_to_products_table', 1),
(95, '2024_07_01_103743_create_languages_table', 1),
(96, '2024_07_01_110802_add_softdelete_to_users_table', 1),
(97, '2024_07_03_092913_create_pos_carts_table', 1),
(98, '2024_07_03_101851_create_pos_cart_products_table', 1),
(99, '2024_07_03_103622_add_column_to_orders_table', 1),
(100, '2024_07_04_170256_update_customer_id_column_to_orders_table', 1),
(101, '2024_07_07_124525_add_draft_column_to_pos_carts_table', 1),
(102, '2024_07_09_142655_add_column_to_pos_carts_table', 1),
(103, '2024_09_15_093610_create_theme_colors_table', 1),
(104, '2024_09_15_113123_add_clumns_to_users_table', 1),
(105, '2024_09_17_101004_add_clumn_to_products_table', 1),
(106, '2024_09_23_115749_add_column_to_users_table', 1),
(107, '2024_09_24_101919_add_column_to_roles_table', 1),
(108, '2024_09_24_105224_create_user_non_permissions_table', 1),
(109, '2024_09_26_114754_create_verify_manages_table', 1),
(110, '2024_09_30_135048_change_column_to_flash_sales_table', 1),
(111, '2024_09_30_164906_add_column_to_flash_sale_products_table', 1),
(112, '2024_10_02_125419_add_column_to_flash_sales_table', 1),
(113, '2024_10_05_135418_add_column_to_flash_sale_products_table', 1),
(114, '2024_10_08_113905_add_column_to_order_products_table', 1),
(115, '2024_10_10_155932_create_google_re_captchas_table', 1),
(116, '2024_10_14_160335_create_social_auths_table', 1),
(117, '2024_10_14_170543_add_columns_to_users_table', 1),
(118, '2024_10_19_104732_add_columns_to_product_colors_table', 1),
(119, '2024_11_24_124258_create_vat_taxes_table', 1),
(120, '2024_11_24_165734_create_product_vat_taxes_table', 1),
(121, '2024_11_25_110112_add_column_to_orders_table', 1),
(122, '2024_11_28_170135_create_blogs_table', 1),
(123, '2024_11_28_171145_create_tags_table', 1),
(124, '2024_11_28_171247_create_blog_tags_table', 1),
(125, '2024_11_28_171333_create_blog_views_table', 1),
(126, '2025_01_06_145615_add_column_to_carts_table', 1),
(127, '2025_01_07_113201_add_column_to_products_table', 1),
(128, '2025_01_07_115807_add_column_to_languages_table', 1),
(129, '2025_01_26_100341_create_translate_utilities_table', 1),
(130, '2025_01_26_103530_create_currencies_table', 1),
(131, '2025_01_26_112926_change_password_column_to_users_table', 1),
(132, '2025_01_26_113220_create_product_translations_table', 1),
(133, '2025_01_26_155516_add_currency_id_column_to_generate_settings_table', 1),
(134, '2025_01_28_174131_add_column_to_verify_manages_table', 1),
(135, '2025_02_03_111244_change_column_to_shops_table', 1),
(136, '2025_02_13_111656_create_menus_table', 1),
(137, '2025_02_16_100246_create_pages_table', 1),
(138, '2025_02_17_101904_add_column_to_verify_manages_table', 1),
(139, '2025_02_17_102712_create_countries_table', 1),
(140, '2025_02_18_160537_create_order_vat_taxes_table', 1),
(141, '2025_02_22_111431_add_column_to_generate_settings_table', 1),
(142, '2025_02_22_152711_create_footers_table', 1),
(143, '2025_02_22_154855_create_footer_items_table', 1),
(144, '2025_04_17_105545_create_subscription_plans_table', 1),
(145, '2025_04_17_105627_create_shop_subscriptions_table', 1),
(146, '2025_05_04_111353_create_shop_user_table', 1),
(147, '2025_05_04_111844_create_shop_user_chats_table', 1),
(148, '2025_05_06_150402_add_column_to_generate_settings_table', 1),
(149, '2025_05_06_174546_add_last_online_column_to_users_table', 1),
(150, '2025_05_06_183511_add_last_online_column_to_shops_table', 1),
(151, '2025_07_02_165205_create_paypal_payments_table', 1),
(152, '2025_07_14_153807_add_column_to_social_links_table', 1),
(153, '2025_07_16_142728_add_column_to_pos_carts_table', 1),
(154, '2025_08_11_180401_add_new_coloum_to_generate_settings', 1),
(155, '2025_08_18_165743_add_new_coloum_to_generate_settings', 1),
(156, '2025_08_27_152721_create_return_orders_table', 1),
(157, '2025_08_27_153102_create_return_order_details_table', 1),
(158, '2025_08_28_124115_add_new_coloum_to_generate_settings_table', 1),
(159, '2025_09_25_180903_create_product_attachments_table', 1),
(160, '2025_09_25_181339_add_column_to_products_table', 1),
(161, '2025_09_28_124136_create_product_licenses_table', 1),
(162, '2025_09_29_130047_add_column_to_product_licenses_table', 1),
(163, '2025_10_01_112743_add_column_to_product_licenses_table', 1),
(164, '2025_10_04_054350_create_suppliers_table', 1),
(165, '2025_10_04_123401_create_purchases_table', 1),
(166, '2025_10_05_040700_create_purchase_products_table', 1),
(167, '2025_10_05_044841_create_supplier_transactions_table', 1),
(168, '2025_10_05_051816_create_product_skus_table', 1),
(169, '2025_10_07_103928_create_purchase_returns_table', 1),
(170, '2025_10_07_104343_create_purchase_return_products_table', 1),
(171, '2025_10_07_111423_create_return_product_skus_table', 1),
(172, '2025_10_08_102742_create_product_stock_outs_table', 1),
(173, '2025_10_08_131034_add_coloum_to_order_products_table', 1),
(174, '2025_10_09_070709_add_coloum_to_pos_cart_products_table', 1),
(175, '2025_11_02_153428_create_module_settings_table', 1),
(176, '2025_11_25_103004_create_cart_access_tokens_table', 1),
(177, '2025_12_15_163627_add_softdelete_to_drivers_table', 1),
(178, '2025_12_15_163653_add_softdelete_to_shops_table', 1),
(179, '2025_12_25_103350_add_coloums_to_order_products_table', 1),
(180, '2025_12_27_062612_add_index_to_products_table', 1),
(181, '2025_12_29_154611_create_driver_locations_table', 1),
(182, '2025_12_30_051132_create_product_search_logs_table', 1),
(183, '2026_01_04_112219_create_areas_table', 1),
(184, '2026_01_04_131609_add_area_to_addresses_table', 1),
(185, '2026_01_04_152627_add_area_to_orders_table', 1),
(186, '2026_01_26_134407_add_soft_delete_to_products_table', 1),
(187, '2026_01_29_150919_add_ar_to_menus_table', 1),
(188, '2026_01_29_154737_add_titlear_to_footers_table', 1),
(189, '2026_01_29_154810_add_titlear_to_footer_items_table', 1),
(190, '2026_02_05_112459_add_preorder_columns_to_products_table', 1),
(191, '2026_02_07_135502_create_pre_orders_table', 1),
(192, '2026_02_07_150707_create_pre_order_items_table', 1),
(193, '2026_02_15_151159_create_pre_order_payments_table', 1),
(194, '2026_02_15_151611_add_newcoloum_to_payments_table', 1),
(195, '2026_02_15_191007_create_driver_pre_orders_table', 1),
(196, '2026_02_18_131405_create_pre_order_settings_table', 1),
(197, '2026_05_23_115250_add_new_coloum_to_products_table', 1),
(198, '2026_05_24_112120_add_product_thumbnail_to_products_table', 1),
(199, '2026_05_24_114109_add_product_thumbnail_to_product_thumbnails_table', 1),
(200, '2026_05_24_154332_add_img_coloum_to_categories_table', 1),
(201, '2026_05_24_154433_add_img_coloum_to_sub_categories_table', 1),
(202, '2026_05_24_161350_add_img_coloum_to_blogs_table', 1),
(203, '2026_05_24_163315_add_img_coloum_to_banners_table', 1),
(204, '2026_05_24_163323_add_img_coloum_to_ads_table', 1),
(205, '2026_05_25_111542_add_alert_coloum_to_generate_settings_table', 1),
(206, '2026_06_01_111600_add_img_to_product_colors_table', 1),
(207, '2026_06_01_143003_create_weight_delivery_charges_table', 1),
(208, '2026_06_01_154933_add_new_coloum_to_areas_table', 1),
(209, '2026_06_02_000001_add_delivery_settings_to_generate_settings_table', 1),
(210, '2026_06_02_000002_add_polygon_coordinates_to_areas_table', 1),
(211, '2026_06_03_170541_add_fcm_web_config_to_generate_settings_table', 1),
(212, '2026_06_08_120000_add_meta_pixel_id_to_generate_settings_table', 1),
(213, '2026_06_09_120000_add_show_product_stock_to_generate_settings_table', 1),
(214, '2026_06_17_120000_add_icon_to_categories_table', 1),
(215, '2026_06_18_120000_add_banner_to_categories_table', 1),
(216, '2026_06_18_164709_add_footer_payment_img_to_generate_settings_table', 1),
(217, '2026_06_18_171623_add_icon_to_footer_items_table', 1),
(218, '2026_06_18_175152_add_footer_bg_image_to_generate_settings_table', 1),
(219, '2026_06_18_200554_create_support_items_table', 1),
(220, '2026_06_21_120000_add_order_by_to_categories_table', 1),
(221, '2026_06_21_120000_add_short_description_to_sub_categories_table', 1),
(222, '2026_06_29_000001_add_brand_thumbnail_to_brands_table', 1),
(223, '2026_06_29_121258_add_unique_slug_to_catalog_tables', 1),
(224, '2026_06_29_180457_add_address_to_contact_us_table', 1),
(225, '2026_07_01_000001_add_name_ar_to_shops_table', 1),
(226, '2026_07_01_000002_add_title_ar_to_blogs_table', 1),
(227, '2026_07_01_000003_add_title_ar_to_legal_pages_table', 1),
(228, '2026_07_01_000004_add_title_ar_to_pages_table', 1),
(229, '2026_07_01_000005_add_description_ar_to_categories_table', 1),
(230, '2026_07_01_000006_add_short_description_ar_to_sub_categories_table', 1),
(231, '2026_07_02_120000_add_dark_logo_to_generate_settings_table', 1),
(232, '2026_07_26_100000_add_meta_capi_fields_to_generate_settings_table', 1),
(233, '2026_07_26_152946_create_meta_pixel_events_table', 1),
(234, '2026_07_26_165031_create_courier_trackings_table', 1),
(235, '2026_08_09_150542_add_url_to_banners_table', 1),
(236, '2026_10_13_222139_add_bangla_columns_to_tables', 2);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 1),
(3, 'App\\Models\\User', 17),
(3, 'App\\Models\\User', 19),
(3, 'App\\Models\\User', 20),
(3, 'App\\Models\\User', 21),
(3, 'App\\Models\\User', 22),
(3, 'App\\Models\\User', 23),
(3, 'App\\Models\\User', 24),
(3, 'App\\Models\\User', 25),
(3, 'App\\Models\\User', 26),
(3, 'App\\Models\\User', 27),
(3, 'App\\Models\\User', 28),
(3, 'App\\Models\\User', 30),
(4, 'App\\Models\\User', 4),
(4, 'App\\Models\\User', 5),
(4, 'App\\Models\\User', 6),
(4, 'App\\Models\\User', 7),
(4, 'App\\Models\\User', 8),
(4, 'App\\Models\\User', 9),
(4, 'App\\Models\\User', 10),
(4, 'App\\Models\\User', 11),
(4, 'App\\Models\\User', 12),
(4, 'App\\Models\\User', 13),
(4, 'App\\Models\\User', 14),
(5, 'App\\Models\\User', 3),
(6, 'App\\Models\\User', 15);

-- --------------------------------------------------------

--
-- Table structure for table `module_settings`
--

CREATE TABLE `module_settings` (
  `name` varchar(255) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `is_first` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `withdraw_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `pos_order` tinyint(1) NOT NULL DEFAULT 0,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_code` varchar(255) NOT NULL,
  `prefix` varchar(255) DEFAULT NULL,
  `coupon_id` bigint(20) UNSIGNED DEFAULT NULL,
  `coupon_discount` double DEFAULT NULL,
  `pick_date` timestamp NULL DEFAULT NULL,
  `delivery_date` timestamp NULL DEFAULT NULL,
  `payable_amount` double NOT NULL,
  `total_amount` double NOT NULL,
  `tax_amount` double DEFAULT 0,
  `discount` double DEFAULT 0,
  `delivery_charge` double NOT NULL DEFAULT 0,
  `payment_status` varchar(255) NOT NULL,
  `order_status` varchar(255) NOT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `address_id` bigint(20) UNSIGNED DEFAULT NULL,
  `instruction` longtext DEFAULT NULL,
  `invoice_path` varchar(255) DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `admin_commission` double DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `order_area` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `shop_id`, `pos_order`, `customer_id`, `order_code`, `prefix`, `coupon_id`, `coupon_discount`, `pick_date`, `delivery_date`, `payable_amount`, `total_amount`, `tax_amount`, `discount`, `delivery_charge`, `payment_status`, `order_status`, `payment_method`, `address_id`, `instruction`, `invoice_path`, `delivered_at`, `admin_commission`, `created_at`, `updated_at`, `order_area`) VALUES
(1, 5, 0, 3, '5486', 'RC', 16, 97.01, '2026-06-05 07:36:48', '2026-08-30 21:51:45', 189, 78.46, 0, 60.04, 13.12, 'Paid', 'Pending', 'SslCommerz', 60, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(2, 10, 0, 9, '8465', 'RC', 40, 44.21, '2025-11-28 07:36:46', '2025-10-19 02:24:56', 69.03, 249.87, 0, 15.13, 98.21, 'Paid', 'Pickup', 'Razorpay', 108, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(3, 1, 0, 7, '9773', 'RC', 55, 86.15, '2026-05-23 07:38:14', '2026-07-05 09:22:39', 143.66, 204.57, 0, 41.1, 99.07, 'Paid', 'Cancelled', 'PayStack', 102, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(4, 10, 0, 6, '2344', 'RC', 25, 53.87, '2026-08-14 09:01:42', '2026-06-16 23:58:20', 231.09, 302.6, 0, 39.03, 76.35, 'Pending', 'Pickup', 'Bkash', 23, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(5, 10, 0, 2, '3091', 'RC', 27, 20.53, '2026-01-22 06:09:47', '2025-10-28 09:00:06', 282.24, 363.41, 0, 22.24, 92.26, 'Pending', 'Pending', 'PayTabs', 119, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(6, 3, 0, 10, '7066', 'RC', 51, 17.38, '2026-06-16 19:43:58', '2026-07-21 02:54:07', 463.73, 76.1, 0, 83.71, 39.33, 'Paid', 'Delivered', 'Razorpay', 104, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(7, 6, 0, 11, '6261', 'RC', 9, 18.55, '2026-07-29 11:08:52', '2026-08-27 00:47:36', 426.23, 357.91, 0, 21.41, 50.52, 'Pending', 'Cancelled', 'Nagad', 115, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(8, 3, 0, 2, '4063', 'RC', 61, 27.09, '2026-06-10 18:05:40', '2026-08-17 05:56:54', 369.89, 232.63, 0, 18.9, 91.62, 'Paid', 'Cancelled', 'Rocket', 2, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(9, 3, 0, 7, '4659', 'RC', 39, 84.94, '2025-12-13 17:30:00', '2025-12-18 23:04:59', 249.68, 72.46, 0, 88.72, 65.64, 'Pending', 'Processing', 'cashFree', 50, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(10, 8, 0, 7, '3067', 'RC', 62, 68.89, '2026-08-29 03:24:46', '2026-03-17 04:01:13', 266.75, 123.71, 0, 86.3, 90.6, 'Paid', 'Confirm', 'JazzCash', 1, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(11, 10, 0, 4, '2609', 'RC', 31, 66.57, '2025-11-03 20:25:39', '2025-11-09 19:16:24', 134.79, 411.7, 0, 60.6, 99.72, 'Pending', 'Confirm', 'Amarpay', 74, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(12, 10, 0, 1, '1161', 'RC', 48, 16.82, '2025-11-10 08:14:12', '2025-11-08 20:12:28', 462.29, 297.6, 0, 96.42, 79.29, 'Pending', 'Pending', 'PayStack', 69, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(13, 7, 0, 4, '6998', 'RC', 55, 97.41, '2026-09-29 21:00:38', '2026-01-01 03:31:47', 269.45, 89.96, 0, 81, 22.68, 'Pending', 'Delivered', 'Razorpay', 111, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(14, 10, 0, 4, '6603', 'RC', 48, 51.91, '2026-06-30 05:50:49', '2026-04-25 16:56:06', 121.87, 364.06, 0, 90.18, 32.47, 'Paid', 'Pending', 'Rocket', 16, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(15, 11, 0, 6, '9952', 'RC', 35, 37.45, '2026-07-30 00:51:27', '2025-10-23 19:32:07', 94.88, 208.24, 0, 70.58, 66.6, 'Paid', 'Confirm', 'SslCommerz', 56, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(16, 9, 0, 10, '2534', 'RC', 58, 54.87, '2026-09-18 19:09:14', '2026-01-16 17:04:26', 63.89, 341.73, 0, 68.57, 22.53, 'Pending', 'Pickup', 'PayPal', 37, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(17, 12, 0, 10, '4286', 'RC', 46, 45.07, '2025-12-31 00:40:29', '2026-03-23 06:52:40', 167.74, 196.71, 0, 25.41, 94.17, 'Pending', 'On The Way', 'Razorpay', 29, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(18, 10, 0, 2, '5209', 'RC', 35, 37.04, '2026-09-26 13:39:52', '2026-09-29 22:44:33', 362.64, 93.23, 0, 22.57, 12.99, 'Paid', 'Delivered', 'Rocket', 12, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(19, 10, 0, 11, '1210', 'RC', 61, 16.42, '2026-04-03 01:58:17', '2026-03-10 22:06:48', 66.16, 411.79, 0, 82.32, 67.58, 'Paid', 'Confirm', 'PayPal', 111, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(20, 10, 0, 1, '8173', 'RC', 14, 27.23, '2026-06-12 14:24:21', '2026-08-21 10:06:58', 302.15, 191.74, 0, 52.59, 59.67, 'Pending', 'Pickup', 'Stripe', 28, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(21, 9, 0, 7, '7936', 'RC', 2, 34.38, '2025-12-03 10:40:05', '2026-06-21 21:07:35', 50.64, 293.24, 0, 25.09, 25.98, 'Pending', 'Pending', 'Amarpay', 58, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(22, 11, 0, 3, '9000', 'RC', 42, 17.36, '2026-01-27 02:05:45', '2026-07-08 21:11:42', 111.49, 110.86, 0, 48.5, 64.92, 'Pending', 'Pending', 'Amarpay', 43, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(23, 3, 0, 3, '3557', 'RC', 62, 16.04, '2026-04-27 21:25:57', '2025-11-22 07:18:17', 131.03, 215.99, 0, 98.37, 62.08, 'Paid', 'Cancelled', 'Nagad', 27, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(24, 10, 0, 3, '447', 'RC', 34, 10.69, '2026-07-11 05:55:44', '2026-10-07 17:25:12', 223.32, 411.42, 0, 37.43, 59.62, 'Paid', 'Cancelled', 'Rocket', 63, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(25, 6, 0, 8, '4374', 'RC', 20, 74.13, '2026-04-30 03:13:14', '2025-12-30 22:08:14', 323.52, 336.21, 0, 88.14, 35.26, 'Paid', 'Delivered', 'PayU', 79, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(26, 12, 0, 3, '5024', 'RC', 38, 29.61, '2026-05-09 11:13:15', '2025-11-02 20:21:50', 403.66, 253.98, 0, 96.89, 42.96, 'Paid', 'Pending', 'Bkash', 119, NULL, NULL, NULL, 0, '2026-10-13 10:34:55', '2026-10-13 10:34:55', NULL),
(27, 1, 0, 9, '8117', 'RC', 44, 35.59, '2025-12-11 19:14:19', '2026-01-25 23:39:48', 69.14, 313.34, 0, 56.74, 79.8, 'Paid', 'Processing', 'PayPal', 74, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(28, 7, 0, 7, '5314', 'RC', 26, 26.84, '2026-03-15 05:38:37', '2026-08-29 18:41:06', 186.61, 237.5, 0, 69.86, 13.96, 'Paid', 'Cancelled', 'Rocket', 73, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(29, 2, 0, 8, '5352', 'RC', 40, 56.01, '2025-12-31 11:37:15', '2026-10-06 13:31:39', 181.61, 244.76, 0, 37, 76.43, 'Pending', 'Confirm', 'Stripe', 78, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(30, 2, 0, 1, '1109', 'RC', 6, 47.9, '2026-01-04 06:42:44', '2025-11-27 19:46:10', 314.82, 435.91, 0, 99.1, 93.63, 'Paid', 'Processing', 'Rocket', 119, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(31, 9, 0, 7, '7482', 'RC', 52, 94.21, '2026-02-04 01:15:00', '2025-11-14 09:28:31', 488.09, 362.16, 0, 80.16, 45.59, 'Paid', 'Pending', 'Amarpay', 39, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(32, 7, 0, 2, '6094', 'RC', 20, 27.62, '2026-03-31 12:26:22', '2026-05-20 06:25:42', 116.18, 240.8, 0, 96.93, 17.35, 'Paid', 'Pending', 'PayTabs', 88, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(33, 1, 0, 3, '2', 'RC', 46, 51.7, '2026-01-12 21:53:18', '2025-12-09 17:55:26', 474.98, 192.66, 0, 86.42, 67.31, 'Paid', 'Delivered', 'QiCard', 4, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(34, 7, 0, 4, '9937', 'RC', 3, 45.43, '2026-02-11 18:03:09', '2026-01-20 17:21:05', 295.04, 401.47, 0, 77.74, 31.84, 'Paid', 'Confirm', 'Stripe', 81, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(35, 8, 0, 4, '8376', 'RC', 26, 42.9, '2026-08-31 02:47:53', '2025-12-06 09:56:36', 182.55, 276.29, 0, 57.97, 36.95, 'Paid', 'Delivered', 'PayStack', 31, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(36, 11, 0, 6, '6457', 'RC', 44, 42.28, '2025-12-31 13:33:55', '2026-09-15 09:00:06', 65.86, 410.79, 0, 39.18, 24.63, 'Paid', 'Cancelled', 'Rocket', 98, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(37, 12, 0, 2, '3503', 'RC', 40, 32.28, '2026-06-11 15:32:10', '2025-12-03 06:14:15', 191.49, 142.16, 0, 42.97, 13.07, 'Paid', 'Pickup', 'cashFree', 112, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(38, 11, 0, 10, '5457', 'RC', 36, 58.97, '2025-11-06 22:10:26', '2025-12-16 00:54:14', 440.62, 134.15, 0, 72.63, 58.11, 'Pending', 'Delivered', 'Razorpay', 66, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(39, 6, 0, 9, '9545', 'RC', 23, 64.41, '2026-10-01 11:00:15', '2025-10-18 23:47:57', 393.52, 391.27, 0, 38.62, 76.13, 'Paid', 'Delivered', 'PayTabs', 90, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(40, 12, 0, 11, '5731', 'RC', 32, 17.29, '2026-02-27 02:03:00', '2025-11-28 06:14:32', 85.13, 50.09, 0, 73.02, 56.56, 'Pending', 'Confirm', 'Amarpay', 75, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(41, 8, 0, 9, '8558', 'RC', 2, 52.65, '2025-11-09 14:13:01', '2026-07-24 13:41:25', 460.36, 402.01, 0, 66.21, 50.22, 'Paid', 'Delivered', 'Stripe', 105, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(42, 12, 0, 11, '3869', 'RC', 30, 35.63, '2026-04-02 22:56:03', '2026-08-24 20:47:51', 382.9, 97.23, 0, 14.44, 21.15, 'Pending', 'On The Way', 'Cash Payment', 12, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(43, 5, 0, 5, '7705', 'RC', 5, 92.91, '2026-01-23 23:08:47', '2026-08-17 23:28:10', 200.61, 235.14, 0, 55.93, 58.71, 'Paid', 'On The Way', 'PayPal', 31, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(44, 4, 0, 5, '3097', 'RC', 27, 26.51, '2026-09-18 21:26:05', '2026-04-25 06:27:37', 443.87, 200.62, 0, 34.95, 99.25, 'Pending', 'Cancelled', 'Cash Payment', 68, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(45, 1, 0, 11, '5368', 'RC', 10, 47.28, '2026-02-04 15:05:19', '2026-05-01 07:40:23', 72.83, 438.15, 0, 12.1, 11.47, 'Paid', 'Delivered', 'Online Payment', 34, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(46, 10, 0, 7, '6869', 'RC', 46, 97.17, '2026-04-11 22:49:07', '2026-03-28 01:24:25', 182.53, 337.5, 0, 80.88, 59.32, 'Pending', 'Confirm', 'Bkash', 107, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(47, 7, 0, 4, '2264', 'RC', 27, 11.97, '2026-06-04 03:42:00', '2025-12-04 17:24:11', 421.42, 414.82, 0, 40.3, 69.58, 'Pending', 'Cancelled', 'cashFree', 81, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(48, 12, 0, 8, '5709', 'RC', 27, 39.69, '2026-06-05 13:49:14', '2026-06-06 07:03:52', 409.83, 259.96, 0, 11.94, 62.51, 'Paid', 'Confirm', 'cashFree', 4, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(49, 6, 0, 5, '1819', 'RC', 30, 34.41, '2026-09-30 02:51:32', '2025-11-25 03:49:36', 322.92, 272.85, 0, 67.1, 22.19, 'Paid', 'On The Way', 'Stripe', 10, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(50, 4, 0, 10, '5210', 'RC', 13, 21.84, '2025-12-18 17:51:23', '2026-04-10 21:49:27', 264.14, 53.32, 0, 58.96, 58.58, 'Pending', 'On The Way', 'Rocket', 64, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(51, 5, 0, 11, '3731', 'RC', 33, 53.2, '2026-07-20 18:52:38', '2025-10-27 09:12:04', 396.39, 358.88, 0, 48.29, 73.62, 'Paid', 'Delivered', 'Razorpay', 40, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(52, 6, 0, 9, '9898', 'RC', 38, 31.34, '2026-01-20 09:07:28', '2026-02-28 03:55:32', 258.62, 52.58, 0, 14.68, 51.4, 'Paid', 'Processing', 'PayTabs', 103, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(53, 4, 0, 2, '1277', 'RC', 16, 94.32, '2026-08-24 06:53:36', '2026-05-11 13:57:04', 426.96, 293.33, 0, 17.63, 27.54, 'Pending', 'Processing', 'Stripe', 100, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(54, 4, 0, 2, '2716', 'RC', 3, 58.64, '2026-05-12 19:32:47', '2025-11-25 02:02:26', 158.9, 449.57, 0, 83.46, 50.64, 'Paid', 'Pickup', 'SslCommerz', 109, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(55, 3, 0, 2, '1062', 'RC', 41, 56.3, '2026-09-04 09:51:05', '2026-07-06 06:03:19', 89.88, 131.49, 0, 86.66, 32.06, 'Paid', 'On The Way', 'Amarpay', 31, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(56, 8, 0, 7, '5472', 'RC', 8, 71.52, '2026-09-20 02:05:03', '2026-08-02 07:31:53', 443.37, 324.94, 0, 17.63, 86.28, 'Pending', 'Confirm', 'QiCard', 61, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(57, 4, 0, 1, '9694', 'RC', 48, 52.13, '2026-08-30 16:45:51', '2025-11-07 04:32:39', 273.53, 301.07, 0, 12.65, 36.13, 'Pending', 'On The Way', 'Razorpay', 84, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(58, 7, 0, 2, '1210', 'RC', 7, 10.7, '2026-06-27 20:15:43', '2026-06-11 12:30:38', 135.19, 71.58, 0, 78, 60.58, 'Paid', 'Cancelled', 'Amarpay', 116, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(59, 8, 0, 8, '1693', 'RC', 32, 47.57, '2026-05-20 09:27:42', '2025-11-15 03:01:48', 237.08, 256.74, 0, 91.22, 24.96, 'Pending', 'On The Way', 'Stripe', 121, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(60, 4, 0, 10, '9519', 'RC', 46, 88.73, '2026-04-21 06:53:55', '2026-06-17 05:36:00', 74.69, 359.33, 0, 82.34, 30.71, 'Paid', 'On The Way', 'Bkash', 16, NULL, NULL, NULL, 0, '2026-10-13 10:34:56', '2026-10-13 10:34:56', NULL),
(61, 7, 0, 3, '723', 'RC', 6, 16.2, '2026-07-27 12:01:24', '2026-02-01 07:22:49', 297.62, 140.99, 0, 20.72, 61.08, 'Paid', 'Pending', 'PayTabs', 54, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(62, 8, 0, 8, '7914', 'RC', 53, 89.13, '2025-11-25 15:37:10', '2025-12-01 18:43:00', 417.33, 318.45, 0, 87.66, 74.2, 'Paid', 'Cancelled', 'Razorpay', 64, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(63, 11, 0, 10, '5363', 'RC', 15, 13.21, '2026-10-06 16:31:22', '2026-01-05 14:41:42', 346.26, 477.71, 0, 24.84, 72, 'Paid', 'Pending', 'SslCommerz', 42, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(64, 4, 0, 6, '2542', 'RC', 30, 38.06, '2026-09-29 09:58:41', '2026-04-21 10:55:15', 100.32, 458.03, 0, 82.61, 49.36, 'Paid', 'Processing', 'Cash Payment', 8, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(65, 2, 0, 6, '4685', 'RC', 52, 38.63, '2026-06-14 18:50:01', '2026-09-20 07:51:56', 219.13, 291.77, 0, 55.2, 65.69, 'Paid', 'Pending', 'Razorpay', 38, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(66, 2, 0, 8, '2596', 'RC', 19, 27.55, '2026-09-15 22:58:44', '2026-09-21 11:48:56', 302.19, 394.31, 0, 63.71, 82.84, 'Paid', 'Cancelled', 'QiCard', 89, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(67, 12, 0, 6, '850', 'RC', 37, 76.35, '2026-02-21 09:25:28', '2026-05-19 02:54:37', 440.14, 348.35, 0, 75.57, 93.37, 'Paid', 'Cancelled', 'Nagad', 63, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(68, 12, 0, 4, '2909', 'RC', 21, 78.82, '2026-04-12 00:15:51', '2026-09-08 05:01:58', 489.26, 496.03, 0, 14.98, 57.82, 'Paid', 'On The Way', 'Rocket', 122, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(69, 5, 0, 9, '6693', 'RC', 1, 35.02, '2026-06-03 05:44:09', '2026-01-13 12:37:12', 494.19, 484.95, 0, 87.56, 91.91, 'Pending', 'On The Way', 'Stripe', 5, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(70, 11, 0, 1, '8191', 'RC', 13, 10.89, '2026-07-13 18:18:22', '2026-04-11 18:38:51', 119.44, 417.99, 0, 16.8, 53.86, 'Paid', 'Delivered', 'Stripe', 46, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(71, 4, 0, 9, '2422', 'RC', 39, 81.91, '2026-08-17 04:33:03', '2025-11-12 19:52:50', 97.85, 297.24, 0, 99.5, 20.54, 'Pending', 'On The Way', 'PayPal', 71, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(72, 8, 0, 7, '8372', 'RC', 32, 75.94, '2026-01-17 10:20:58', '2026-03-02 01:41:23', 294.04, 499.53, 0, 34.39, 11.96, 'Pending', 'On The Way', 'Rocket', 83, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(73, 12, 0, 6, '2400', 'RC', 6, 44.3, '2026-03-13 14:46:13', '2026-04-15 18:52:27', 308.97, 334.81, 0, 22.23, 18.55, 'Paid', 'Cancelled', 'Cash Payment', 98, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(74, 7, 0, 9, '7974', 'RC', 23, 94.64, '2026-01-12 08:42:13', '2026-05-26 06:13:26', 190.37, 270.55, 0, 57.1, 55.98, 'Paid', 'Cancelled', 'Nagad', 38, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(75, 7, 0, 10, '9132', 'RC', 34, 95.17, '2025-12-27 18:16:29', '2026-02-10 02:23:30', 129.34, 331, 0, 50.39, 42.64, 'Paid', 'Processing', 'Cash Payment', 4, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(76, 12, 0, 6, '7608', 'RC', 32, 85.33, '2025-10-17 12:07:33', '2026-07-01 04:21:22', 136.41, 492.44, 0, 88.15, 39.81, 'Pending', 'Cancelled', 'cashFree', 120, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(77, 4, 0, 11, '267', 'RC', 48, 64.18, '2025-11-22 12:08:18', '2026-02-25 07:35:59', 343.72, 487.04, 0, 21.47, 67.27, 'Paid', 'Pickup', 'Cash Payment', 115, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(78, 12, 0, 1, '9427', 'RC', 16, 70.95, '2025-11-09 18:14:16', '2026-01-19 04:19:36', 262.18, 253.35, 0, 70.56, 68.09, 'Paid', 'Pickup', 'PayStack', 115, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(79, 8, 0, 10, '7220', 'RC', 38, 93.62, '2026-08-09 19:32:23', '2025-11-04 21:49:41', 300.14, 327.81, 0, 24.16, 89.93, 'Pending', 'Cancelled', 'PayU', 85, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(80, 11, 0, 4, '4657', 'RC', 23, 45.22, '2026-08-19 15:05:28', '2026-06-14 00:39:36', 102.04, 113.83, 0, 91.25, 37.89, 'Paid', 'Pickup', 'JazzCash', 42, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(81, 1, 0, 2, '2923', 'RC', 18, 42.31, '2026-09-04 06:58:36', '2026-04-06 12:29:09', 349.57, 345.71, 0, 95.4, 15.87, 'Pending', 'Pickup', 'Online Payment', 89, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(82, 5, 0, 4, '1903', 'RC', 41, 58.87, '2026-01-05 18:26:35', '2026-05-18 19:22:11', 293.9, 300.99, 0, 21.54, 23.99, 'Pending', 'Delivered', 'Rocket', 76, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(83, 8, 0, 10, '3760', 'RC', 29, 92.13, '2026-07-25 22:47:13', '2026-04-25 15:17:37', 126.57, 432.8, 0, 14.22, 61.86, 'Paid', 'Pickup', 'cashFree', 122, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(84, 10, 0, 7, '3381', 'RC', 42, 77.17, '2026-06-18 08:17:52', '2026-07-05 01:36:18', 398.01, 94.65, 0, 78.3, 81.35, 'Paid', 'Cancelled', 'Razorpay', 18, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(85, 2, 0, 2, '7676', 'RC', 18, 98.8, '2026-09-15 23:13:54', '2026-04-20 12:10:30', 152.93, 358.79, 0, 14.87, 20.06, 'Paid', 'Pending', 'Amarpay', 75, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(86, 3, 0, 6, '1402', 'RC', 37, 37.44, '2026-02-02 15:54:45', '2025-12-29 02:27:47', 207.45, 426, 0, 79.33, 64.61, 'Pending', 'Pending', 'Nagad', 55, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(87, 4, 0, 2, '1904', 'RC', 36, 31.42, '2026-03-05 07:56:08', '2026-07-07 22:27:15', 180.63, 479.23, 0, 16.75, 68.37, 'Paid', 'Cancelled', 'Razorpay', 115, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(88, 3, 0, 10, '8994', 'RC', 56, 56.94, '2026-07-31 17:21:12', '2026-06-08 01:53:51', 476.7, 229.97, 0, 91.3, 92.11, 'Pending', 'Delivered', 'Amarpay', 112, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(89, 11, 0, 6, '5977', 'RC', 23, 10.03, '2025-12-23 17:30:46', '2026-07-29 14:16:41', 181.38, 141.54, 0, 71.83, 41.29, 'Pending', 'Processing', 'PayStack', 44, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(90, 7, 0, 2, '8396', 'RC', 53, 80.16, '2026-10-03 03:59:10', '2026-10-06 06:52:03', 489.53, 302.06, 0, 70.54, 95.57, 'Pending', 'On The Way', 'Bkash', 35, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(91, 12, 0, 9, '6284', 'RC', 37, 94.87, '2026-01-06 14:34:05', '2026-02-07 21:38:51', 413.63, 443.23, 0, 99.49, 60.93, 'Pending', 'On The Way', 'PayTabs', 1, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(92, 2, 0, 7, '5850', 'RC', 22, 69.36, '2026-10-04 17:33:37', '2026-03-27 12:30:17', 344.64, 51.03, 0, 89.51, 63.93, 'Paid', 'Cancelled', 'cashFree', 107, NULL, NULL, NULL, 0, '2026-10-13 10:34:57', '2026-10-13 10:34:57', NULL),
(93, 1, 0, 1, '000093', 'RC', NULL, 0, NULL, NULL, 188.41, 97.41, 0, 0, 91, 'Pending', 'Pending', 'Cash Payment', 119, NULL, NULL, NULL, 0, '2026-10-14 05:49:03', '2026-10-14 05:49:03', 'New Duncan');

-- --------------------------------------------------------

--
-- Table structure for table `order_payments`
--

CREATE TABLE `order_payments` (
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `order_payments`
--

INSERT INTO `order_payments` (`order_id`, `payment_id`) VALUES
(12, 1),
(93, 2);

-- --------------------------------------------------------

--
-- Table structure for table `order_products`
--

CREATE TABLE `order_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `color` varchar(255) DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `buying_price` double DEFAULT 0,
  `sku` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `order_products`
--

INSERT INTO `order_products` (`id`, `order_id`, `product_id`, `quantity`, `color`, `size`, `unit`, `price`, `buying_price`, `sku`, `created_at`, `updated_at`) VALUES
(1, 1, 100, 3, 'Pink', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(2, 1, 133, 2, 'Green', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(3, 1, 147, 2, 'Pink', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(4, 1, 30, 2, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(5, 1, 124, 2, 'Orange', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(6, 1, 46, 1, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(7, 2, 150, 2, 'Purple', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(8, 2, 97, 1, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(9, 2, 50, 1, 'White', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(10, 2, 20, 1, 'Multicolour', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(11, 3, 8, 1, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(12, 3, 136, 3, 'Grey', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(13, 3, 35, 2, 'Green', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(14, 3, 15, 1, 'Blue', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(15, 3, 75, 3, 'Pink', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(16, 4, 119, 1, 'Purple', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(17, 4, 96, 2, 'Brown', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(18, 5, 61, 1, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(19, 5, 59, 2, 'Pink', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(20, 5, 125, 1, 'Pink', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(21, 5, 11, 2, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(22, 6, 48, 2, 'Orange', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(23, 6, 105, 2, 'Red', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(24, 6, 11, 3, 'Brown', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(25, 6, 23, 1, 'Purple', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(26, 6, 27, 2, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(27, 7, 5, 2, 'Green', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(28, 7, 52, 2, 'White', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(29, 7, 140, 3, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(30, 7, 111, 1, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(31, 7, 102, 2, 'Pink', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(32, 7, 104, 3, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(33, 8, 86, 3, 'Green', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(34, 8, 22, 1, 'Green', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(35, 8, 94, 1, 'White', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(36, 8, 129, 2, 'Pink', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(37, 8, 17, 1, 'Orange', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(38, 9, 31, 3, 'Grey', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(39, 9, 122, 1, 'Green', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(40, 9, 108, 2, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(41, 9, 142, 3, 'Purple', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(42, 9, 131, 1, 'Red', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(43, 10, 83, 1, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(44, 10, 137, 1, 'Black', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(45, 10, 33, 2, 'Brown', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(46, 10, 120, 1, 'Purple', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(47, 10, 21, 3, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(48, 11, 138, 1, 'Green', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(49, 11, 38, 2, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(50, 11, 43, 1, 'Green', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(51, 12, 45, 2, 'Yellow', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(52, 12, 132, 2, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(53, 12, 123, 2, 'Orange', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(54, 12, 36, 3, 'Multicolour', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(55, 13, 22, 1, 'White', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(56, 13, 87, 2, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(57, 13, 61, 2, 'Orange', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(58, 13, 81, 2, 'Pink', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(59, 13, 150, 1, 'Blue', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(60, 14, 146, 1, 'Blue', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(61, 14, 75, 1, 'Brown', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(62, 15, 119, 2, 'Multicolour', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(63, 15, 59, 1, 'Yellow', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(64, 16, 36, 2, 'Multicolour', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(65, 16, 114, 1, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(66, 16, 133, 1, 'Blue', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(67, 17, 22, 3, 'Red', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(68, 17, 130, 2, 'Yellow', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(69, 17, 129, 2, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(70, 17, 121, 3, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(71, 18, 29, 3, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(72, 18, 71, 2, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(73, 18, 101, 3, 'Purple', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(74, 19, 62, 2, 'Pink', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(75, 19, 50, 2, 'Yellow', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(76, 19, 70, 2, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(77, 19, 76, 2, 'Blue', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(78, 19, 8, 1, 'Blue', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(79, 20, 91, 2, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(80, 20, 141, 1, 'Brown', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(81, 21, 48, 2, 'Blue', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(82, 21, 108, 1, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(83, 21, 43, 3, 'Blue', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(84, 21, 86, 2, 'Pink', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(85, 21, 100, 2, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(86, 21, 52, 1, 'Orange', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(87, 22, 127, 1, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(88, 22, 114, 3, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(89, 22, 132, 1, 'Pink', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(90, 23, 31, 3, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(91, 23, 36, 3, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(92, 23, 101, 2, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(93, 23, 76, 1, 'Orange', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(94, 23, 52, 3, 'Red', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(95, 23, 143, 1, 'White', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(96, 24, 36, 3, 'Black', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(97, 24, 115, 3, 'Orange', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(98, 24, 132, 1, 'Orange', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(99, 24, 64, 1, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(100, 25, 23, 2, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(101, 25, 86, 3, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(102, 25, 85, 2, 'Green', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(103, 25, 109, 1, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(104, 25, 132, 2, 'Grey', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(105, 25, 145, 1, 'Blue', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(106, 26, 9, 3, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(107, 26, 129, 3, 'Green', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(108, 26, 124, 2, 'Yellow', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(109, 26, 87, 1, 'Grey', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(110, 26, 149, 2, 'Green', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(111, 27, 134, 2, 'Brown', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(112, 27, 8, 1, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(113, 27, 140, 1, 'Red', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(114, 27, 76, 3, 'Brown', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(115, 28, 109, 2, 'Brown', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(116, 28, 142, 3, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(117, 28, 129, 3, 'Green', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(118, 28, 77, 2, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(119, 29, 18, 3, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(120, 29, 71, 1, 'Pink', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(121, 29, 113, 3, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(122, 30, 81, 1, 'Grey', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(123, 30, 92, 1, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(124, 31, 6, 3, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(125, 31, 12, 1, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(126, 31, 38, 1, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(127, 31, 101, 2, 'White', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(128, 31, 40, 3, 'Yellow', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(129, 31, 92, 2, 'White', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(130, 32, 14, 1, 'Orange', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(131, 32, 17, 2, 'Orange', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(132, 32, 113, 2, 'Orange', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(133, 32, 98, 3, 'Black', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(134, 32, 12, 1, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(135, 33, 66, 3, 'Green', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(136, 33, 106, 2, 'Multicolour', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(137, 33, 94, 3, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(138, 33, 75, 3, 'Multicolour', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(139, 34, 103, 3, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(140, 34, 18, 3, 'White', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(141, 34, 71, 1, 'Red', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(142, 34, 72, 3, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(143, 34, 36, 3, 'Grey', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(144, 35, 53, 3, 'Blue', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(145, 35, 131, 2, 'Blue', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(146, 35, 107, 2, 'Black', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(147, 35, 147, 3, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(148, 35, 83, 2, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(149, 36, 9, 3, 'Yellow', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(150, 36, 89, 1, 'Purple', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(151, 36, 86, 1, 'Pink', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(152, 37, 112, 3, 'Grey', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(153, 37, 129, 2, 'Blue', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(154, 37, 5, 3, 'Yellow', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(155, 37, 87, 2, 'Brown', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(156, 38, 13, 3, 'Green', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(157, 38, 71, 2, 'Multicolour', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(158, 39, 149, 3, 'Green', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(159, 39, 9, 2, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(160, 39, 39, 2, 'Pink', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(161, 39, 127, 2, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(162, 40, 5, 3, 'Pink', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(163, 40, 24, 3, 'Grey', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(164, 40, 75, 3, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(165, 40, 130, 2, 'Black', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(166, 40, 136, 3, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(167, 41, 63, 3, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(168, 41, 25, 2, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(169, 41, 6, 1, 'Green', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(170, 42, 140, 1, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(171, 42, 9, 3, 'Blue', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(172, 43, 142, 3, 'Blue', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(173, 43, 2, 2, 'Blue', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(174, 43, 37, 2, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(175, 43, 113, 2, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(176, 43, 18, 2, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(177, 43, 74, 2, 'Grey', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(178, 44, 85, 2, 'Green', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(179, 44, 140, 2, 'Yellow', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(180, 44, 126, 1, 'Black', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(181, 44, 67, 3, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(182, 44, 3, 3, 'Pink', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(183, 44, 86, 3, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(184, 45, 42, 1, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(185, 45, 138, 1, 'Pink', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(186, 45, 11, 3, 'Orange', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(187, 46, 84, 1, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(188, 46, 41, 3, 'Yellow', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(189, 46, 70, 1, 'Brown', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(190, 46, 143, 3, 'Purple', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(191, 46, 113, 2, 'Orange', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(192, 47, 117, 1, 'Black', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(193, 47, 128, 1, 'Red', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(194, 48, 33, 2, 'Multicolour', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(195, 48, 6, 1, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(196, 48, 21, 2, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(197, 48, 150, 2, 'Pink', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(198, 49, 110, 2, 'Orange', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(199, 49, 52, 2, 'Black', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(200, 49, 103, 2, 'Green', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(201, 49, 67, 3, 'Purple', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(202, 49, 112, 3, 'Multicolour', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(203, 49, 65, 1, 'Black', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(204, 50, 41, 3, 'Blue', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(205, 50, 10, 3, 'Brown', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(206, 50, 90, 1, 'Pink', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(207, 50, 118, 1, 'Red', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(208, 50, 102, 1, 'Blue', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(209, 50, 129, 3, 'Green', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(210, 51, 146, 1, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(211, 51, 82, 1, 'Brown', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(212, 52, 83, 1, 'Orange', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(213, 52, 102, 3, 'Green', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(214, 52, 143, 1, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(215, 53, 6, 2, 'Purple', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(216, 53, 21, 2, 'Orange', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(217, 53, 50, 1, 'Grey', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(218, 54, 93, 2, 'Yellow', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(219, 54, 29, 2, 'Grey', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(220, 54, 122, 1, 'Green', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(221, 55, 68, 2, 'Green', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(222, 55, 62, 3, 'Grey', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(223, 55, 61, 1, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(224, 55, 129, 2, 'Pink', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(225, 56, 128, 2, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(226, 56, 53, 2, 'Yellow', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(227, 56, 36, 2, 'Brown', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(228, 56, 60, 1, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(229, 56, 9, 3, 'Orange', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(230, 57, 120, 2, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(231, 57, 10, 2, 'Pink', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(232, 57, 67, 2, 'Black', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(233, 58, 28, 3, 'Blue', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(234, 58, 22, 3, 'Purple', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(235, 59, 10, 2, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(236, 59, 40, 1, 'Black', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(237, 60, 36, 2, 'Brown', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(238, 60, 89, 1, 'Pink', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(239, 60, 52, 1, 'Black', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(240, 60, 149, 1, 'Black', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(241, 61, 96, 2, 'Brown', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(242, 61, 16, 3, 'Blue', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(243, 61, 112, 1, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(244, 62, 91, 1, 'Red', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(245, 62, 4, 3, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(246, 62, 133, 2, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(247, 62, 46, 2, 'Purple', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(248, 62, 64, 3, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(249, 62, 53, 3, 'Purple', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(250, 63, 146, 2, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(251, 63, 125, 3, 'Yellow', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(252, 63, 9, 2, 'Multicolour', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(253, 63, 68, 2, 'Blue', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(254, 63, 115, 2, 'Blue', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(255, 63, 137, 2, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(256, 64, 90, 1, 'Orange', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(257, 64, 121, 1, 'Multicolour', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(258, 64, 70, 2, 'Brown', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(259, 64, 99, 2, 'Brown', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(260, 64, 98, 3, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(261, 64, 119, 2, 'Pink', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(262, 65, 49, 3, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(263, 65, 93, 3, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(264, 65, 97, 1, 'Pink', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(265, 65, 54, 1, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(266, 66, 128, 1, 'Multicolour', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(267, 66, 99, 2, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(268, 66, 21, 2, 'Brown', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(269, 67, 28, 3, 'Blue', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(270, 67, 141, 3, 'White', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(271, 67, 137, 3, 'White', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(272, 67, 98, 3, 'Orange', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(273, 67, 37, 1, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(274, 67, 53, 3, 'Grey', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(275, 68, 38, 2, 'Green', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(276, 68, 137, 3, 'Grey', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(277, 68, 42, 1, 'Multicolour', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(278, 68, 139, 1, 'Brown', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(279, 68, 131, 2, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(280, 68, 111, 1, 'White', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(281, 69, 17, 2, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(282, 69, 108, 1, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(283, 69, 44, 2, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(284, 69, 46, 1, 'Multicolour', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(285, 69, 147, 2, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(286, 69, 107, 2, 'Green', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(287, 70, 21, 2, 'Grey', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(288, 70, 135, 2, 'Black', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(289, 71, 96, 1, 'Brown', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(290, 71, 44, 1, 'Black', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(291, 71, 100, 3, 'Black', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(292, 72, 75, 3, 'Yellow', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(293, 72, 42, 3, 'Green', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(294, 72, 79, 1, 'Purple', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(295, 73, 48, 3, 'Blue', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(296, 73, 89, 1, 'Purple', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(297, 73, 40, 2, 'Brown', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(298, 73, 18, 2, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(299, 73, 120, 1, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(300, 74, 120, 2, 'Brown', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(301, 74, 139, 3, 'Brown', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(302, 74, 12, 3, 'Red', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(303, 74, 108, 3, 'Blue', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(304, 74, 18, 1, 'Purple', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(305, 75, 80, 2, 'Purple', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(306, 75, 39, 1, 'Multicolour', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(307, 75, 79, 1, 'White', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(308, 76, 67, 3, 'Red', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(309, 76, 59, 1, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(310, 76, 113, 1, 'Purple', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(311, 76, 4, 3, 'Orange', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(312, 76, 144, 3, 'Pink', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(313, 76, 15, 3, 'Yellow', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(314, 77, 58, 2, 'Brown', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(315, 77, 68, 3, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(316, 77, 48, 3, 'Purple', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(317, 77, 132, 3, 'Green', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(318, 78, 42, 2, 'Multicolour', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(319, 78, 84, 3, 'Purple', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(320, 78, 79, 1, 'White', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(321, 79, 101, 2, 'Blue', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(322, 79, 117, 3, 'Brown', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(323, 79, 71, 1, 'Green', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(324, 80, 89, 2, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(325, 80, 105, 3, 'Orange', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(326, 80, 94, 3, 'Yellow', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(327, 81, 71, 3, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(328, 81, 99, 1, 'Black', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(329, 81, 33, 3, 'Red', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(330, 81, 100, 3, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(331, 82, 51, 3, 'Purple', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(332, 82, 82, 3, 'Grey', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(333, 82, 96, 2, 'Grey', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(334, 83, 19, 2, 'Purple', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(335, 83, 145, 1, 'Red', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(336, 83, 90, 3, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(337, 84, 111, 3, 'Multicolour', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(338, 84, 104, 3, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(339, 85, 15, 1, 'Black', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(340, 85, 82, 3, 'Orange', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(341, 85, 45, 1, 'Blue', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(342, 85, 133, 1, 'Yellow', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(343, 85, 105, 2, 'Red', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(344, 86, 74, 3, 'Black', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(345, 86, 138, 3, 'Brown', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(346, 86, 90, 1, 'Orange', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(347, 86, 128, 1, 'Purple', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(348, 87, 64, 1, 'Black', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(349, 87, 43, 3, 'Grey', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(350, 88, 78, 3, 'Pink', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(351, 88, 91, 2, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(352, 89, 72, 1, 'Brown', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(353, 89, 103, 3, 'Yellow', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(354, 89, 139, 2, 'White', 'M', NULL, NULL, 0, NULL, NULL, NULL),
(355, 90, 81, 2, 'Orange', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(356, 90, 65, 1, 'Grey', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(357, 90, 116, 2, 'Orange', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(358, 90, 135, 1, 'White', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(359, 90, 16, 1, 'Purple', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(360, 91, 118, 3, 'Blue', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(361, 91, 72, 2, 'White', 'XXL', NULL, NULL, 0, NULL, NULL, NULL),
(362, 91, 37, 1, 'Yellow', 'S', NULL, NULL, 0, NULL, NULL, NULL),
(363, 91, 134, 3, 'Multicolour', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(364, 91, 74, 2, 'White', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(365, 91, 91, 2, 'Grey', 'L', NULL, NULL, 0, NULL, NULL, NULL),
(366, 92, 78, 2, 'Green', 'XXXL', NULL, NULL, 0, NULL, NULL, NULL),
(367, 92, 11, 3, 'Yellow', 'XL', NULL, NULL, 0, NULL, NULL, NULL),
(368, 93, 111, 1, 'Green', 'S', 'bottle', 97.41, 0, NULL, '2026-10-14 05:49:04', '2026-10-14 05:49:04');

-- --------------------------------------------------------

--
-- Table structure for table `order_vat_taxes`
--

CREATE TABLE `order_vat_taxes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `percentage` double NOT NULL DEFAULT 0,
  `amount` double NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `title_ar` varchar(255) DEFAULT NULL,
  `title_bn` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `description_ar` longtext DEFAULT NULL,
  `description_bn` longtext DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_editable` tinyint(1) NOT NULL DEFAULT 1,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `title_ar`, `title_bn`, `slug`, `url`, `description`, `description_ar`, `description_bn`, `is_active`, `is_editable`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'Products', 'পণ্যসমূহ', NULL, 'products', 'products', NULL, NULL, NULL, 1, 0, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(2, 'Shops', 'দোকানসমূহ', NULL, 'shops', 'shops', NULL, NULL, NULL, 1, 0, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(3, 'Most Popular', 'জনপ্রিয় পণ্য', NULL, 'most-popular', 'most-popular', NULL, NULL, NULL, 1, 0, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(4, 'Digital Products', 'ডিজিটাল সামগ্রী', NULL, 'digital-products', 'digital-products', NULL, NULL, NULL, 1, 0, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(5, 'Best Deal', 'সেরা অফার', NULL, 'best-deal', 'best-deal', NULL, NULL, NULL, 1, 0, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(6, 'Contact', 'যোগাযোগ', NULL, 'contact-us', 'contact-us', NULL, NULL, NULL, 1, 0, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(7, 'Blogs', 'ব্লগ ও খবর', NULL, 'blogs', 'blogs', NULL, NULL, NULL, 1, 0, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(8, 'About Us', 'আমাদের সম্পর্কে', NULL, 'about-us', 'about-us', '<h2>About Us</h2><p>Welcome to our online marketplace, your premier destination for quality lifestyle, electronics, fashion, and everyday essentials.</p><p>Founded with a vision to redefine online shopping, our mission is to empower sellers and deliver authentic, top-tier products to customers with unrivaled speed, reliability, and service.</p><h3>Why Shop With Us?</h3><ul><li><strong>Authentic Products:</strong> 100% genuine items directly sourced from verified brands and trusted merchants.</li><li><strong>Secure Checkout:</strong> Industry-standard payment gateways ensuring effortless and safe transactions.</li><li><strong>Dedicated Support:</strong> Friendly 24/7 customer assistance ready to answer your inquiries.</li></ul>', '<h2>আমাদের সম্পর্কে</h2><p>আমাদের অনলাইন শপিং প্ল্যাটফর্মে আপনাকে স্বাগতম। গুণগত মানসম্পন্ন গ্যাজেট, ফ্যাশন এবং দৈনন্দিন প্রয়োজনীয় পণ্যের বিশ্বস্ত গন্তব্য।</p><p>গ্রাহকদের জন্য একটি নির্ভরযোগ্য, সহজ এবং চমৎকার শপিং অভিজ্ঞতা গড়ে তোলাই আমাদের মূল লক্ষ্য। আমরা সরাসরি ভেরিফায়েড বিক্রেতা ও ব্র্যান্ডের থেকে আসল পণ্য সরবরাহ নিশ্চিত করি।</p><h3>আমাদের বিশেষত্ব:</h3><ul><li><strong>১০০% আসল পণ্য:</strong> শীর্ষস্থানীয় ব্র্যান্ড ও বিশ্বস্ত বিক্রেতাদের থেকে সংগৃহীত।</li><li><strong>নিরাপদ লেনদেন:</strong> আধুনিক ও সুরক্ষিত পেমেন্ট গেটওয়ের মাধ্যমে সহজ কেনাকাটা।</li><li><strong>সার্বক্ষণিক সহায়তা:</strong> আপনার যেকোনো প্রয়োজনে আমাদের কাস্টমার কেয়ার টিম সর্বদা প্রস্তুত।</li></ul>', NULL, 1, 1, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(9, 'Privacy Policy', 'গোপনীয়তা নীতি', NULL, 'privacy-policy', 'privacy-policy', '<h2>Privacy Policy</h2><p>We value your privacy and are committed to protecting your personal data. This Privacy Policy describes how we collect, use, and safeguard information when you use our e-commerce platform.</p><h3>1. Information We Collect</h3><p>We collect information you provide directly to us when creating an account, placing an order, or contacting customer support. This includes your name, email address, phone number, shipping address, and payment confirmation details.</p><h3>2. How We Use Your Information</h3><p>Your information is used solely to process transactions, deliver orders, send order notifications, prevent fraudulent activities, and improve your overall shopping experience.</p><h3>3. Data Protection & Security</h3><p>We implement industry-standard encryption and security protocols to ensure that your personal credentials and order history remain strictly confidential.</p><h3>4. Contact Us</h3><p>If you have any questions regarding your personal information, please reach out to our support team.</p>', '<h2>গোপনীয়তা নীতি</h2><p>আমরা আপনার তথ্যের গোপনীয়তাকে সর্বোচ্চ গুরুত্ব দিয়ে থাকি। এই গোপনীয়তা নীতিমালায় উল্লেখ করা হয়েছে যে আমাদের প্ল্যাটফর্ম ব্যবহার করার সময় আমরা কীভাবে আপনার তথ্য সংগ্রহ, সংরক্ষণ ও সুরক্ষিত রাখি।</p><h3>১. সংগৃহীত তথ্য</h3><p>অ্যাকাউন্ট তৈরি, অর্ডার প্রদান বা কাস্টমার সাপোর্টে যোগাযোগের সময় আপনার নাম, ইমেইল, মোবাইল নম্বর এবং ডেলিভারির ঠিকানা সংগ্রহ করা হয়।</p><h3>২. তথ্যের ব্যবহার</h3><p>আপনার সংগৃহীত তথ্য কেবল অর্ডার প্রক্রিয়াকরণ, দ্রুত ডেলিভারি নিশ্চিতকরণ এবং মানসম্পন্ন সেবা প্রদানের কাজে ব্যবহার করা হয়।</p><h3>৩. তথ্য নিরাপত্তা</h3><p>আপনার ব্যক্তিগত তথ্য এবং লেনদেনের নিরাপত্তা নিশ্চিত করতে আমরা আধুনিক এনক্রিপশন ও তথ্য সুরক্ষা ব্যবস্থা মেনে চলি।</p><h3>৪. যোগাযোগ</h3><p>গোপনীয়তা নীতিমালা সংক্রান্ত যেকোনো জিজ্ঞাসা বা প্রশ্নের জন্য আমাদের সাপোর্ট সেন্টারে যোগাযোগ করুন।</p>', NULL, 1, 1, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(10, 'Terms of Service', 'ব্যবহারের শর্তাবলী', NULL, 'terms-and-conditions', 'terms-and-conditions', '<h2>Terms of Service</h2><p>Welcome to our platform. By accessing or using our services, you agree to comply with and be bound by the following terms and conditions.</p><h3>1. Account Responsibilities</h3><p>Users are responsible for maintaining the confidentiality of their account credentials and for all activities that occur under their account.</p><h3>2. Products and Pricing</h3><p>All product descriptions, pricing, and availability are subject to change without prior notice. We make every effort to display accurate product details and images.</p><h3>3. Orders & Cancellation</h3><p>We reserve the right to refuse or cancel any order for reasons such as product unavailability, pricing errors, or suspected unauthorized or illegal transactions.</p><h3>4. Governing Law</h3><p>These terms and conditions are governed by and construed in accordance with applicable commercial and e-commerce laws.</p>', '<h2>ব্যবহারের শর্তাবলী</h2><p>আমাদের প্ল্যাটফর্মে আপনাকে স্বাগতম। আমাদের পরিষেবাগুলো ব্যবহারের মাধ্যমে আপনি নিচের শর্তাবলীর প্রতি সম্মতি প্রকাশ করছেন।</p><h3>১. অ্যাকাউন্টের দায়িত্ব</h3><p>আপনার অ্যাকাউন্টের পাসওয়ার্ড এবং তথ্যের নিরাপত্তা বজায় রাখা আপনার দায়িত্ব। কোনো অননুমোদিত ব্যবহারের ক্ষেত্রে অবিলম্বে আমাদের জানান।</p><h3>২. পণ্য এবং মূল্য</h3><p>ওয়েবসাইটে প্রদর্শিত পণ্যের বিবরণ ও মূল্য যেকোনো সময় পরিবর্তিত হতে পারে। আমরা পণ্যের সঠিক তথ্য নিশ্চিত করার সর্বোচ্চ চেষ্টা করি।</p><h3>৩. অর্ডার বাতিল ও সংশোধন</h3><p>পণ্যের অপর্যাপ্ত স্টক, মূল্যের অনিচ্ছাকৃত ত্রুটি বা সন্দেহজনক লেনদেনের ক্ষেত্রে অর্ডার সংশোধন বা বাতিল করার অধিকার সংরক্ষিত থাকে।</p><h3>৪. আইনগত বিধান</h3><p>এই নীতিমালা দেশের প্রচলিত ইলেকট্রনিক কমার্স এবং ডিজিটাল নিরাপত্তা আইনের আলোকে পরিচালিত হয়।</p>', NULL, 1, 1, 1, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(11, 'Return policy / Refund Policy', 'রিটার্ন ও রিফান্ড নীতি', NULL, 'return-and-refund-policy', 'page/return-and-refund-policy', '<h2>Return & Refund Policy</h2><p>We strive to ensure complete customer satisfaction with every purchase. If you are not satisfied with your item, we are here to help.</p><h3>1. Return Eligibility</h3><p>Products can be returned within 7 days of delivery if they are damaged, defective, or incorrect. Items must be unused, in their original packaging, and with all tags intact.</p><h3>2. Refund Process</h3><p>Once your returned item is received and inspected, we will notify you of the approval or rejection of your refund. Approved refunds will be credited back to your original payment method within 5-7 business days.</p><h3>3. Non-Returnable Items</h3><p>Perishable goods, personal hygiene products, and downloadable digital items are not eligible for returns.</p>', '<h2>রিটার্ন ও রিফান্ড নীতি</h2><p>গ্রাহকদের সন্তুষ্টি আমাদের প্রধান অগ্রাধিকার। পণ্য গ্রহণের পর কোনো সমস্যা দেখা দিলে আপনি সহজ প্রক্রিয়ায় রিটার্ন বা রিফান্ড গ্রহণ করতে পারবেন।</p><h3>১. রিটার্নের যোগ্যতা</h3><p>ত্রুটিযুক্ত, ক্ষতিগ্রস্ত বা ভুল পণ্য প্রাপ্তির ক্ষেত্রে ডেলিভারির ৭ দিনের মধ্যে রিটার্নের অনুরোধ করা যাবে। পণ্যটি অব্যবহৃত এবং মূল প্যাকেটিংসহ থাকতে হবে।</p><h3>২. রিফান্ড প্রদান</h3><p>রিটার্নকৃত পণ্য যাচাই-বাছাইয়ের পর অনুমোদিত হলে ৫-৭ কার্যদিবসের মধ্যে আপনার মূল পেমেন্ট মাধ্যমে অথবা ডিজিটাল ওয়ালেটে টাকা ফেরত দেওয়া হবে।</p><h3>৩. অফেরতযোগ্য পণ্য</h3><p>ব্যক্তিগত স্বাস্থ্য বা হাইজিন পণ্য এবং ডিজিটাল পণ্য রিটার্ন বা রিফান্ডের আওতাভুক্ত নয়।</p>', NULL, 1, 1, 0, '2026-10-13 10:34:44', '2026-10-14 17:17:52'),
(12, 'Shipping & Delivery Policy', 'শিপিং ও ডেলিভারি নীতি', NULL, 'shipping-and-delivery-policy', 'page/shipping-and-delivery-policy', '<h2>Shipping & Delivery Policy</h2><p>We provide fast and secure delivery across all supported regions to bring your favorite products right to your doorstep.</p><h3>1. Delivery Timelines</h3><p>Standard delivery typically takes 2-3 business days within metropolitan areas and 3-5 business days for other regional destinations.</p><h3>2. Shipping Charges</h3><p>Shipping costs are calculated at checkout based on package weight, delivery location, and selected shipping tier.</p><h3>3. Order Tracking</h3><p>Once your order is dispatched, a tracking number and link will be provided via SMS and email to monitor your package in real-time.</p>', '<h2>শিপিং ও ডেলিভারি নীতি</h2><p>আমরা সর্বোচ্চ দ্রুততা ও নিরাপত্তার সাথে দেশব্যাপী আপনার অর্ডারকৃত পণ্য পৌঁছে দিতে প্রতিশ্রুতিবদ্ধ।</p><h3>১. ডেলিভারির সময়সীমা</h3><p>মেট্রোপলিটন এলাকায় সাধারণত ২-৩ কার্যদিবস এবং অন্যান্য জেলায় ৩-৫ কার্যদিবসের মধ্যে ডেলিভারি সম্পন্ন হয়।</p><h3>২. ডেলিভারি চার্জ</h3><p>ডেলিভারির অবস্থান এবং পণ্যের ওজনের ওপর ভিত্তি করে চেকআউটের সময় ডেলিভারি চার্জ নির্ধারিত হয়।</p><h3>৩. অর্ডার ট্র্যাকিং</h3><p>পণ্য কুরিয়ারে হস্তান্তরের পর ট্র্যাকিং কোড এসএমএস এবং ইমেলের মাধ্যমে প্রদান করা হবে, যার মাধ্যমে আপনি সরাসরি অর্ডারের অবস্থান জানতে পারবেন।</p>', NULL, 1, 1, 0, '2026-10-13 10:34:44', '2026-10-14 17:17:52');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `currency` varchar(255) DEFAULT 'USD',
  `payment_method` varchar(255) DEFAULT 'cash',
  `is_paid` tinyint(1) NOT NULL DEFAULT 0,
  `payment_token` varchar(255) DEFAULT NULL,
  `payment_from` varchar(255) DEFAULT 'order',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `amount`, `currency`, `payment_method`, `is_paid`, `payment_token`, `payment_from`, `created_at`, `updated_at`) VALUES
(1, 462.29, 'USD', 'bKash', 0, NULL, 'order', '2026-10-13 20:16:56', '2026-10-13 20:16:56'),
(2, 188.41, 'USD', 'cash', 0, NULL, 'order', '2026-10-14 05:49:03', '2026-10-14 05:49:07');

-- --------------------------------------------------------

--
-- Table structure for table `payment_gateways`
--

CREATE TABLE `payment_gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `mode` varchar(255) NOT NULL DEFAULT 'test' COMMENT 'test or live',
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `alias` varchar(255) DEFAULT NULL COMMENT 'controller nameSpace',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `payment_gateways`
--

INSERT INTO `payment_gateways` (`id`, `title`, `name`, `media_id`, `config`, `mode`, `is_active`, `alias`, `created_at`, `updated_at`) VALUES
(1, 'Stripe', 'stripe', NULL, '{\"secret_key\":\"sk_test_51LQPRBI8v6B8L0HsH8JBOEoUuzy0OMkhiOeqfiei1AHEkZBUnmcf7Cv5Go6fwhi3HYayZgjeLxjDsP0DYHcR0xJ1008GRte5Vf\",\"published_key\":\"pk_test_51LQPRBI8v6B8L0HsDPqZN4PY9gpuOvAktw3bqhvqWfo3zXs7Xe6S1hntVX7hZjVIVCDQ76nroy0nHUYGpRjt0lbT00aiqqq3M7\"}', 'test', 1, 'Stripe', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(2, 'PayPal', 'paypal', NULL, '{\"client_id\":\"ASw2Ol4zJrd7UOYWz7Vjwv2ZBEZ9AXuF4aCbSXLXImOp8HaCFwGHCggJ1QBuzSoouGJ6vMncd9pMAtV9\",\"client_secret\":\"EA3d_eVh67xx4_vk1FYAsV75faeFvLVf1B6d2Rg9E4BfjXetw63k883MtSoVLi2v8P3bbW3tOJVFEKdt\"}', 'test', 1, 'PayPal', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(3, 'Razorpay', 'razorpay', NULL, '{\"key\":\"rzp_live_C7ayx7PaJJkARf\",\"secret\":\"4BdgF5N5FitWBRBA6QwZrVwi\"}', 'test', 1, 'Razorpay', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(4, 'Paystack', 'paystack', NULL, '{\"public_key\":\"pk_test_99e718f74dfbffff4a4101680c367d39d5d90c5b\",\"secret_key\":\"sk_test_12498c55ac75a902a8ebe908f4e5108790e6e93c\",\"machant_email\":\"\"}', 'test', 1, 'PayStack', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(5, 'aamarPay', 'aamarpay', NULL, '{\"store_id\":\"aamarpaytest\",\"signature_key\":\"dbb74894e82415a2f7ff0ec3a97e4183\"}', 'test', 1, 'AamarPay', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(6, 'BKash', 'bKash', NULL, '{\"username\":\"sandboxTokenizedUser02\",\"password\":\"sandboxTokenizedUser02@12345\",\"app_key\":\"4f6o0cjiki2rfm34kfdadl1eqq\",\"app_secret_key\":\"2is7hdktrekvrbljjh44ll3d9l1dtjo4pasmjvs5vl5qr3fug4b\"}', 'test', 1, 'Bkash', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(7, 'PayTabs', 'paytabs', NULL, '{\"base_url\":\"https:\\/\\/secure-global.paytabs.com\",\"profile_id\":\"142160\",\"server_key\":\"S6J9R6JRLB-JJBGTHLGJK-GZWGDGZMJL\",\"currency\":\"USD\"}', 'test', 1, 'PayTabs', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(8, 'QiCard', 'qicard', NULL, '{\"terminalId\":\"237984\",\"username\":\"paymentgatewaytest\",\"password\":\"WHaNFE5C3qlChqNbAzH4\",\"currency\":\"IQD\"}', 'test', 1, 'QiCard', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(9, 'PayU', 'payu', NULL, '{\"merchant_key\":\"\",\"merchant_salt\":\"\",\"base_url\":\"https:\\/\\/secure.payu.in\\/_payment\"}', 'test', 1, 'PayU', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(10, 'CashFree', 'cashfree', NULL, '{\"app_id\":\"10284038c1f33442eff5cb81b563048201\",\"secret_key\":\"cfsk_ma_prod_8f440f96332d6b5dae6c993b4eec5d54_53cfa6ca\",\"base_url\":\"https:\\/\\/api.cashfree.com\\/pg\\/orders\"}', 'test', 1, 'CashFree', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(11, 'JazzCash', 'jazzcash', NULL, '{\"merchant_id\":\"MC651136\",\"password\":\"u4v42e33xb\",\"integrity_salt\":\"8118u2byxu\",\"base_url\":\"https:\\/\\/sandbox.jazzcash.com.pk\\/CustomerPortal\\/transactionmanagement\\/merchantform\",\"note\":\"You have to setup this return URL in your JazzCash merchant account dashboard: http:\\/\\/localhost:8000\\/payment\\/callback-success\"}', 'test', 1, 'JazzCash', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(12, 'Nagad', 'nagad', NULL, '{\"merchant_id\":\"\",\"merchant_number\":\"\",\"public_key\":\"\",\"private_key\":\"\",\"note\":\"Provide the Nagad merchant id, merchant number, Nagad public key and your merchant private key (PEM body only). Callback URL is handled automatically.\"}', 'test', 1, 'Nagad', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(13, 'Rocket', 'rocket', NULL, '{\"merchant_id\":\"\",\"api_key\":\"\",\"base_url\":\"https:\\/\\/sandbox.rocket.com.bd\\/checkout\",\"note\":\"Rocket (DBBL) is served through a hosted checkout. Set the base_url, merchant id and api key provided by your Rocket\\/DBBL merchant account. Return URL to configure on their dashboard: http:\\/\\/localhost:8000\\/payment\\/callback-success\"}', 'test', 1, 'Rocket', '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(14, 'SSLCommerz', 'sslcommerz', NULL, '{\"store_id\":\"testbox\",\"store_passwd\":\"qwerty\",\"currency\":\"BDT\",\"note\":\"Default values are the SSLCommerz sandbox test store. Replace store_id and store_passwd with your live merchant credentials before going live.\"}', 'test', 1, 'Sslcommerz', '2026-10-13 10:34:44', '2026-10-13 10:34:44');

-- --------------------------------------------------------

--
-- Table structure for table `paypal_payments`
--

CREATE TABLE `paypal_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin.shop.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(2, 'admin.shop.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(3, 'admin.shop.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(4, 'admin.shop.status.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(5, 'admin.shop.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(6, 'admin.shop.orders', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(7, 'admin.shop.products', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(8, 'admin.shop.reset.password', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(9, 'admin.product.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(10, 'admin.product.approve', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(11, 'admin.product.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(12, 'admin.product.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(13, 'admin.coupon.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(14, 'admin.coupon.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(15, 'admin.coupon.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(16, 'admin.coupon.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(17, 'admin.withdraw.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(18, 'admin.withdraw.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(19, 'admin.withdraw.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(20, 'admin.subscription-plan.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(21, 'admin.subscription-plan.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(22, 'admin.subscription-plan.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(23, 'admin.subscription-plan.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(24, 'admin.subscription-plan.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(25, 'admin.subscription-plan.subscription.list', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(26, 'admin.subscription-plan.subscription.status', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(27, 'admin.dashboard.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(28, 'admin.dashboard.notification', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(29, 'admin.banner.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(30, 'admin.banner.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(31, 'admin.banner.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(32, 'admin.banner.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(33, 'admin.banner.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(34, 'admin.ad.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(35, 'admin.ad.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(36, 'admin.ad.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(37, 'admin.ad.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(38, 'admin.ad.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(39, 'admin.order.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(40, 'admin.order.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(41, 'admin.order.status.change', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(42, 'admin.order.payment.status.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(43, 'admin.order.assign.rider', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(44, 'admin.order.assign.courier', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(45, 'admin.metaPixelEvent.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(46, 'admin.courierConfig.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(47, 'admin.courierConfig.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(48, 'admin.courierTracking.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(49, 'admin.courierTracking.refreshStatus', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(50, 'admin.review.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(51, 'admin.review.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(52, 'admin.brand.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(53, 'admin.brand.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(54, 'admin.brand.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(55, 'admin.brand.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(56, 'admin.brand.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(57, 'admin.color.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(58, 'admin.color.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(59, 'admin.color.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(60, 'admin.color.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(61, 'admin.color.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(62, 'admin.size.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(63, 'admin.size.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(64, 'admin.size.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(65, 'admin.size.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(66, 'admin.size.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(67, 'admin.unit.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(68, 'admin.unit.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(69, 'admin.unit.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(70, 'admin.unit.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(71, 'admin.unit.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(72, 'admin.category.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(73, 'admin.category.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(74, 'admin.category.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(75, 'admin.category.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(76, 'admin.category.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(77, 'admin.subcategory.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(78, 'admin.subcategory.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(79, 'admin.subcategory.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(80, 'admin.subcategory.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(81, 'admin.subcategory.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(82, 'admin.flashSale.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(83, 'admin.flashSale.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(84, 'admin.flashSale.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(85, 'admin.flashSale.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(86, 'admin.flashSale.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(87, 'admin.generale-setting.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(88, 'admin.generale-setting.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(89, 'admin.business-setting.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(90, 'admin.business-setting.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(91, 'admin.verification.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(92, 'admin.verification.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(93, 'admin.socialLink.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(94, 'admin.socialLink.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(95, 'admin.socialLink.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(96, 'admin.socialAuth.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(97, 'admin.socialAuth.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(98, 'admin.socialAuth.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(99, 'admin.menu.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(100, 'admin.menu.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(101, 'admin.menu.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(102, 'admin.menu.remove', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(103, 'admin.menu.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(104, 'admin.page.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(105, 'admin.page.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(106, 'admin.page.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(107, 'admin.page.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(108, 'admin.page.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(109, 'admin.page.generate.AI.data', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(110, 'admin.country.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(111, 'admin.country.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(112, 'admin.country.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(113, 'admin.country.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(114, 'admin.area.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(115, 'admin.area.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(116, 'admin.area.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(117, 'admin.area.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(118, 'admin.area.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(119, 'admin.currency.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(120, 'admin.currency.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(121, 'admin.currency.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(122, 'admin.currency.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(123, 'admin.currency.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(124, 'admin.themeColor.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(125, 'admin.themeColor.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(126, 'admin.themeColor.change', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(127, 'admin.deliveryCharge.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(128, 'admin.deliveryCharge.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(129, 'admin.deliveryCharge.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(130, 'admin.deliveryCharge.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(131, 'admin.pusher.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(132, 'admin.pusher.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(133, 'admin.googleMaps.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(134, 'admin.googleMaps.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(135, 'admin.mailConfig.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(136, 'admin.mailConfig.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(137, 'admin.paymentGateway.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(138, 'admin.paymentGateway.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(139, 'admin.paymentGateway.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(140, 'admin.sms-gateway.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(141, 'admin.sms-gateway.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(142, 'admin.googleReCaptcha.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(143, 'admin.googleReCaptcha.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(144, 'admin.contactUs.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(145, 'admin.contactUs.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(146, 'admin.firebase.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(147, 'admin.firebase.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(148, 'admin.profile.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(149, 'admin.profile.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(150, 'admin.profile.change-password', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(151, 'admin.rider.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(152, 'admin.rider.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(153, 'admin.rider.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(154, 'admin.rider.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(155, 'admin.rider.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(156, 'admin.rider.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(157, 'admin.rider.assign.order', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(158, 'admin.customer.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(159, 'admin.customer.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(160, 'admin.customer.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(161, 'admin.customer.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(162, 'admin.customer.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(163, 'admin.customer.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(164, 'admin.customer.reset.password', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(165, 'admin.customerNotification.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(166, 'admin.customerNotification.send', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(167, 'admin.language.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(168, 'admin.language.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(169, 'admin.language.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(170, 'admin.language.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(171, 'admin.language.export', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(172, 'admin.language.import', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(173, 'admin.employee.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(174, 'admin.employee.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(175, 'admin.employee.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(176, 'admin.employee.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(177, 'admin.employee.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(178, 'admin.employee.reset.password', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(179, 'admin.employee.permission', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(180, 'admin.employee.permission.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(181, 'admin.role.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(182, 'admin.role.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(183, 'admin.role.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(184, 'admin.role.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(185, 'admin.role.permission', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(186, 'admin.role.permission.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(187, 'admin.ticketIssueType.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(188, 'admin.ticketIssueType.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(189, 'admin.ticketIssueType.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(190, 'admin.ticketIssueType.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(191, 'admin.ticketIssueType.delete', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(192, 'admin.supportTicket.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(193, 'admin.supportTicket.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(194, 'admin.supportTicket.setScheduled', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(195, 'admin.supportTicket.sendMessage', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(196, 'admin.supportTicket.updateStatus', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(197, 'admin.supportTicket.pinMessage', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(198, 'admin.supportTicket.chatToggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(199, 'admin.support.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(200, 'admin.support.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(201, 'admin.vatTax.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(202, 'admin.vatTax.order.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(203, 'admin.vatTax.store', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(204, 'admin.vatTax.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(205, 'admin.vatTax.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(206, 'admin.vatTax.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(207, 'admin.blog.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(208, 'admin.blog.create', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(209, 'admin.blog.edit', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(210, 'admin.blog.toggle', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(211, 'admin.blog.destroy', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(212, 'admin.blog.generate.AI.data', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(213, 'admin.aiPrompt.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(214, 'admin.aiPrompt.configure', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(215, 'admin.aiPrompt.configure.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(216, 'admin.aiPrompt.update', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(217, 'admin.returnOrder.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(218, 'admin.returnOrder.show', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(219, 'admin.returnOrder.payment.status', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(220, 'admin.returnOrder.reject', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(221, 'admin.conversation.customer.chat.index', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(222, 'admin.conversation.getUsers', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(223, 'admin.conversation.getMessageAdmin', 'web', '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(224, 'admin.conversation.sendMessageAdmin', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(225, 'admin.unisharp.lfm.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(226, 'admin.unisharp.lfm.upload', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(227, 'admin.unisharp.lfm.getDelete', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(228, 'admin.unisharp.lfm.getDownload', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(229, 'admin.unisharp.lfm.getCrop', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(230, 'admin.unisharp.lfm.getCropImage', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(231, 'admin.unisharp.lfm.getNewCropImage', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(232, 'admin.unisharp.lfm.getResize', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(233, 'admin.unisharp.lfm.performResize', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(234, 'admin.unisharp.lfm.performResizeNew', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(235, 'admin.unisharp.lfm.getRename', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(236, 'admin.unisharp.lfm.getAddfolder', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(237, 'admin.unisharp.lfm.getErrors', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(238, 'admin.unisharp.lfm.getFolders', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(239, 'admin.unisharp.lfm.getItems', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(240, 'admin.weightWiseDeliveryCharge.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(241, 'admin.weightWiseDeliveryCharge.create', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(242, 'admin.weightWiseDeliveryCharge.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(243, 'admin.weightWiseDeliveryCharge.destroy', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(244, 'admin.support-item.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(245, 'admin.support-item.update', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(246, 'shop.order.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(247, 'shop.order.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(248, 'shop.order.status.change', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(249, 'shop.product.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(250, 'shop.product.create', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(251, 'shop.product.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(252, 'shop.product.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(253, 'shop.product.toggle', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(254, 'shop.product.destroy', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(255, 'shop.product.barcode', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(256, 'shop.product.generate.AI.data', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(257, 'shop.flashSale.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(258, 'shop.flashSale.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(259, 'shop.flashSale.productStore', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(260, 'shop.flashSale.productRemove', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(261, 'shop.flashSale.product.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(262, 'shop.voucher.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(263, 'shop.voucher.create', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(264, 'shop.voucher.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(265, 'shop.voucher.toggle', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(266, 'shop.voucher.destroy', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(267, 'shop.bulk-product-import.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(268, 'shop.bulk-product-import.store', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(269, 'shop.bulk-product-export.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(270, 'shop.bulk-product-export.demo', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(271, 'shop.bulk-product-export.export', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(272, 'shop.gallery.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(273, 'shop.gallery.store', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(274, 'shop.pos.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(275, 'shop.pos.sales', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(276, 'shop.pos.draft', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(277, 'shop.employee.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(278, 'shop.employee.create', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(279, 'shop.employee.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(280, 'shop.employee.destroy', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(281, 'shop.employee.toggle', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(282, 'shop.employee.reset.password', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(283, 'shop.employee.permission', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(284, 'shop.employee.permission.update', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(285, 'shop.profile.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(286, 'shop.profile.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(287, 'shop.profile.change-password', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(288, 'shop.returnOrder.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(289, 'shop.returnOrder.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(290, 'shop.returnOrder.status.change', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(291, 'shop.supplier.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(292, 'shop.supplier.create', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(293, 'shop.supplier.store', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(294, 'shop.supplier.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(295, 'shop.supplier.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(296, 'shop.supplier.update', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(297, 'shop.supplier.destroy', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(298, 'shop.supplier.toggle', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(299, 'shop.supplier.statistic', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(300, 'shop.supplier.payment', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(301, 'shop.purchase.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(302, 'shop.purchase.create', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(303, 'shop.purchase.store', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(304, 'shop.purchase.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(305, 'shop.purchase.edit', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(306, 'shop.purchase.update', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(307, 'shop.purchase.destroy', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(308, 'shop.purchase.attach.product', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(309, 'shop.purchase.products', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(310, 'shop.purchase.makeReceived', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(311, 'shop.purchase.product.delete.barcode', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(312, 'shop.purchase.invoice.search', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(313, 'shop.purchase.invoice.add', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(314, 'shop.purchase.summary', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(315, 'shop.purchase.purchaseInvoice', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(316, 'shop.purchase.allProduct.stockSummary', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(317, 'shop.purchaseReturn.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(318, 'shop.purchaseReturn.create', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(319, 'shop.purchaseReturn.store', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(320, 'shop.purchaseReturn.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(321, 'shop.purchaseReturn.invoice.search', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(322, 'shop.purchaseReturn.Invoice', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(323, 'shop.purchaseReturn.invoice.add', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(324, 'shop.dashboard.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(325, 'shop.dashboard.notification', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(326, 'shop.subscription.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(327, 'shop.subscription.purchase', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(328, 'shop.subscription.renew', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(329, 'shop.subscription.switch', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(330, 'shop.subscription.cancel', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(331, 'shop.brand.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(332, 'shop.color.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(333, 'shop.size.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(334, 'shop.unit.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(335, 'shop.category.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(336, 'shop.subcategory.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(337, 'shop.withdraw.index', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(338, 'shop.withdraw.store', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57'),
(339, 'shop.withdraw.show', 'web', '2026-10-13 10:25:57', '2026-10-13 10:25:57');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 4, 'api_token', '084290d51fa3b32f1bfaef720f234f4f1e241daaf25f27f1f98209ff4c48b371', '[\"*\"]', '2026-10-14 05:40:44', NULL, '2026-10-13 20:16:06', '2026-10-14 05:40:44'),
(2, 'App\\Models\\User', 4, 'api_token', '3cbf1e9a2292df0f61e46d8f745d51377698a08e947bca042899f17ea6dc5aa4', '[\"*\"]', '2026-10-14 09:42:38', NULL, '2026-10-14 05:48:54', '2026-10-14 09:42:38'),
(3, 'App\\Models\\User', 4, 'api_token', 'b62b882d28c59e4dadaa07cfccada244df1ef84aa44ae62c266e5f3b104aab4e', '[\"*\"]', '2026-10-15 15:48:17', NULL, '2026-10-14 09:42:54', '2026-10-15 15:48:17');

-- --------------------------------------------------------

--
-- Table structure for table `pos_carts`
--

CREATE TABLE `pos_carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `is_draft` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `coupon_id` bigint(20) UNSIGNED DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `subtotal` double DEFAULT NULL,
  `total` double DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pos_cart_products`
--

CREATE TABLE `pos_cart_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pos_cart_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `brand` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sku_no` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`sku_no`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pre_orders`
--

CREATE TABLE `pre_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `order_code` varchar(255) NOT NULL,
  `payable_amount` double NOT NULL,
  `total_amount` double NOT NULL,
  `paid_amount` double NOT NULL DEFAULT 0,
  `delivery_charge` double NOT NULL DEFAULT 0,
  `payment_status` varchar(255) NOT NULL,
  `order_status` varchar(255) NOT NULL,
  `is_refundable` tinyint(1) NOT NULL DEFAULT 0,
  `purchase_id` bigint(20) UNSIGNED DEFAULT NULL,
  `refund_status` varchar(255) DEFAULT NULL,
  `refund_reason` longtext DEFAULT NULL,
  `refund_note` longtext DEFAULT NULL,
  `refund_amount` double DEFAULT 0,
  `refunded_at` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `address_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_note` longtext DEFAULT NULL,
  `admin_note` longtext DEFAULT NULL,
  `pick_date` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `admin_commission` double DEFAULT 0,
  `currency_symbol` varchar(255) DEFAULT '$',
  `currency_rate` double DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pre_order_items`
--

CREATE TABLE `pre_order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pre_order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_price` double NOT NULL DEFAULT 0,
  `buying_price` double NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `discount` double DEFAULT 0,
  `quantity` int(11) NOT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pre_order_payments`
--

CREATE TABLE `pre_order_payments` (
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pre_order_settings`
--

CREATE TABLE `pre_order_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pre_order_active` tinyint(1) NOT NULL DEFAULT 1,
  `pre_order_for_shop` tinyint(1) NOT NULL DEFAULT 1,
  `shop_commission` double NOT NULL DEFAULT 0,
  `commission_type` varchar(255) NOT NULL DEFAULT 'percentage' COMMENT 'percentage, fixed',
  `pre_order_policy` longtext DEFAULT NULL,
  `pre_order_refund_policy` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `name_bn` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price` double NOT NULL,
  `buy_price` double DEFAULT 0,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `min_order_quantity` int(11) NOT NULL DEFAULT 1,
  `discount_price` double DEFAULT NULL,
  `discount_type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0 = percentage , 1 = fixed',
  `discount` double DEFAULT 0,
  `short_description` text DEFAULT NULL,
  `short_description_ar` text DEFAULT NULL,
  `short_description_bn` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `description_ar` longtext DEFAULT NULL,
  `description_bn` longtext DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `is_digital` tinyint(1) NOT NULL DEFAULT 0,
  `is_new` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_approve` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `video_id` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `is_preorder` tinyint(1) NOT NULL DEFAULT 0,
  `expected_delivery_date` varchar(255) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `is_prepay` tinyint(1) NOT NULL DEFAULT 0,
  `prepay_amount` decimal(12,2) DEFAULT 0.00,
  `preorder_quantity_limit` int(10) UNSIGNED DEFAULT 1,
  `preorder_notice` text DEFAULT NULL,
  `is_refund` tinyint(1) NOT NULL DEFAULT 0,
  `product_thumbnail` varchar(255) DEFAULT NULL,
  `product_weight` double DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `name_ar`, `name_bn`, `slug`, `code`, `shop_id`, `media_id`, `brand_id`, `price`, `buy_price`, `quantity`, `min_order_quantity`, `discount_price`, `discount_type`, `discount`, `short_description`, `short_description_ar`, `short_description_bn`, `description`, `description_ar`, `description_bn`, `is_active`, `is_digital`, `is_new`, `is_featured`, `is_approve`, `created_at`, `updated_at`, `unit_id`, `meta_title`, `meta_description`, `meta_keywords`, `video_id`, `deleted_at`, `is_preorder`, `expected_delivery_date`, `is_available`, `is_prepay`, `prepay_amount`, `preorder_quantity_limit`, `preorder_notice`, `is_refund`, `product_thumbnail`, `product_weight`) VALUES
(1, 'Suscipit Iste', NULL, NULL, 'suscipit-iste', NULL, 10, 72, 19, 42.4, 0, 95, 1, 91.37, 0, 0, 'Doloribus quis dolorem distinctio ut qui dicta.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Deserunt eum minus et omnis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Air-Conditioner.png', 0),
(2, 'Perspiciatis Autem Nemo', NULL, NULL, 'perspiciatis-autem-nemo', NULL, 6, 73, 17, 51.29, 0, 23, 1, 82.52, 0, 0, 'Ab numquam similique qui voluptate.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Consequatur sapiente aut ipsum distinctio.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/BOB-MARTIN-Sensitive-Skin-Shampoo-with-tea-tree-oil.png', 0),
(3, 'Commodi Fuga Dolor Quasi', NULL, NULL, 'commodi-fuga-dolor-quasi', NULL, 7, 74, 13, 98.71, 0, 91, 1, 22.21, 0, 0, 'Hic ab aliquam et dolorum corporis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Voluptatem consectetur expedita et alias est.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bags.png', 0),
(4, 'Ut Quia', NULL, NULL, 'ut-quia', NULL, 10, 75, 12, 15.78, 0, 86, 1, 40.08, 0, 0, 'Enim est enim consequuntur consequuntur maxime quis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quia a beatae possimus pariatur quia quia omnis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Basket-ball.png', 0),
(5, 'Nulla Culpa', NULL, NULL, 'nulla-culpa', NULL, 2, 76, 7, 43.17, 0, 32, 1, 57.08, 0, 0, 'Facilis libero dolores eos eos impedit ratione quae.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ipsum beatae corrupti doloribus assumenda ea.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bat.png', 0),
(6, 'Non Temporibus Itaque', NULL, NULL, 'non-temporibus-itaque', NULL, 7, 77, 4, 24.01, 0, 77, 1, 91.21, 0, 0, 'Quam nemo sed totam modi.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quod fugiat ipsa eius minus rem sunt.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Belts-&-Wallets.png', 0),
(7, 'Corporis Nihil Et Non', NULL, NULL, 'corporis-nihil-et-non', NULL, 7, 78, 18, 98.53, 0, 36, 1, 62.67, 0, 0, 'At nemo et repellat non ab delectus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Molestias tempora sequi rem qui aut temporibus dolores.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Blender.png', 0),
(8, 'Nemo Dolore Inventore', NULL, NULL, 'nemo-dolore-inventore', NULL, 4, 79, 1, 55.77, 0, 38, 1, 50.42, 0, 0, 'Optio rerum voluptatem itaque.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'In in neque dolor illum quaerat molestias.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bluetooth-Mouse.png', 0),
(9, 'Soluta Optio', NULL, NULL, 'soluta-optio', NULL, 10, 80, 5, 73.08, 0, 93, 1, 87.43, 0, 0, 'Labore nostrum qui corrupti libero quod omnis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Deleniti architecto est atque odit et voluptas dicta facilis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Cosmetics-Cream.png', 0),
(10, 'Necessitatibus Reprehenderit Et', NULL, NULL, 'necessitatibus-reprehenderit-et', NULL, 9, 81, 18, 22.25, 0, 50, 1, 37.8, 0, 0, 'Eaque est quaerat expedita harum.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Iste consequatur blanditiis iusto sed alias commodi voluptates dolorem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Electric-Heater.png', 0),
(11, 'Et Animi Accusamus Asperiores', NULL, NULL, 'et-animi-accusamus-asperiores', NULL, 9, 82, 15, 41.76, 0, 29, 1, 81.04, 0, 0, 'Harum qui odit odit ratione earum.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolores repellendus fugiat quisquam voluptate necessitatibus beatae et excepturi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Ethnic-Wear.png', 0),
(12, 'Omnis Blanditiis', NULL, NULL, 'omnis-blanditiis', NULL, 5, 83, 3, 38.49, 0, 13, 1, 22.27, 0, 0, 'Vel voluptatibus dolores sit quasi eligendi odio explicabo aut.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Similique molestias sint quibusdam aliquam quaerat ducimus.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Eyeshadow.png', 0),
(13, 'Quidem Optio Amet', NULL, NULL, 'quidem-optio-amet', NULL, 11, 84, 15, 68.6, 0, 29, 1, 78.47, 0, 0, 'Quis aliquam aliquid ipsam et rerum repudiandae cupiditate sed.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Est ut quo in.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Facial-spray.png', 0),
(14, 'Eos Inventore Hic', NULL, NULL, 'eos-inventore-hic', NULL, 9, 85, 6, 83.38, 0, 64, 1, 38.57, 0, 0, 'Dolor porro hic quaerat est consectetur harum nihil.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Soluta aut aperiam pariatur ullam sed eveniet.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Football.png', 0),
(15, 'Natus Aut Sit Aut', NULL, NULL, 'natus-aut-sit-aut', NULL, 3, 86, 19, 48.85, 0, 97, 1, 94.9, 0, 0, 'Velit dolor molestiae sunt qui.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Accusamus quo est voluptas necessitatibus voluptas sint id porro.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Footwear.png', 0),
(16, 'Ut Deleniti Sit Nihil', NULL, NULL, 'ut-deleniti-sit-nihil', NULL, 4, 87, 6, 96.25, 0, 76, 1, 42.3, 0, 0, 'Fugiat necessitatibus molestiae est qui.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Eum recusandae non sed velit amet alias.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Handbag.png', 0),
(17, 'Et Voluptate Quia Eius', NULL, NULL, 'et-voluptate-quia-eius', NULL, 3, 88, 9, 11.92, 0, 27, 1, 61.67, 0, 0, 'Ab enim quasi minus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Cumque rerum error iste et.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Hockey-Stick.png', 0),
(18, 'Architecto Sapiente Nemo Officiis', NULL, NULL, 'architecto-sapiente-nemo-officiis', NULL, 5, 89, 19, 62.46, 0, 17, 1, 95.2, 0, 0, 'Aut deleniti quod odit quasi non quisquam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sed ipsam unde deleniti cumque et exercitationem quod.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Innerwear.png', 0),
(19, 'Dolores Velit', NULL, NULL, 'dolores-velit', NULL, 9, 90, 7, 65.05, 0, 27, 1, 61.31, 0, 0, 'Quis iste dolores cupiditate odit unde facilis qui.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ab et et possimus.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Jewelry-Sets.png', 0),
(20, 'Ea Cum Ducimus Porro', NULL, NULL, 'ea-cum-ducimus-porro', NULL, 10, 91, 4, 20.11, 0, 65, 1, 10.61, 0, 0, 'Laboriosam odit distinctio nulla aspernatur voluptatum nisi.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Labore dignissimos officia accusantium nisi est consectetur.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Lip-Gloss.png', 0),
(21, 'Nulla Commodi Magnam Corporis', NULL, NULL, 'nulla-commodi-magnam-corporis', NULL, 10, 92, 11, 57.27, 0, 98, 1, 21.02, 0, 0, 'Aperiam quae eaque dolores est et.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Laborum inventore laboriosam et voluptatum laborum aliquam.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Margosa-oil-shampoo-food.png', 0),
(22, 'Incidunt In Necessitatibus Dolores', NULL, NULL, 'incidunt-in-necessitatibus-dolores', NULL, 4, 93, 16, 62.47, 0, 76, 1, 27.68, 0, 0, 'Magni accusantium vel et dolor.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dicta aut incidunt consequatur.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Mascaras.png', 0),
(23, 'Aut Fugit Quia', NULL, NULL, 'aut-fugit-quia', NULL, 2, 94, 13, 47.13, 0, 69, 1, 55.51, 0, 0, 'Laudantium similique ratione dolor et deserunt.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Alias facilis voluptate repellat expedita quae amet odio.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Men\'s-Wear.png', 0),
(24, 'Alias Non', NULL, NULL, 'alias-non', NULL, 3, 95, 3, 73.97, 0, 81, 1, 21.17, 0, 0, 'Necessitatibus amet sunt ut soluta maxime qui repellendus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sequi exercitationem provident hic eveniet consequatur quisquam.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Meow-Meow-Can-Tuna-Topping-Chicken-in-Jelly-Cat-Wet-Food.png', 0),
(25, 'Nisi Accusamus Commodi', NULL, NULL, 'nisi-accusamus-commodi', NULL, 3, 96, 3, 15.89, 0, 86, 1, 59.26, 0, 0, 'Sint voluptates perferendis quibusdam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Amet minus et reiciendis quidem et dolor.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Microwave.png', 0),
(26, 'Exercitationem Molestias', NULL, NULL, 'exercitationem-molestias', NULL, 11, 97, 16, 75.41, 0, 60, 1, 26.8, 0, 0, 'Eum quo quam et aspernatur corporis deleniti repellat.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolor accusantium error tenetur.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Mirror.png', 0),
(27, 'Veniam Distinctio Enim Quis', NULL, NULL, 'veniam-distinctio-enim-quis', NULL, 2, 98, 15, 82.84, 0, 17, 1, 68.88, 0, 0, 'Cum nihil quas qui sunt occaecati expedita.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Eos omnis natus nesciunt explicabo veritatis consequuntur odit ipsam.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Nail-polish.png', 0),
(28, 'Labore Rem', NULL, NULL, 'labore-rem', NULL, 12, 99, 4, 28.47, 0, 65, 1, 30.21, 0, 0, 'Saepe maxime dolorem recusandae quibusdam voluptas rerum.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Et nihil ipsam distinctio amet assumenda.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Plus-Size-Fashion.png', 0),
(29, 'Delectus Nihil', NULL, NULL, 'delectus-nihil', NULL, 10, 100, 1, 32.65, 0, 29, 1, 86.39, 0, 0, 'Ad similique sed officia fugit recusandae qui.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Consequatur est quis repellat commodi vitae laborum.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Power-Bank.png', 0),
(30, 'Aut Perspiciatis Rerum Velit', NULL, NULL, 'aut-perspiciatis-rerum-velit', NULL, 8, 101, 13, 83.78, 0, 97, 1, 84.26, 0, 0, 'Ut quo doloremque sint animi.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Pariatur vitae ratione laborum modi beatae facilis quia et.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Shuttlecock.png', 0),
(31, 'Et Delectus Cumque Itaque', NULL, NULL, 'et-delectus-cumque-itaque', NULL, 3, 102, 4, 52.01, 0, 55, 1, 58.72, 0, 0, 'Reprehenderit exercitationem dolorem repudiandae quibusdam magnam et voluptas.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Qui asperiores consectetur alias nobis perspiciatis ut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Snowboard.png', 0),
(32, 'Quae Harum Quam', NULL, NULL, 'quae-harum-quam', NULL, 8, 103, 16, 63.9, 0, 78, 1, 67.02, 0, 0, 'Veniam accusantium eveniet fugiat voluptas eius.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Porro laudantium at molestiae deleniti est illum.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sponge.png', 0),
(33, 'At Occaecati', NULL, NULL, 'at-occaecati', NULL, 10, 104, 13, 56.12, 0, 69, 1, 67.57, 0, 0, 'Esse iure fugit neque ullam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Alias expedita doloribus voluptatibus distinctio.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sports-Fashion.png', 0),
(34, 'Aspernatur Cum Consequatur', NULL, NULL, 'aspernatur-cum-consequatur', NULL, 3, 105, 3, 28, 0, 60, 1, 77.82, 0, 0, 'Ut fugiat quidem est asperiores omnis totam illum.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Inventore velit deserunt numquam qui voluptatem vel.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:52', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sunglasses.png', 0),
(35, 'Aut Dolorum Ut Id', NULL, NULL, 'aut-dolorum-ut-id', NULL, 8, 106, 17, 86.01, 0, 2, 1, 96.15, 0, 0, 'Repellendus sunt provident distinctio nam eligendi sapiente dolore.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quos enim inventore non voluptatem sequi quia.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Toner.png', 0),
(36, 'Ut Commodi', NULL, NULL, 'ut-commodi', NULL, 3, 107, 19, 62.44, 0, 8, 1, 12.07, 0, 0, 'Cupiditate vitae error dignissimos debitis saepe assumenda deleniti.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Et iure adipisci dolor minima corrupti autem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Travel-Bags.png', 0),
(37, 'Nemo Est', NULL, NULL, 'nemo-est', NULL, 5, 108, 11, 84.61, 0, 91, 1, 61.12, 0, 0, 'Aperiam totam cumque sunt veritatis et aut.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Est accusamus laboriosam excepturi qui eaque et.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Watches.png', 0),
(38, 'Laudantium Quidem', NULL, NULL, 'laudantium-quidem', NULL, 4, 109, 18, 55.65, 0, 24, 1, 58.21, 0, 0, 'Temporibus debitis fugit sit deleniti itaque quo.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sit suscipit consectetur voluptates non.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Wickets.png', 0),
(39, 'Et Accusantium Rem', NULL, NULL, 'et-accusantium-rem', NULL, 4, 110, 2, 99.88, 0, 15, 1, 94.35, 0, 0, 'Alias qui sint reiciendis nam qui atque reprehenderit.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Fuga eius nemo saepe ut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Winter-Clothing.png', 0),
(40, 'Vitae Sequi', NULL, NULL, 'vitae-sequi', NULL, 8, 111, 3, 88.29, 0, 97, 1, 28.85, 0, 0, 'Aut in voluptatem ullam consequatur dignissimos dolore quidem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Omnis amet possimus cupiditate sint sequi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/med-2.jpg', 0),
(41, 'Corrupti Exercitationem Saepe', NULL, NULL, 'corrupti-exercitationem-saepe', NULL, 2, 112, 5, 19.96, 0, 6, 1, 14.13, 0, 0, 'Debitis veritatis aliquam nulla eaque illo fuga aspernatur est.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Nihil aliquam vero magnam quia voluptatem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/medic-1.jpg', 0),
(42, 'Laudantium Modi Sunt', NULL, NULL, 'laudantium-modi-sunt', NULL, 6, 113, 2, 63.89, 0, 85, 1, 41.05, 0, 0, 'Beatae ut sed iusto aliquid quis ut.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Minima quisquam voluptatem ipsam rerum recusandae.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/shoes.png', 0),
(43, 'Assumenda Beatae Corporis', NULL, NULL, 'assumenda-beatae-corporis', NULL, 8, 114, 17, 40.27, 0, 5, 1, 39.34, 0, 0, 'Harum earum ab impedit quos iusto atque veritatis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Velit voluptas et saepe cum illum sint.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/shorts.png', 0),
(44, 'Ipsum Ullam Animi Voluptas', NULL, NULL, 'ipsum-ullam-animi-voluptas', NULL, 3, 115, 16, 86.83, 0, 95, 1, 32.86, 0, 0, 'Nesciunt vel deserunt laudantium.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Minima possimus dolore id deleniti repellat aut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/straw-hat.png', 0),
(45, 'Magni Earum', NULL, NULL, 'magni-earum', NULL, 4, 116, 17, 76.05, 0, 70, 1, 93.3, 0, 0, 'Voluptates quis reprehenderit et totam quasi ut.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolor voluptatem magnam quia tempore nesciunt dolorem soluta.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/winter-coat.png', 0),
(46, 'Laboriosam Illo', NULL, NULL, 'laboriosam-illo', NULL, 5, 117, 11, 28.84, 0, 59, 1, 10.65, 0, 0, 'Quaerat maiores enim alias iusto provident veritatis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Aut nulla quos voluptatum explicabo quaerat et.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Air-Conditioner.png', 0),
(47, 'Est Unde Iste', NULL, NULL, 'est-unde-iste', NULL, 7, 118, 13, 65.75, 0, 89, 1, 24.99, 0, 0, 'Animi dolores placeat ad est recusandae et.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Eveniet dolor quo qui expedita est.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/BOB-MARTIN-Sensitive-Skin-Shampoo-with-tea-tree-oil.png', 0),
(48, 'Ipsa Ducimus', NULL, NULL, 'ipsa-ducimus', NULL, 5, 119, 19, 65.81, 0, 61, 1, 21.55, 0, 0, 'Nam deserunt voluptas aliquid quo voluptas distinctio sit.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quaerat omnis veritatis reprehenderit repudiandae inventore commodi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bags.png', 0),
(49, 'Ipsam Rerum Accusamus', NULL, NULL, 'ipsam-rerum-accusamus', NULL, 6, 120, 2, 73.29, 0, 30, 1, 59.49, 0, 0, 'Est asperiores debitis dolores optio illo sed magni.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Explicabo minus magnam amet repellendus est atque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Basket-ball.png', 0),
(50, 'Tenetur Distinctio Quasi Doloremque', NULL, NULL, 'tenetur-distinctio-quasi-doloremque', NULL, 2, 121, 11, 77.3, 0, 87, 1, 45.35, 0, 0, 'Aliquid possimus aperiam numquam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ipsam nam sit aut aut sequi a.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bat.png', 0),
(51, 'Sint Sit Velit Suscipit', NULL, NULL, 'sint-sit-velit-suscipit', NULL, 6, 122, 2, 32.9, 0, 11, 1, 11.74, 0, 0, 'Laudantium laudantium doloremque optio et voluptatibus at.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Culpa velit aut rerum itaque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Belts-&-Wallets.png', 0),
(52, 'Suscipit Ut Quae', NULL, NULL, 'suscipit-ut-quae', NULL, 8, 123, 14, 65.45, 0, 90, 1, 83.34, 0, 0, 'Ea pariatur architecto consequatur cupiditate voluptatem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Et debitis corrupti recusandae omnis aut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Blender.png', 0),
(53, 'Dolorum Nulla', NULL, NULL, 'dolorum-nulla', NULL, 4, 124, 2, 41.49, 0, 87, 1, 45.82, 0, 0, 'Ut et enim et non accusamus iste impedit.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Eius excepturi quae ut consequuntur.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bluetooth-Mouse.png', 0),
(54, 'Quidem Incidunt Tenetur Qui', NULL, NULL, 'quidem-incidunt-tenetur-qui', NULL, 4, 125, 13, 90.8, 0, 12, 1, 45.26, 0, 0, 'Hic rerum est voluptatem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sunt aliquam voluptates similique minus quis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Cosmetics-Cream.png', 0),
(55, 'Est Sapiente Quia Recusandae', NULL, NULL, 'est-sapiente-quia-recusandae', NULL, 12, 126, 17, 92.41, 0, 88, 1, 59.11, 0, 0, 'Illum deserunt doloremque asperiores omnis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Alias sint dolorum debitis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Electric-Heater.png', 0),
(56, 'Qui Est Omnis Itaque', NULL, NULL, 'qui-est-omnis-itaque', NULL, 10, 127, 7, 66.17, 0, 41, 1, 77.62, 0, 0, 'Expedita perspiciatis qui consequuntur non ab odit debitis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Est molestiae temporibus magnam consequatur dicta a.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Ethnic-Wear.png', 0),
(57, 'Nisi Sunt', NULL, NULL, 'nisi-sunt', NULL, 6, 128, 7, 90.2, 0, 9, 1, 45.13, 0, 0, 'Aut delectus consequatur eos.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Asperiores et aut doloribus itaque non cum quia.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Eyeshadow.png', 0),
(58, 'Dolorem Vero Est Alias', NULL, NULL, 'dolorem-vero-est-alias', NULL, 1, 129, 9, 27.11, 0, 96, 1, 54.32, 0, 0, 'Est voluptatem iure ut voluptate saepe ea veniam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Odit labore fugit et recusandae corrupti molestias.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Facial-spray.png', 0),
(59, 'Deserunt Ex Pariatur', NULL, NULL, 'deserunt-ex-pariatur', NULL, 3, 130, 11, 97.97, 0, 20, 1, 14.19, 0, 0, 'Omnis beatae iste et voluptates aut.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Magnam impedit ex eligendi rerum quis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Football.png', 0),
(60, 'Qui Rerum', NULL, NULL, 'qui-rerum', NULL, 10, 131, 3, 49.48, 0, 83, 1, 52.21, 0, 0, 'Dolorem sunt ab exercitationem dolore aspernatur.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Repellendus libero laboriosam aspernatur et veniam numquam iste.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Footwear.png', 0),
(61, 'Et Molestiae Non Consequatur', NULL, NULL, 'et-molestiae-non-consequatur', NULL, 2, 132, 15, 43.71, 0, 77, 1, 12.68, 0, 0, 'Atque eveniet consequatur temporibus quas magnam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Omnis quod dolore architecto rem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Handbag.png', 0),
(62, 'Quia Nulla Sit Voluptatem', NULL, NULL, 'quia-nulla-sit-voluptatem', NULL, 3, 133, 6, 93.37, 0, 42, 1, 29.06, 0, 0, 'Laudantium qui eos necessitatibus harum pariatur.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Minima dolor deleniti voluptas itaque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Hockey-Stick.png', 0),
(63, 'Consequatur Consequatur Vel Ipsam', NULL, NULL, 'consequatur-consequatur-vel-ipsam', NULL, 6, 134, 15, 81.61, 0, 71, 1, 80.8, 0, 0, 'Corrupti cum qui quis necessitatibus qui quos eius molestias.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Est voluptates et suscipit delectus.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Innerwear.png', 0),
(64, 'Quas Sed', NULL, NULL, 'quas-sed', NULL, 11, 135, 16, 46.48, 0, 73, 1, 96.18, 0, 0, 'Commodi porro ex et nam eum iure voluptas rerum.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Fuga recusandae at qui ab dolorem sunt.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Jewelry-Sets.png', 0),
(65, 'Ad Tenetur Cumque Autem', NULL, NULL, 'ad-tenetur-cumque-autem', NULL, 6, 136, 19, 78.12, 0, 44, 1, 33.12, 0, 0, 'Nihil architecto quod occaecati sunt.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Animi suscipit vitae blanditiis ipsum enim tempore.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Lip-Gloss.png', 0),
(66, 'Dolor Consectetur Molestiae', NULL, NULL, 'dolor-consectetur-molestiae', NULL, 3, 137, 5, 31.89, 0, 46, 1, 31.44, 0, 0, 'Dolore non sunt enim voluptatem et.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Omnis omnis quidem nesciunt.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Margosa-oil-shampoo-food.png', 0),
(67, 'Enim Id Illo', NULL, NULL, 'enim-id-illo', NULL, 1, 138, 12, 41.38, 0, 17, 1, 71.36, 0, 0, 'Nihil reprehenderit quo qui alias facere.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Modi pariatur aut modi dolor doloremque nesciunt reiciendis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Mascaras.png', 0),
(68, 'Aut Sed Quo', NULL, NULL, 'aut-sed-quo', NULL, 2, 139, 10, 41.72, 0, 83, 1, 54.61, 0, 0, 'Quis suscipit ipsa asperiores optio accusamus aperiam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Occaecati et cumque et rem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Men\'s-Wear.png', 0),
(69, 'Ut Cumque', NULL, NULL, 'ut-cumque', NULL, 3, 140, 8, 69.83, 0, 80, 1, 15.37, 0, 0, 'Exercitationem fugiat ut eligendi est.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Vel odit qui saepe dicta eum neque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Meow-Meow-Can-Tuna-Topping-Chicken-in-Jelly-Cat-Wet-Food.png', 0),
(70, 'Et Harum', NULL, NULL, 'et-harum', NULL, 10, 141, 8, 23.35, 0, 45, 1, 63.81, 0, 0, 'Dolores laborum autem adipisci debitis laboriosam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Vero qui aut beatae aut est eligendi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Microwave.png', 0),
(71, 'Architecto Id', NULL, NULL, 'architecto-id', NULL, 6, 142, 3, 94.41, 0, 80, 1, 50.99, 0, 0, 'Nihil rerum beatae amet enim nostrum quia laboriosam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Officiis incidunt harum velit ex quia nulla quaerat voluptas.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Mirror.png', 0),
(72, 'Molestiae Rerum Tenetur', NULL, NULL, 'molestiae-rerum-tenetur', NULL, 11, 143, 13, 62.09, 0, 25, 1, 21.98, 0, 0, 'Voluptatem et impedit voluptas est cupiditate aut.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Exercitationem autem nostrum deserunt tempore.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Nail-polish.png', 0),
(73, 'Voluptas Nemo Voluptatem Omnis', NULL, NULL, 'voluptas-nemo-voluptatem-omnis', NULL, 11, 144, 16, 27.59, 0, 6, 1, 65.76, 0, 0, 'Et sunt consequatur corrupti voluptate inventore illum praesentium dolor.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Iste beatae quos eius.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Plus-Size-Fashion.png', 0),
(74, 'Rerum Et Excepturi Pariatur', NULL, NULL, 'rerum-et-excepturi-pariatur', NULL, 4, 145, 5, 52.75, 0, 75, 1, 18.96, 0, 0, 'Tempora tempore expedita dolorum quia error vitae.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quia praesentium minima suscipit consequatur eos magnam eum.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Power-Bank.png', 0),
(75, 'Eligendi Qui Quis', NULL, NULL, 'eligendi-qui-quis', NULL, 12, 146, 1, 82.93, 0, 15, 1, 24.33, 0, 0, 'Vero ea praesentium dolore in.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ducimus dignissimos eum alias ratione numquam aut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Shuttlecock.png', 0),
(76, 'Est Aut Laboriosam Aut', NULL, NULL, 'est-aut-laboriosam-aut', NULL, 1, 147, 13, 72.16, 0, 14, 1, 98.41, 0, 0, 'Dignissimos eos libero totam et ratione sint quibusdam cumque.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ullam similique vero quis sit molestias voluptas officiis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Snowboard.png', 0),
(77, 'Nisi Excepturi Neque Incidunt', NULL, NULL, 'nisi-excepturi-neque-incidunt', NULL, 10, 148, 2, 77.74, 0, 19, 1, 35.71, 0, 0, 'Explicabo nemo maxime aut sed minima provident.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Aspernatur cumque ut id odio dignissimos consequatur dolor.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sponge.png', 0),
(78, 'Aliquam Natus Sed Ex', NULL, NULL, 'aliquam-natus-sed-ex', NULL, 5, 149, 16, 41.93, 0, 76, 1, 91.93, 0, 0, 'Voluptatem molestiae ipsum rerum tempora.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quae provident quo consequatur harum.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sports-Fashion.png', 0),
(79, 'Voluptatibus Qui', NULL, NULL, 'voluptatibus-qui', NULL, 5, 150, 19, 73.4, 0, 93, 1, 11.55, 0, 0, 'Ea iure nesciunt enim.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Animi blanditiis odio odit minus.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sunglasses.png', 0),
(80, 'Sequi Provident', NULL, NULL, 'sequi-provident', NULL, 3, 151, 4, 77.29, 0, 50, 1, 25.3, 0, 0, 'Ratione quia qui incidunt similique maiores dolor amet.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quos eum nostrum similique nostrum voluptatem voluptatem deserunt.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Toner.png', 0),
(81, 'Ab Sapiente Voluptas', NULL, NULL, 'ab-sapiente-voluptas', NULL, 1, 152, 5, 38.51, 0, 68, 1, 64.45, 0, 0, 'Et quis odit quisquam adipisci maiores similique voluptatibus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Impedit sequi aut voluptas.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Travel-Bags.png', 0),
(82, 'Reprehenderit Tenetur Temporibus Nihil', NULL, NULL, 'reprehenderit-tenetur-temporibus-nihil', NULL, 5, 153, 19, 93.68, 0, 38, 1, 59.57, 0, 0, 'Id sunt iusto in ratione iste fuga et ut.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Vero totam et sapiente consectetur doloremque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Watches.png', 0);
INSERT INTO `products` (`id`, `name`, `name_ar`, `name_bn`, `slug`, `code`, `shop_id`, `media_id`, `brand_id`, `price`, `buy_price`, `quantity`, `min_order_quantity`, `discount_price`, `discount_type`, `discount`, `short_description`, `short_description_ar`, `short_description_bn`, `description`, `description_ar`, `description_bn`, `is_active`, `is_digital`, `is_new`, `is_featured`, `is_approve`, `created_at`, `updated_at`, `unit_id`, `meta_title`, `meta_description`, `meta_keywords`, `video_id`, `deleted_at`, `is_preorder`, `expected_delivery_date`, `is_available`, `is_prepay`, `prepay_amount`, `preorder_quantity_limit`, `preorder_notice`, `is_refund`, `product_thumbnail`, `product_weight`) VALUES
(83, 'Sit Similique Omnis Temporibus', NULL, NULL, 'sit-similique-omnis-temporibus', NULL, 11, 154, 17, 59.41, 0, 79, 1, 84.81, 0, 0, 'Aut dolores labore eligendi impedit voluptas enim eum vel.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ut ducimus alias harum laborum ab aut repellendus nam.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Wickets.png', 0),
(84, 'Qui Expedita Officia', NULL, NULL, 'qui-expedita-officia', NULL, 8, 155, 8, 51.39, 0, 61, 1, 83.99, 0, 0, 'Dolorem impedit et dolorem ipsam ut quia totam quis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Nemo harum quia tempora iste vero mollitia ipsa deserunt.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Winter-Clothing.png', 0),
(85, 'Molestiae Unde Rem', NULL, NULL, 'molestiae-unde-rem', NULL, 2, 156, 11, 40.26, 0, 37, 1, 89.58, 0, 0, 'Sunt quis earum nostrum quaerat nulla accusamus sapiente.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Nemo repellat doloribus debitis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/med-2.jpg', 0),
(86, 'Voluptas Voluptatem', NULL, NULL, 'voluptas-voluptatem', NULL, 3, 157, 6, 97.61, 0, 41, 1, 23.12, 0, 0, 'Quasi aliquid molestiae dolore consequatur autem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Corporis tenetur est ducimus animi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/medic-1.jpg', 0),
(87, 'Vero Dicta Velit', NULL, NULL, 'vero-dicta-velit', NULL, 6, 158, 1, 60.06, 0, 95, 1, 54.79, 0, 0, 'Eveniet rerum libero quisquam rerum nemo maxime.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Aut quo perferendis velit fugiat inventore aut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/shoes.png', 0),
(88, 'Voluptate Est Velit', NULL, NULL, 'voluptate-est-velit', NULL, 3, 159, 16, 41.81, 0, 59, 1, 67.68, 0, 0, 'Corporis quia voluptatibus qui in quas hic molestias.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quis qui non qui molestiae.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/shorts.png', 0),
(89, 'Ratione Tenetur Ullam Mollitia', NULL, NULL, 'ratione-tenetur-ullam-mollitia', NULL, 5, 160, 2, 68.17, 0, 26, 1, 47.86, 0, 0, 'Est illo praesentium repellat odio iure.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quae facere rem placeat ipsum.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/straw-hat.png', 0),
(90, 'Quia Earum Sit Aliquam', NULL, NULL, 'quia-earum-sit-aliquam', NULL, 10, 161, 4, 79.04, 0, 66, 1, 57.42, 0, 0, 'Aut ex consectetur vitae exercitationem sunt.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Nisi officiis quo quas tenetur.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/winter-coat.png', 0),
(91, 'Et Enim Dolor Est', NULL, NULL, 'et-enim-dolor-est', NULL, 7, 162, 11, 14.2, 0, 82, 1, 88.13, 0, 0, 'Ea similique nobis molestiae facilis sed esse iusto.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Minima qui commodi quia commodi est nihil error aut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Air-Conditioner.png', 0),
(92, 'Culpa Qui Dolor Adipisci', NULL, NULL, 'culpa-qui-dolor-adipisci', NULL, 3, 163, 5, 59.68, 0, 40, 1, 81.79, 0, 0, 'Consequatur unde in voluptas iste perspiciatis dolor blanditiis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Rerum eius vitae quia unde nisi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/BOB-MARTIN-Sensitive-Skin-Shampoo-with-tea-tree-oil.png', 0),
(93, 'Libero Soluta Et', NULL, NULL, 'libero-soluta-et', NULL, 4, 164, 4, 52.39, 0, 51, 1, 78.04, 0, 0, 'Minus similique exercitationem qui dolor dolor.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Molestiae nisi sed quaerat nisi voluptas.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bags.png', 0),
(94, 'Qui Iure Quis', NULL, NULL, 'qui-iure-quis', NULL, 5, 165, 7, 74.29, 0, 17, 1, 80.64, 0, 0, 'Rerum modi qui incidunt impedit enim non sit facilis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolorem ad sapiente facilis aut fugiat sed.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Basket-ball.png', 0),
(95, 'Ut Blanditiis', NULL, NULL, 'ut-blanditiis', NULL, 7, 166, 18, 50.21, 0, 87, 1, 12.61, 0, 0, 'Alias aperiam libero consequuntur illo doloribus quibusdam perferendis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ad cumque ad nisi fugit corporis inventore hic.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bat.png', 0),
(96, 'Asperiores Et Est', NULL, NULL, 'asperiores-et-est', NULL, 1, 167, 1, 26.82, 0, 81, 1, 27.53, 0, 0, 'Sint sunt culpa eius sit mollitia atque.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Magni ut quia ipsum et corporis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Belts-&-Wallets.png', 0),
(97, 'Doloremque Odit Et Enim', NULL, NULL, 'doloremque-odit-et-enim', NULL, 3, 168, 12, 62.59, 0, 75, 1, 28.71, 0, 0, 'Id quia quia autem quia inventore dolores.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Aut in ut consequuntur est ipsam.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Blender.png', 0),
(98, 'Doloribus Provident', NULL, NULL, 'doloribus-provident', NULL, 5, 169, 19, 19.85, 0, 49, 1, 32.4, 0, 0, 'Velit deleniti facilis inventore iste eos architecto nulla.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Autem impedit dolores incidunt dolorem laboriosam ut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bluetooth-Mouse.png', 0),
(99, 'Maxime Voluptatibus', NULL, NULL, 'maxime-voluptatibus', NULL, 1, 170, 11, 21.44, 0, 37, 1, 96.25, 0, 0, 'Quia minima atque dolores dolor voluptas suscipit nisi vel.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sed aut totam omnis aut quas consequatur et.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Cosmetics-Cream.png', 0),
(100, 'Ex Asperiores Laboriosam Error', NULL, NULL, 'ex-asperiores-laboriosam-error', NULL, 12, 171, 13, 46.1, 0, 35, 1, 39.82, 0, 0, 'Nesciunt consequatur at neque quidem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Asperiores et sint qui.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Electric-Heater.png', 0),
(101, 'Dicta Laborum', NULL, NULL, 'dicta-laborum', NULL, 11, 172, 4, 68.86, 0, 81, 1, 36.24, 0, 0, 'Velit impedit velit aperiam eos.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Velit accusamus vero hic quia quasi dolor ut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Ethnic-Wear.png', 0),
(102, 'Vero Aut', NULL, NULL, 'vero-aut', NULL, 9, 173, 12, 51.04, 0, 32, 1, 27.08, 0, 0, 'Ipsam sed qui consequuntur ratione et libero commodi.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Tenetur qui eos soluta libero quisquam adipisci.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Eyeshadow.png', 0),
(103, 'Voluptatem Facilis', NULL, NULL, 'voluptatem-facilis', NULL, 9, 174, 12, 98.94, 0, 23, 1, 98.29, 0, 0, 'Provident dicta incidunt blanditiis rerum.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Est blanditiis repellendus ut est.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Facial-spray.png', 0),
(104, 'Distinctio Nihil Aspernatur Deleniti', NULL, NULL, 'distinctio-nihil-aspernatur-deleniti', NULL, 8, 175, 13, 61.01, 0, 15, 1, 65.38, 0, 0, 'Qui ratione in odio sed repellat.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Deleniti hic et et itaque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Football.png', 0),
(105, 'Incidunt Debitis', NULL, NULL, 'incidunt-debitis', NULL, 8, 176, 12, 62.8, 0, 30, 1, 20.85, 0, 0, 'Rerum qui doloribus eveniet error sint.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sunt et omnis officiis error.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Footwear.png', 0),
(106, 'Harum Molestias', NULL, NULL, 'harum-molestias', NULL, 8, 177, 7, 35.58, 0, 92, 1, 72.45, 0, 0, 'Veritatis ullam delectus iusto esse eum delectus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dicta voluptatem natus praesentium quia dolor quae.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Handbag.png', 0),
(107, 'Placeat Odit Neque', NULL, NULL, 'placeat-odit-neque', NULL, 4, 178, 8, 70.89, 0, 21, 1, 58.76, 0, 0, 'Est sapiente culpa quisquam sit dolores id dignissimos.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Commodi eos ut molestiae dolorum et.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Hockey-Stick.png', 0),
(108, 'Quo Incidunt Et Ut', NULL, NULL, 'quo-incidunt-et-ut', NULL, 6, 179, 18, 59.12, 0, 40, 1, 85.18, 0, 0, 'Nam id culpa blanditiis tempore.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Voluptates consequuntur similique deserunt voluptates.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Innerwear.png', 0),
(109, 'Fugiat Nesciunt Ad', NULL, NULL, 'fugiat-nesciunt-ad', NULL, 9, 180, 10, 88.99, 0, 2, 1, 73.42, 0, 0, 'Sit nihil beatae quo optio.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Saepe delectus labore vel commodi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Jewelry-Sets.png', 0),
(110, 'Ut Reiciendis Nostrum', NULL, NULL, 'ut-reiciendis-nostrum', NULL, 2, 181, 18, 20.86, 0, 75, 1, 74.06, 0, 0, 'Sit numquam ea et amet.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Officiis accusantium neque et ut voluptatem illum.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Lip-Gloss.png', 0),
(111, 'Nihil Porro Non Nihil', NULL, NULL, 'nihil-porro-non-nihil', NULL, 1, 182, 18, 16.64, 0, 82, 1, 97.41, 0, 0, 'Non omnis qui dolor molestiae sed.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Neque doloribus aspernatur ullam perferendis voluptas.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Margosa-oil-shampoo-food.png', 0),
(112, 'Culpa Praesentium Praesentium', NULL, NULL, 'culpa-praesentium-praesentium', NULL, 3, 183, 10, 93.14, 0, 36, 1, 72.91, 0, 0, 'Quisquam eum magni ipsa vel.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Voluptates ut eveniet et minus nobis dolorem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Mascaras.png', 0),
(113, 'Vitae Neque Qui', NULL, NULL, 'vitae-neque-qui', NULL, 5, 184, 13, 91.67, 0, 56, 1, 82.24, 0, 0, 'Ducimus minus voluptatem amet sunt quia.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Facilis dolore ut voluptatem officia cum id libero.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Men\'s-Wear.png', 0),
(114, 'Magni Omnis', NULL, NULL, 'magni-omnis', NULL, 4, 185, 18, 66.43, 0, 23, 1, 70.19, 0, 0, 'At aperiam doloremque suscipit atque exercitationem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Et et itaque perferendis deleniti.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Meow-Meow-Can-Tuna-Topping-Chicken-in-Jelly-Cat-Wet-Food.png', 0),
(115, 'Sit Aut', NULL, NULL, 'sit-aut', NULL, 9, 186, 18, 87.58, 0, 66, 1, 70.02, 0, 0, 'Dolor nihil fuga consequatur reprehenderit.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quo commodi qui animi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Microwave.png', 0),
(116, 'Praesentium Veritatis Est Eos', NULL, NULL, 'praesentium-veritatis-est-eos', NULL, 4, 187, 10, 89.44, 0, 99, 1, 91.21, 0, 0, 'Numquam sequi perspiciatis enim est ut veniam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Nemo vitae dolores ut eveniet fugit sit.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Mirror.png', 0),
(117, 'Quae Quam', NULL, NULL, 'quae-quam', NULL, 7, 188, 6, 46.66, 0, 94, 1, 75.71, 0, 0, 'Perspiciatis qui libero quidem voluptatem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Omnis veritatis voluptatum nobis possimus ut ratione.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Nail-polish.png', 0),
(118, 'Voluptatem Dolorum', NULL, NULL, 'voluptatem-dolorum', NULL, 7, 189, 6, 67, 0, 32, 1, 57.15, 0, 0, 'Consequuntur excepturi aut debitis non delectus maxime ullam.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Cupiditate numquam velit quo iure.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Plus-Size-Fashion.png', 0),
(119, 'Optio Ut Rerum', NULL, NULL, 'optio-ut-rerum', NULL, 1, 190, 18, 12.53, 0, 73, 1, 94.99, 0, 0, 'Rem laborum aut id in.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Occaecati magni necessitatibus rerum nam porro alias.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Power-Bank.png', 0),
(120, 'Officiis Quis Dolor', NULL, NULL, 'officiis-quis-dolor', NULL, 9, 191, 3, 24.03, 0, 6, 1, 47.77, 0, 0, 'Ut cupiditate vitae nemo accusantium omnis id voluptas error.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dignissimos aut animi eum esse.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:53', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Shuttlecock.png', 0),
(121, 'Et Minima', NULL, NULL, 'et-minima', NULL, 4, 192, 5, 97.76, 0, 29, 1, 88.5, 0, 0, 'Et eos ratione possimus voluptas magni delectus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Laborum porro voluptas odit error nihil consequuntur.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Snowboard.png', 0),
(122, 'Facere Animi Omnis', NULL, NULL, 'facere-animi-omnis', NULL, 12, 193, 19, 28.25, 0, 70, 1, 50.67, 0, 0, 'Nihil est autem omnis voluptatum quod.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Voluptatibus aut sequi voluptatum aut repellendus.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sponge.png', 0),
(123, 'Repudiandae Autem', NULL, NULL, 'repudiandae-autem', NULL, 5, 194, 2, 50.29, 0, 19, 1, 11.65, 0, 0, 'Officia eos enim dolor numquam aut aspernatur mollitia quia.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Molestiae commodi vero officiis tempora quam numquam cumque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sports-Fashion.png', 0),
(124, 'Omnis Labore Similique Ut', NULL, NULL, 'omnis-labore-similique-ut', NULL, 8, 195, 7, 49.26, 0, 74, 1, 76.36, 0, 0, 'Dolor quia eaque illo nihil explicabo.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Adipisci maxime dicta et blanditiis quasi praesentium perferendis.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Sunglasses.png', 0),
(125, 'Adipisci Quidem', NULL, NULL, 'adipisci-quidem', NULL, 11, 196, 19, 47.06, 0, 39, 1, 57.1, 0, 0, 'Neque porro optio nobis debitis blanditiis.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Voluptatum ducimus doloribus nemo quasi deserunt.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Toner.png', 0),
(126, 'Voluptas Expedita Est', NULL, NULL, 'voluptas-expedita-est', NULL, 2, 197, 1, 97.15, 0, 82, 1, 53.1, 0, 0, 'Error expedita ut voluptatem et earum voluptas voluptas.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Vel qui nobis quidem quis et repellat.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Travel-Bags.png', 0),
(127, 'Ratione Sint Tempora Voluptatem', NULL, NULL, 'ratione-sint-tempora-voluptatem', NULL, 3, 198, 5, 85.99, 0, 65, 1, 52.11, 0, 0, 'Eius excepturi sit hic harum et laborum dolor ex.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'In iusto dolores est minima molestiae illo.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Watches.png', 0),
(128, 'Molestiae Consequatur Aspernatur', NULL, NULL, 'molestiae-consequatur-aspernatur', NULL, 6, 199, 1, 20.17, 0, 13, 1, 20.39, 0, 0, 'Veniam temporibus aut fugit reiciendis sed assumenda.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sit earum occaecati dolor ut est doloremque sint.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Wickets.png', 0),
(129, 'Qui Quia Iure Eos', NULL, NULL, 'qui-quia-iure-eos', NULL, 12, 200, 15, 20.23, 0, 20, 1, 33.91, 0, 0, 'Eveniet veniam voluptas doloremque.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Possimus voluptatem error et et.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Winter-Clothing.png', 0),
(130, 'Voluptatem Eum', NULL, NULL, 'voluptatem-eum', NULL, 12, 201, 5, 42.38, 0, 14, 1, 43.32, 0, 0, 'Eligendi facilis enim perspiciatis est.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Id tenetur non quia eos qui omnis eligendi.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/med-2.jpg', 0),
(131, 'Quia Delectus Enim Expedita', NULL, NULL, 'quia-delectus-enim-expedita', NULL, 4, 202, 16, 86.93, 0, 8, 1, 48.16, 0, 0, 'Iusto ullam et eveniet eum fuga odio.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ea corrupti sapiente qui voluptatem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/medic-1.jpg', 0),
(132, 'Modi Quidem Enim Et', NULL, NULL, 'modi-quidem-enim-et', NULL, 3, 203, 7, 92.93, 0, 12, 1, 92.08, 0, 0, 'Sed eaque culpa labore eveniet illo.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Quasi nemo illo alias quia.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/shoes.png', 0),
(133, 'Omnis Autem', NULL, NULL, 'omnis-autem', NULL, 7, 204, 6, 94.45, 0, 17, 1, 57.01, 0, 0, 'Quo facere aut est consectetur totam provident esse et.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Nulla et sint ut minus in laudantium.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/shorts.png', 0),
(134, 'Voluptas Rerum Consequuntur', NULL, NULL, 'voluptas-rerum-consequuntur', NULL, 1, 205, 13, 29.73, 0, 81, 1, 96.22, 0, 0, 'Autem quod et aliquid ut modi maiores inventore.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Assumenda ut eveniet ut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/straw-hat.png', 0),
(135, 'Architecto Laborum Accusantium', NULL, NULL, 'architecto-laborum-accusantium', NULL, 12, 206, 10, 19.41, 0, 56, 1, 86.01, 0, 0, 'Aut animi iusto voluptatum ab.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolorum dolorem temporibus vel quia aut voluptates.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/winter-coat.png', 0),
(136, 'Aspernatur Et Ullam Aliquam', NULL, NULL, 'aspernatur-et-ullam-aliquam', NULL, 11, 207, 1, 53.26, 0, 17, 1, 66.82, 0, 0, 'Expedita non animi facilis ipsum velit.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Magnam omnis delectus saepe.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Air-Conditioner.png', 0),
(137, 'Et Ad Suscipit Repellat', NULL, NULL, 'et-ad-suscipit-repellat', NULL, 5, 208, 1, 71.15, 0, 11, 1, 40.34, 0, 0, 'Recusandae hic sit eos aperiam aut distinctio similique.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Sunt adipisci qui fuga optio unde ut neque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/BOB-MARTIN-Sensitive-Skin-Shampoo-with-tea-tree-oil.png', 0),
(138, 'Adipisci Tempore Eligendi', NULL, NULL, 'adipisci-tempore-eligendi', NULL, 6, 209, 17, 19.54, 0, 88, 1, 19.09, 0, 0, 'Officiis magni cupiditate reprehenderit.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Ut temporibus velit placeat ratione ullam possimus eius ipsam.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bags.png', 0),
(139, 'Inventore Id Atque Fugiat', NULL, NULL, 'inventore-id-atque-fugiat', NULL, 3, 210, 19, 95.07, 0, 90, 1, 24.28, 0, 0, 'Doloribus ea adipisci iure aperiam quidem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolores atque vitae quidem sint qui magni.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Basket-ball.png', 0),
(140, 'Perferendis Ut Corporis', NULL, NULL, 'perferendis-ut-corporis', NULL, 5, 211, 9, 40.55, 0, 49, 1, 85.94, 0, 0, 'Dolores sit tenetur nisi et.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Expedita voluptate aut et dolores.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bat.png', 0),
(141, 'Fuga Suscipit Eum Et', NULL, NULL, 'fuga-suscipit-eum-et', NULL, 10, 212, 17, 92.24, 0, 61, 1, 24.11, 0, 0, 'Optio autem quis ipsam iste distinctio voluptas.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolorum repudiandae neque eum numquam iusto ex.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Belts-&-Wallets.png', 0),
(142, 'Perspiciatis Molestiae Ratione Quis', NULL, NULL, 'perspiciatis-molestiae-ratione-quis', NULL, 5, 213, 18, 82.41, 0, 78, 1, 39.75, 0, 0, 'Reprehenderit nobis cumque delectus sunt nemo nobis ratione.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Velit laborum sunt est amet.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Blender.png', 0),
(143, 'Incidunt Voluptates Ipsam', NULL, NULL, 'incidunt-voluptates-ipsam', NULL, 12, 214, 3, 24.88, 0, 10, 1, 41.83, 0, 0, 'Consequatur est laudantium laborum nihil facere ab.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Voluptatum ab sequi enim doloremque.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Bluetooth-Mouse.png', 0),
(144, 'Est Tenetur Sit', NULL, NULL, 'est-tenetur-sit', NULL, 1, 215, 2, 37.71, 0, 66, 1, 36.72, 0, 0, 'Quis dolorem magni recusandae iure saepe.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolor consequatur dolorem rerum beatae.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Cosmetics-Cream.png', 0),
(145, 'Exercitationem Veritatis Quasi', NULL, NULL, 'exercitationem-veritatis-quasi', NULL, 5, 216, 12, 34.49, 0, 6, 1, 33, 0, 0, 'Iure assumenda repellat veritatis quia minus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Voluptatem odit non aut ut.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Electric-Heater.png', 0),
(146, 'Nihil Et Totam', NULL, NULL, 'nihil-et-totam', NULL, 12, 217, 17, 17.24, 0, 31, 1, 53.11, 0, 0, 'Et sint ducimus natus.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Consequuntur incidunt deleniti eveniet nostrum reprehenderit tempora quas.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Ethnic-Wear.png', 0),
(147, 'Tenetur Quidem', NULL, NULL, 'tenetur-quidem', NULL, 6, 218, 4, 33.71, 0, 43, 1, 97.74, 0, 0, 'Ipsa amet et ratione eum sequi qui.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dicta laborum velit aut magnam.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Eyeshadow.png', 0),
(148, 'Et Ducimus Voluptas', NULL, NULL, 'et-ducimus-voluptas', NULL, 11, 219, 13, 71.75, 0, 92, 1, 40.94, 0, 0, 'Alias illo sint quia vel sunt aliquid est.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Deleniti aperiam vel blanditiis exercitationem dolorum quia vero.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 8, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Facial-spray.png', 0),
(149, 'Et Molestiae Nisi Repudiandae', NULL, NULL, 'et-molestiae-nisi-repudiandae', NULL, 3, 220, 15, 94.12, 0, 66, 1, 80.17, 0, 0, 'Excepturi fugit est quaerat quis aut non illo dolorem.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Aperiam et officia blanditiis dolorem.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 1, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Football.png', 0),
(150, 'Officiis Et Sit', NULL, NULL, 'officiis-et-sit', NULL, 5, 221, 2, 65.1, 0, 90, 1, 42.06, 0, 0, 'Quia est in sunt omnis velit.', 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।', NULL, 'Dolores at rem debitis totam amet.', 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।', NULL, 0, 0, 1, 0, 1, '2026-10-13 10:34:54', '2026-10-14 17:42:59', 6, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, 0, 0.00, 1, NULL, 0, 'files/1/Items/Footwear.png', 0);

-- --------------------------------------------------------

--
-- Table structure for table `product_attachments`
--

CREATE TABLE `product_attachments` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`product_id`, `category_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 2),
(16, 2),
(17, 2),
(18, 2),
(19, 2),
(20, 2),
(21, 2),
(22, 2),
(23, 2),
(24, 2),
(25, 2),
(26, 2),
(27, 2),
(28, 2),
(29, 2),
(30, 3),
(31, 3),
(32, 3),
(33, 3),
(34, 3),
(35, 3),
(36, 3),
(37, 3),
(38, 3),
(39, 3),
(40, 3),
(41, 3),
(42, 3),
(43, 4),
(44, 4),
(45, 4),
(46, 4),
(47, 4),
(48, 4),
(49, 4),
(50, 4),
(51, 4),
(52, 4),
(53, 4),
(54, 4),
(55, 4),
(56, 4),
(57, 4),
(58, 5),
(59, 5),
(60, 5),
(61, 5),
(62, 5),
(63, 5),
(64, 5),
(65, 5),
(66, 5),
(67, 5),
(68, 5),
(69, 5),
(70, 5),
(71, 5),
(72, 6),
(73, 6),
(74, 6),
(75, 6),
(76, 6),
(77, 6),
(78, 6),
(79, 6),
(80, 6),
(81, 6),
(82, 6),
(83, 6),
(84, 6),
(85, 7),
(86, 7),
(87, 7),
(88, 7),
(89, 7),
(90, 7),
(91, 7),
(92, 7),
(93, 7),
(94, 7),
(95, 7),
(96, 7),
(97, 7),
(98, 8),
(99, 8),
(100, 8),
(101, 8),
(102, 8),
(103, 8),
(104, 8),
(105, 8),
(106, 8),
(107, 8),
(108, 8),
(109, 8),
(110, 9),
(111, 9),
(112, 9),
(113, 9),
(114, 9),
(115, 9),
(116, 9),
(117, 9),
(118, 9),
(119, 9),
(120, 9),
(121, 9),
(122, 9),
(123, 10),
(124, 10),
(125, 10),
(126, 10),
(127, 10),
(128, 10),
(129, 10),
(130, 10),
(131, 10),
(132, 10),
(133, 10),
(134, 10),
(135, 10),
(136, 10),
(137, 11),
(138, 11),
(139, 11),
(140, 11),
(141, 11),
(142, 11),
(143, 11),
(144, 11),
(145, 11),
(146, 11),
(147, 11),
(148, 11),
(149, 11),
(150, 11),
(1, 12),
(2, 13),
(3, 14),
(4, 15),
(5, 16),
(96, 12),
(96, 13),
(96, 14),
(96, 15),
(96, 16);

-- --------------------------------------------------------

--
-- Table structure for table `product_colors`
--

CREATE TABLE `product_colors` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `color_id` bigint(20) UNSIGNED NOT NULL,
  `price` double DEFAULT 0,
  `img` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `product_colors`
--

INSERT INTO `product_colors` (`product_id`, `color_id`, `price`, `img`) VALUES
(1, 4, 0, NULL),
(1, 5, 0, NULL),
(1, 7, 0, NULL),
(2, 3, 0, NULL),
(2, 5, 0, NULL),
(2, 12, 0, NULL),
(3, 2, 0, NULL),
(3, 9, 0, NULL),
(3, 12, 0, NULL),
(4, 3, 0, NULL),
(4, 6, 0, NULL),
(4, 9, 0, NULL),
(5, 1, 0, NULL),
(5, 2, 0, NULL),
(5, 3, 0, NULL),
(6, 7, 0, NULL),
(6, 9, 0, NULL),
(6, 10, 0, NULL),
(7, 4, 0, NULL),
(7, 8, 0, NULL),
(7, 12, 0, NULL),
(8, 4, 0, NULL),
(8, 10, 0, NULL),
(8, 11, 0, NULL),
(9, 7, 0, NULL),
(9, 8, 0, NULL),
(9, 9, 0, NULL),
(10, 2, 0, NULL),
(10, 6, 0, NULL),
(10, 9, 0, NULL),
(11, 7, 0, NULL),
(11, 10, 0, NULL),
(11, 12, 0, NULL),
(12, 4, 0, NULL),
(12, 11, 0, NULL),
(12, 12, 0, NULL),
(13, 2, 0, NULL),
(13, 9, 0, NULL),
(13, 11, 0, NULL),
(14, 2, 0, NULL),
(14, 5, 0, NULL),
(14, 10, 0, NULL),
(15, 6, 0, NULL),
(15, 8, 0, NULL),
(15, 10, 0, NULL),
(16, 2, 0, NULL),
(16, 5, 0, NULL),
(16, 11, 0, NULL),
(17, 4, 0, NULL),
(17, 5, 0, NULL),
(17, 8, 0, NULL),
(18, 1, 0, NULL),
(18, 8, 0, NULL),
(18, 12, 0, NULL),
(19, 3, 0, NULL),
(19, 4, 0, NULL),
(19, 7, 0, NULL),
(20, 4, 0, NULL),
(20, 7, 0, NULL),
(20, 10, 0, NULL),
(21, 7, 0, NULL),
(21, 8, 0, NULL),
(21, 10, 0, NULL),
(22, 5, 0, NULL),
(22, 10, 0, NULL),
(22, 12, 0, NULL),
(23, 2, 0, NULL),
(23, 6, 0, NULL),
(23, 10, 0, NULL),
(24, 3, 0, NULL),
(24, 5, 0, NULL),
(24, 6, 0, NULL),
(25, 1, 0, NULL),
(25, 5, 0, NULL),
(25, 7, 0, NULL),
(26, 1, 0, NULL),
(26, 7, 0, NULL),
(26, 11, 0, NULL),
(27, 1, 0, NULL),
(27, 2, 0, NULL),
(27, 4, 0, NULL),
(28, 1, 0, NULL),
(28, 7, 0, NULL),
(28, 8, 0, NULL),
(29, 2, 0, NULL),
(29, 4, 0, NULL),
(29, 12, 0, NULL),
(30, 3, 0, NULL),
(30, 8, 0, NULL),
(30, 11, 0, NULL),
(31, 2, 0, NULL),
(31, 3, 0, NULL),
(31, 8, 0, NULL),
(32, 5, 0, NULL),
(32, 10, 0, NULL),
(32, 11, 0, NULL),
(33, 5, 0, NULL),
(33, 10, 0, NULL),
(33, 11, 0, NULL),
(34, 3, 0, NULL),
(34, 8, 0, NULL),
(34, 12, 0, NULL),
(35, 1, 0, NULL),
(35, 3, 0, NULL),
(35, 6, 0, NULL),
(36, 1, 0, NULL),
(36, 5, 0, NULL),
(36, 11, 0, NULL),
(37, 1, 0, NULL),
(37, 2, 0, NULL),
(37, 11, 0, NULL),
(38, 7, 0, NULL),
(38, 8, 0, NULL),
(38, 10, 0, NULL),
(39, 1, 0, NULL),
(39, 8, 0, NULL),
(39, 10, 0, NULL),
(40, 6, 0, NULL),
(40, 7, 0, NULL),
(40, 12, 0, NULL),
(41, 4, 0, NULL),
(41, 7, 0, NULL),
(41, 9, 0, NULL),
(42, 6, 0, NULL),
(42, 8, 0, NULL),
(42, 11, 0, NULL),
(43, 1, 0, NULL),
(43, 8, 0, NULL),
(43, 11, 0, NULL),
(44, 4, 0, NULL),
(44, 8, 0, NULL),
(44, 10, 0, NULL),
(45, 3, 0, NULL),
(45, 4, 0, NULL),
(45, 7, 0, NULL),
(46, 6, 0, NULL),
(46, 8, 0, NULL),
(46, 9, 0, NULL),
(47, 2, 0, NULL),
(47, 5, 0, NULL),
(47, 9, 0, NULL),
(48, 6, 0, NULL),
(48, 7, 0, NULL),
(48, 10, 0, NULL),
(49, 2, 0, NULL),
(49, 6, 0, NULL),
(49, 9, 0, NULL),
(50, 2, 0, NULL),
(50, 5, 0, NULL),
(50, 7, 0, NULL),
(51, 3, 0, NULL),
(51, 4, 0, NULL),
(51, 6, 0, NULL),
(52, 2, 0, NULL),
(52, 4, 0, NULL),
(52, 6, 0, NULL),
(53, 1, 0, NULL),
(53, 9, 0, NULL),
(53, 11, 0, NULL),
(54, 2, 0, NULL),
(54, 3, 0, NULL),
(54, 7, 0, NULL),
(55, 5, 0, NULL),
(55, 7, 0, NULL),
(55, 8, 0, NULL),
(56, 4, 0, NULL),
(56, 5, 0, NULL),
(56, 7, 0, NULL),
(57, 2, 0, NULL),
(57, 3, 0, NULL),
(57, 12, 0, NULL),
(58, 3, 0, NULL),
(58, 5, 0, NULL),
(58, 8, 0, NULL),
(59, 3, 0, NULL),
(59, 5, 0, NULL),
(59, 11, 0, NULL),
(60, 1, 0, NULL),
(60, 2, 0, NULL),
(60, 8, 0, NULL),
(61, 2, 0, NULL),
(61, 4, 0, NULL),
(61, 9, 0, NULL),
(62, 1, 0, NULL),
(62, 2, 0, NULL),
(62, 9, 0, NULL),
(63, 3, 0, NULL),
(63, 8, 0, NULL),
(63, 9, 0, NULL),
(64, 3, 0, NULL),
(64, 11, 0, NULL),
(64, 12, 0, NULL),
(65, 3, 0, NULL),
(65, 9, 0, NULL),
(65, 11, 0, NULL),
(66, 2, 0, NULL),
(66, 10, 0, NULL),
(66, 12, 0, NULL),
(67, 6, 0, NULL),
(67, 10, 0, NULL),
(67, 12, 0, NULL),
(68, 3, 0, NULL),
(68, 8, 0, NULL),
(68, 11, 0, NULL),
(69, 3, 0, NULL),
(69, 5, 0, NULL),
(69, 8, 0, NULL),
(70, 1, 0, NULL),
(70, 11, 0, NULL),
(70, 12, 0, NULL),
(71, 8, 0, NULL),
(71, 10, 0, NULL),
(71, 12, 0, NULL),
(72, 7, 0, NULL),
(72, 9, 0, NULL),
(72, 10, 0, NULL),
(73, 3, 0, NULL),
(73, 5, 0, NULL),
(73, 11, 0, NULL),
(74, 1, 0, NULL),
(74, 8, 0, NULL),
(74, 11, 0, NULL),
(75, 3, 0, NULL),
(75, 5, 0, NULL),
(75, 6, 0, NULL),
(76, 1, 0, NULL),
(76, 5, 0, NULL),
(76, 11, 0, NULL),
(77, 3, 0, NULL),
(77, 7, 0, NULL),
(77, 12, 0, NULL),
(78, 6, 0, NULL),
(78, 10, 0, NULL),
(78, 11, 0, NULL),
(79, 8, 0, NULL),
(79, 9, 0, NULL),
(79, 10, 0, NULL),
(80, 1, 0, NULL),
(80, 2, 0, NULL),
(80, 5, 0, NULL),
(81, 3, 0, NULL),
(81, 6, 0, NULL),
(81, 11, 0, NULL),
(82, 4, 0, NULL),
(82, 6, 0, NULL),
(82, 12, 0, NULL),
(83, 5, 0, NULL),
(83, 6, 0, NULL),
(83, 10, 0, NULL),
(84, 3, 0, NULL),
(84, 5, 0, NULL),
(84, 8, 0, NULL),
(85, 2, 0, NULL),
(85, 9, 0, NULL),
(85, 12, 0, NULL),
(86, 1, 0, NULL),
(86, 7, 0, NULL),
(86, 9, 0, NULL),
(87, 6, 0, NULL),
(87, 8, 0, NULL),
(87, 12, 0, NULL),
(88, 3, 0, NULL),
(88, 7, 0, NULL),
(88, 11, 0, NULL),
(89, 3, 0, NULL),
(89, 5, 0, NULL),
(89, 6, 0, NULL),
(90, 4, 0, NULL),
(90, 5, 0, NULL),
(90, 9, 0, NULL),
(91, 9, 0, NULL),
(91, 10, 0, NULL),
(91, 12, 0, NULL),
(92, 4, 0, NULL),
(92, 5, 0, NULL),
(92, 10, 0, NULL),
(93, 2, 0, NULL),
(93, 3, 0, NULL),
(93, 7, 0, NULL),
(94, 5, 0, NULL),
(94, 7, 0, NULL),
(94, 9, 0, NULL),
(95, 8, 0, NULL),
(95, 9, 0, NULL),
(95, 10, 0, NULL),
(96, 9, 0, NULL),
(96, 10, 0, NULL),
(96, 12, 0, NULL),
(97, 3, 0, NULL),
(97, 7, 0, NULL),
(97, 8, 0, NULL),
(98, 1, 0, NULL),
(98, 3, 0, NULL),
(98, 11, 0, NULL),
(99, 6, 0, NULL),
(99, 10, 0, NULL),
(99, 12, 0, NULL),
(100, 4, 0, NULL),
(100, 8, 0, NULL),
(100, 9, 0, NULL),
(101, 2, 0, NULL),
(101, 7, 0, NULL),
(101, 8, 0, NULL),
(102, 2, 0, NULL),
(102, 5, 0, NULL),
(102, 10, 0, NULL),
(103, 4, 0, NULL),
(103, 8, 0, NULL),
(103, 10, 0, NULL),
(104, 4, 0, NULL),
(104, 5, 0, NULL),
(104, 9, 0, NULL),
(105, 3, 0, NULL),
(105, 4, 0, NULL),
(105, 8, 0, NULL),
(106, 1, 0, NULL),
(106, 2, 0, NULL),
(106, 6, 0, NULL),
(107, 2, 0, NULL),
(107, 6, 0, NULL),
(107, 7, 0, NULL),
(108, 5, 0, NULL),
(108, 11, 0, NULL),
(108, 12, 0, NULL),
(109, 4, 0, NULL),
(109, 6, 0, NULL),
(109, 12, 0, NULL),
(110, 2, 0, NULL),
(110, 5, 0, NULL),
(110, 6, 0, NULL),
(111, 2, 0, NULL),
(111, 4, 0, NULL),
(111, 12, 0, NULL),
(112, 3, 0, NULL),
(112, 7, 0, NULL),
(112, 11, 0, NULL),
(113, 4, 0, NULL),
(113, 7, 0, NULL),
(113, 12, 0, NULL),
(114, 4, 0, NULL),
(114, 7, 0, NULL),
(114, 10, 0, NULL),
(115, 2, 0, NULL),
(115, 8, 0, NULL),
(115, 12, 0, NULL),
(116, 3, 0, NULL),
(116, 6, 0, NULL),
(116, 11, 0, NULL),
(117, 3, 0, NULL),
(117, 9, 0, NULL),
(117, 11, 0, NULL),
(118, 6, 0, NULL),
(118, 10, 0, NULL),
(118, 12, 0, NULL),
(119, 1, 0, NULL),
(119, 7, 0, NULL),
(119, 10, 0, NULL),
(120, 2, 0, NULL),
(120, 8, 0, NULL),
(120, 11, 0, NULL),
(121, 1, 0, NULL),
(121, 6, 0, NULL),
(121, 9, 0, NULL),
(122, 8, 0, NULL),
(122, 9, 0, NULL),
(122, 11, 0, NULL),
(123, 3, 0, NULL),
(123, 9, 0, NULL),
(123, 12, 0, NULL),
(124, 1, 0, NULL),
(124, 4, 0, NULL),
(124, 7, 0, NULL),
(125, 4, 0, NULL),
(125, 10, 0, NULL),
(125, 11, 0, NULL),
(126, 4, 0, NULL),
(126, 8, 0, NULL),
(126, 12, 0, NULL),
(127, 6, 0, NULL),
(127, 9, 0, NULL),
(127, 10, 0, NULL),
(128, 5, 0, NULL),
(128, 6, 0, NULL),
(128, 8, 0, NULL),
(129, 6, 0, NULL),
(129, 7, 0, NULL),
(129, 9, 0, NULL),
(130, 1, 0, NULL),
(130, 4, 0, NULL),
(130, 8, 0, NULL),
(131, 4, 0, NULL),
(131, 5, 0, NULL),
(131, 7, 0, NULL),
(132, 6, 0, NULL),
(132, 7, 0, NULL),
(132, 12, 0, NULL),
(133, 2, 0, NULL),
(133, 4, 0, NULL),
(133, 12, 0, NULL),
(134, 3, 0, NULL),
(134, 4, 0, NULL),
(134, 5, 0, NULL),
(135, 2, 0, NULL),
(135, 6, 0, NULL),
(135, 8, 0, NULL),
(136, 1, 0, NULL),
(136, 8, 0, NULL),
(136, 11, 0, NULL),
(137, 10, 0, NULL),
(137, 11, 0, NULL),
(137, 12, 0, NULL),
(138, 1, 0, NULL),
(138, 4, 0, NULL),
(138, 5, 0, NULL),
(139, 2, 0, NULL),
(139, 7, 0, NULL),
(139, 12, 0, NULL),
(140, 6, 0, NULL),
(140, 11, 0, NULL),
(140, 12, 0, NULL),
(141, 5, 0, NULL),
(141, 6, 0, NULL),
(141, 10, 0, NULL),
(142, 6, 0, NULL),
(142, 11, 0, NULL),
(142, 12, 0, NULL),
(143, 8, 0, NULL),
(143, 9, 0, NULL),
(143, 11, 0, NULL),
(144, 1, 0, NULL),
(144, 6, 0, NULL),
(144, 7, 0, NULL),
(145, 3, 0, NULL),
(145, 4, 0, NULL),
(145, 8, 0, NULL),
(146, 9, 0, NULL),
(146, 10, 0, NULL),
(146, 11, 0, NULL),
(147, 3, 0, NULL),
(147, 9, 0, NULL),
(147, 12, 0, NULL),
(148, 1, 0, NULL),
(148, 3, 0, NULL),
(148, 7, 0, NULL),
(149, 2, 0, NULL),
(149, 8, 0, NULL),
(149, 11, 0, NULL),
(150, 3, 0, NULL),
(150, 6, 0, NULL),
(150, 8, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_licenses`
--

CREATE TABLE `product_licenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_license` text DEFAULT NULL,
  `is_used` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_search_logs`
--

CREATE TABLE `product_search_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `keyword` varchar(255) NOT NULL,
  `total_search` bigint(20) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `product_search_logs`
--

INSERT INTO `product_search_logs` (`id`, `keyword`, `total_search`, `created_at`, `updated_at`) VALUES
(1, 'Nihil Porro Non Nihil', 3, '2026-10-14 06:18:38', '2026-10-14 07:07:50');

-- --------------------------------------------------------

--
-- Table structure for table `product_sizes`
--

CREATE TABLE `product_sizes` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `size_id` bigint(20) UNSIGNED NOT NULL,
  `price` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `product_sizes`
--

INSERT INTO `product_sizes` (`product_id`, `size_id`, `price`) VALUES
(1, 1, NULL),
(1, 3, NULL),
(1, 4, NULL),
(1, 5, NULL),
(2, 1, NULL),
(2, 3, NULL),
(2, 4, NULL),
(2, 6, NULL),
(3, 3, NULL),
(3, 4, NULL),
(3, 5, NULL),
(3, 6, NULL),
(4, 2, NULL),
(4, 3, NULL),
(4, 4, NULL),
(4, 6, NULL),
(5, 1, NULL),
(5, 2, NULL),
(5, 4, NULL),
(5, 6, NULL),
(6, 1, NULL),
(6, 2, NULL),
(6, 5, NULL),
(6, 6, NULL),
(7, 1, NULL),
(7, 2, NULL),
(7, 5, NULL),
(7, 6, NULL),
(8, 2, NULL),
(8, 4, NULL),
(8, 5, NULL),
(8, 6, NULL),
(9, 1, NULL),
(9, 3, NULL),
(9, 5, NULL),
(9, 6, NULL),
(10, 1, NULL),
(10, 2, NULL),
(10, 4, NULL),
(10, 6, NULL),
(11, 1, NULL),
(11, 2, NULL),
(11, 4, NULL),
(11, 6, NULL),
(12, 3, NULL),
(12, 4, NULL),
(12, 5, NULL),
(12, 6, NULL),
(13, 1, NULL),
(13, 2, NULL),
(13, 3, NULL),
(13, 5, NULL),
(14, 1, NULL),
(14, 3, NULL),
(14, 4, NULL),
(14, 6, NULL),
(15, 1, NULL),
(15, 3, NULL),
(15, 5, NULL),
(15, 6, NULL),
(16, 1, NULL),
(16, 2, NULL),
(16, 4, NULL),
(16, 5, NULL),
(17, 1, NULL),
(17, 3, NULL),
(17, 5, NULL),
(17, 6, NULL),
(18, 1, NULL),
(18, 4, NULL),
(18, 5, NULL),
(18, 6, NULL),
(19, 1, NULL),
(19, 3, NULL),
(19, 5, NULL),
(19, 6, NULL),
(20, 1, NULL),
(20, 2, NULL),
(20, 5, NULL),
(20, 6, NULL),
(21, 1, NULL),
(21, 2, NULL),
(21, 3, NULL),
(21, 4, NULL),
(22, 2, NULL),
(22, 3, NULL),
(22, 4, NULL),
(22, 6, NULL),
(23, 1, NULL),
(23, 2, NULL),
(23, 5, NULL),
(23, 6, NULL),
(24, 1, NULL),
(24, 2, NULL),
(24, 5, NULL),
(24, 6, NULL),
(25, 2, NULL),
(25, 4, NULL),
(25, 5, NULL),
(25, 6, NULL),
(26, 3, NULL),
(26, 4, NULL),
(26, 5, NULL),
(26, 6, NULL),
(27, 1, NULL),
(27, 2, NULL),
(27, 3, NULL),
(27, 5, NULL),
(28, 1, NULL),
(28, 3, NULL),
(28, 4, NULL),
(28, 6, NULL),
(29, 1, NULL),
(29, 3, NULL),
(29, 4, NULL),
(29, 6, NULL),
(30, 2, NULL),
(30, 3, NULL),
(30, 5, NULL),
(30, 6, NULL),
(31, 1, NULL),
(31, 3, NULL),
(31, 5, NULL),
(31, 6, NULL),
(32, 2, NULL),
(32, 3, NULL),
(32, 5, NULL),
(32, 6, NULL),
(33, 1, NULL),
(33, 3, NULL),
(33, 4, NULL),
(33, 5, NULL),
(34, 3, NULL),
(34, 4, NULL),
(34, 5, NULL),
(34, 6, NULL),
(35, 1, NULL),
(35, 3, NULL),
(35, 4, NULL),
(35, 6, NULL),
(36, 1, NULL),
(36, 3, NULL),
(36, 4, NULL),
(36, 5, NULL),
(37, 1, NULL),
(37, 4, NULL),
(37, 5, NULL),
(37, 6, NULL),
(38, 1, NULL),
(38, 3, NULL),
(38, 5, NULL),
(38, 6, NULL),
(39, 1, NULL),
(39, 2, NULL),
(39, 5, NULL),
(39, 6, NULL),
(40, 1, NULL),
(40, 2, NULL),
(40, 4, NULL),
(40, 5, NULL),
(41, 1, NULL),
(41, 3, NULL),
(41, 4, NULL),
(41, 5, NULL),
(42, 1, NULL),
(42, 2, NULL),
(42, 4, NULL),
(42, 5, NULL),
(43, 3, NULL),
(43, 4, NULL),
(43, 5, NULL),
(43, 6, NULL),
(44, 2, NULL),
(44, 4, NULL),
(44, 5, NULL),
(44, 6, NULL),
(45, 1, NULL),
(45, 3, NULL),
(45, 4, NULL),
(45, 6, NULL),
(46, 1, NULL),
(46, 3, NULL),
(46, 4, NULL),
(46, 6, NULL),
(47, 1, NULL),
(47, 3, NULL),
(47, 5, NULL),
(47, 6, NULL),
(48, 1, NULL),
(48, 2, NULL),
(48, 4, NULL),
(48, 6, NULL),
(49, 1, NULL),
(49, 2, NULL),
(49, 4, NULL),
(49, 6, NULL),
(50, 1, NULL),
(50, 4, NULL),
(50, 5, NULL),
(50, 6, NULL),
(51, 2, NULL),
(51, 3, NULL),
(51, 4, NULL),
(51, 5, NULL),
(52, 1, NULL),
(52, 3, NULL),
(52, 4, NULL),
(52, 6, NULL),
(53, 3, NULL),
(53, 4, NULL),
(53, 5, NULL),
(53, 6, NULL),
(54, 1, NULL),
(54, 2, NULL),
(54, 5, NULL),
(54, 6, NULL),
(55, 1, NULL),
(55, 3, NULL),
(55, 4, NULL),
(55, 6, NULL),
(56, 1, NULL),
(56, 2, NULL),
(56, 5, NULL),
(56, 6, NULL),
(57, 1, NULL),
(57, 2, NULL),
(57, 5, NULL),
(57, 6, NULL),
(58, 1, NULL),
(58, 2, NULL),
(58, 3, NULL),
(58, 5, NULL),
(59, 1, NULL),
(59, 2, NULL),
(59, 3, NULL),
(59, 6, NULL),
(60, 2, NULL),
(60, 3, NULL),
(60, 4, NULL),
(60, 5, NULL),
(61, 2, NULL),
(61, 3, NULL),
(61, 4, NULL),
(61, 5, NULL),
(62, 1, NULL),
(62, 2, NULL),
(62, 3, NULL),
(62, 6, NULL),
(63, 1, NULL),
(63, 2, NULL),
(63, 3, NULL),
(63, 6, NULL),
(64, 3, NULL),
(64, 4, NULL),
(64, 5, NULL),
(64, 6, NULL),
(65, 1, NULL),
(65, 2, NULL),
(65, 3, NULL),
(65, 6, NULL),
(66, 1, NULL),
(66, 4, NULL),
(66, 5, NULL),
(66, 6, NULL),
(67, 2, NULL),
(67, 3, NULL),
(67, 4, NULL),
(67, 6, NULL),
(68, 1, NULL),
(68, 2, NULL),
(68, 4, NULL),
(68, 5, NULL),
(69, 1, NULL),
(69, 2, NULL),
(69, 3, NULL),
(69, 5, NULL),
(70, 2, NULL),
(70, 3, NULL),
(70, 5, NULL),
(70, 6, NULL),
(71, 3, NULL),
(71, 4, NULL),
(71, 5, NULL),
(71, 6, NULL),
(72, 2, NULL),
(72, 4, NULL),
(72, 5, NULL),
(72, 6, NULL),
(73, 1, NULL),
(73, 2, NULL),
(73, 3, NULL),
(73, 5, NULL),
(74, 1, NULL),
(74, 3, NULL),
(74, 4, NULL),
(74, 6, NULL),
(75, 1, NULL),
(75, 2, NULL),
(75, 3, NULL),
(75, 5, NULL),
(76, 1, NULL),
(76, 2, NULL),
(76, 3, NULL),
(76, 6, NULL),
(77, 2, NULL),
(77, 4, NULL),
(77, 5, NULL),
(77, 6, NULL),
(78, 1, NULL),
(78, 2, NULL),
(78, 5, NULL),
(78, 6, NULL),
(79, 2, NULL),
(79, 3, NULL),
(79, 4, NULL),
(79, 6, NULL),
(80, 1, NULL),
(80, 3, NULL),
(80, 4, NULL),
(80, 6, NULL),
(81, 1, NULL),
(81, 3, NULL),
(81, 5, NULL),
(81, 6, NULL),
(82, 3, NULL),
(82, 4, NULL),
(82, 5, NULL),
(82, 6, NULL),
(83, 1, NULL),
(83, 2, NULL),
(83, 4, NULL),
(83, 6, NULL),
(84, 1, NULL),
(84, 2, NULL),
(84, 3, NULL),
(84, 6, NULL),
(85, 2, NULL),
(85, 3, NULL),
(85, 5, NULL),
(85, 6, NULL),
(86, 3, NULL),
(86, 4, NULL),
(86, 5, NULL),
(86, 6, NULL),
(87, 1, NULL),
(87, 2, NULL),
(87, 4, NULL),
(87, 6, NULL),
(88, 1, NULL),
(88, 2, NULL),
(88, 3, NULL),
(88, 4, NULL),
(89, 2, NULL),
(89, 3, NULL),
(89, 4, NULL),
(89, 5, NULL),
(90, 2, NULL),
(90, 3, NULL),
(90, 5, NULL),
(90, 6, NULL),
(91, 2, NULL),
(91, 3, NULL),
(91, 4, NULL),
(91, 6, NULL),
(92, 2, NULL),
(92, 3, NULL),
(92, 5, NULL),
(92, 6, NULL),
(93, 3, NULL),
(93, 4, NULL),
(93, 5, NULL),
(93, 6, NULL),
(94, 1, NULL),
(94, 3, NULL),
(94, 4, NULL),
(94, 6, NULL),
(95, 2, NULL),
(95, 3, NULL),
(95, 5, NULL),
(95, 6, NULL),
(96, 1, NULL),
(96, 2, NULL),
(96, 4, NULL),
(96, 5, NULL),
(97, 3, NULL),
(97, 4, NULL),
(97, 5, NULL),
(97, 6, NULL),
(98, 2, NULL),
(98, 3, NULL),
(98, 4, NULL),
(98, 5, NULL),
(99, 1, NULL),
(99, 2, NULL),
(99, 3, NULL),
(99, 6, NULL),
(100, 1, NULL),
(100, 2, NULL),
(100, 3, NULL),
(100, 5, NULL),
(101, 1, NULL),
(101, 2, NULL),
(101, 3, NULL),
(101, 6, NULL),
(102, 1, NULL),
(102, 3, NULL),
(102, 4, NULL),
(102, 6, NULL),
(103, 1, NULL),
(103, 2, NULL),
(103, 3, NULL),
(103, 5, NULL),
(104, 1, NULL),
(104, 2, NULL),
(104, 3, NULL),
(104, 5, NULL),
(105, 2, NULL),
(105, 3, NULL),
(105, 4, NULL),
(105, 6, NULL),
(106, 1, NULL),
(106, 2, NULL),
(106, 3, NULL),
(106, 5, NULL),
(107, 1, NULL),
(107, 2, NULL),
(107, 3, NULL),
(107, 5, NULL),
(108, 1, NULL),
(108, 2, NULL),
(108, 3, NULL),
(108, 5, NULL),
(109, 1, NULL),
(109, 2, NULL),
(109, 3, NULL),
(109, 5, NULL),
(110, 1, NULL),
(110, 2, NULL),
(110, 5, NULL),
(110, 6, NULL),
(111, 1, NULL),
(111, 2, NULL),
(111, 5, NULL),
(111, 6, NULL),
(112, 3, NULL),
(112, 4, NULL),
(112, 5, NULL),
(112, 6, NULL),
(113, 3, NULL),
(113, 4, NULL),
(113, 5, NULL),
(113, 6, NULL),
(114, 2, NULL),
(114, 3, NULL),
(114, 4, NULL),
(114, 6, NULL),
(115, 1, NULL),
(115, 4, NULL),
(115, 5, NULL),
(115, 6, NULL),
(116, 2, NULL),
(116, 3, NULL),
(116, 5, NULL),
(116, 6, NULL),
(117, 1, NULL),
(117, 2, NULL),
(117, 4, NULL),
(117, 6, NULL),
(118, 1, NULL),
(118, 2, NULL),
(118, 3, NULL),
(118, 5, NULL),
(119, 2, NULL),
(119, 4, NULL),
(119, 5, NULL),
(119, 6, NULL),
(120, 1, NULL),
(120, 2, NULL),
(120, 3, NULL),
(120, 5, NULL),
(121, 2, NULL),
(121, 3, NULL),
(121, 4, NULL),
(121, 5, NULL),
(122, 1, NULL),
(122, 3, NULL),
(122, 4, NULL),
(122, 6, NULL),
(123, 1, NULL),
(123, 2, NULL),
(123, 4, NULL),
(123, 6, NULL),
(124, 1, NULL),
(124, 3, NULL),
(124, 5, NULL),
(124, 6, NULL),
(125, 1, NULL),
(125, 3, NULL),
(125, 5, NULL),
(125, 6, NULL),
(126, 2, NULL),
(126, 3, NULL),
(126, 4, NULL),
(126, 6, NULL),
(127, 1, NULL),
(127, 3, NULL),
(127, 4, NULL),
(127, 6, NULL),
(128, 1, NULL),
(128, 2, NULL),
(128, 4, NULL),
(128, 6, NULL),
(129, 2, NULL),
(129, 3, NULL),
(129, 4, NULL),
(129, 5, NULL),
(130, 2, NULL),
(130, 4, NULL),
(130, 5, NULL),
(130, 6, NULL),
(131, 1, NULL),
(131, 2, NULL),
(131, 3, NULL),
(131, 6, NULL),
(132, 2, NULL),
(132, 3, NULL),
(132, 4, NULL),
(132, 5, NULL),
(133, 1, NULL),
(133, 2, NULL),
(133, 3, NULL),
(133, 5, NULL),
(134, 2, NULL),
(134, 3, NULL),
(134, 5, NULL),
(134, 6, NULL),
(135, 1, NULL),
(135, 3, NULL),
(135, 5, NULL),
(135, 6, NULL),
(136, 1, NULL),
(136, 2, NULL),
(136, 5, NULL),
(136, 6, NULL),
(137, 1, NULL),
(137, 3, NULL),
(137, 4, NULL),
(137, 5, NULL),
(138, 1, NULL),
(138, 2, NULL),
(138, 3, NULL),
(138, 5, NULL),
(139, 1, NULL),
(139, 2, NULL),
(139, 3, NULL),
(139, 4, NULL),
(140, 1, NULL),
(140, 2, NULL),
(140, 3, NULL),
(140, 6, NULL),
(141, 1, NULL),
(141, 3, NULL),
(141, 5, NULL),
(141, 6, NULL),
(142, 1, NULL),
(142, 2, NULL),
(142, 3, NULL),
(142, 6, NULL),
(143, 1, NULL),
(143, 2, NULL),
(143, 5, NULL),
(143, 6, NULL),
(144, 2, NULL),
(144, 3, NULL),
(144, 4, NULL),
(144, 6, NULL),
(145, 2, NULL),
(145, 3, NULL),
(145, 5, NULL),
(145, 6, NULL),
(146, 1, NULL),
(146, 2, NULL),
(146, 4, NULL),
(146, 5, NULL),
(147, 2, NULL),
(147, 3, NULL),
(147, 4, NULL),
(147, 6, NULL),
(148, 2, NULL),
(148, 4, NULL),
(148, 5, NULL),
(148, 6, NULL),
(149, 1, NULL),
(149, 2, NULL),
(149, 3, NULL),
(149, 4, NULL),
(150, 1, NULL),
(150, 2, NULL),
(150, 3, NULL),
(150, 6, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_skus`
--

CREATE TABLE `product_skus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_product_id` bigint(20) UNSIGNED NOT NULL,
  `in_stock` tinyint(1) NOT NULL DEFAULT 1,
  `sku` varchar(255) DEFAULT NULL,
  `price` double DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_stock_outs`
--

CREATE TABLE `product_stock_outs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `product_stock_outs`
--

INSERT INTO `product_stock_outs` (`id`, `order_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 93, 111, 1, '2026-10-14 05:49:04', '2026-10-14 05:49:04');

-- --------------------------------------------------------

--
-- Table structure for table `product_subcategories`
--

CREATE TABLE `product_subcategories` (
  `sub_category_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `product_subcategories`
--

INSERT INTO `product_subcategories` (`sub_category_id`, `product_id`) VALUES
(6, 1),
(6, 2),
(6, 3),
(6, 4),
(6, 5),
(3, 6),
(3, 7),
(3, 8),
(3, 9),
(3, 10),
(11, 11),
(11, 12),
(11, 13),
(11, 14),
(23, 15),
(23, 16),
(23, 17),
(23, 18),
(23, 19),
(16, 20),
(16, 21),
(16, 22),
(16, 23),
(16, 24),
(29, 25),
(29, 26),
(29, 27),
(29, 28),
(29, 29),
(32, 30),
(32, 31),
(32, 32),
(32, 33),
(44, 34),
(44, 35),
(44, 36),
(44, 37),
(44, 38),
(36, 39),
(36, 40),
(36, 41),
(36, 42),
(48, 43),
(48, 44),
(48, 45),
(48, 46),
(48, 47),
(47, 48),
(47, 49),
(47, 50),
(47, 51),
(47, 52),
(54, 53),
(54, 54),
(54, 55),
(54, 56),
(54, 57),
(63, 58),
(63, 59),
(63, 60),
(63, 61),
(63, 62),
(65, 63),
(65, 64),
(65, 65),
(65, 66),
(66, 67),
(66, 68),
(66, 69),
(66, 70),
(66, 71),
(85, 72),
(85, 73),
(85, 74),
(85, 75),
(84, 76),
(84, 77),
(84, 78),
(84, 79),
(84, 80),
(81, 81),
(81, 82),
(81, 83),
(81, 84),
(103, 85),
(103, 86),
(103, 87),
(103, 88),
(103, 89),
(102, 90),
(102, 91),
(102, 92),
(102, 93),
(104, 94),
(104, 95),
(104, 96),
(104, 97),
(118, 98),
(118, 99),
(118, 100),
(118, 101),
(120, 102),
(120, 103),
(120, 104),
(120, 105),
(109, 106),
(109, 107),
(109, 108),
(109, 109),
(124, 110),
(124, 111),
(124, 112),
(124, 113),
(134, 114),
(134, 115),
(134, 116),
(134, 117),
(134, 118),
(129, 119),
(129, 120),
(129, 121),
(129, 122),
(137, 123),
(137, 124),
(137, 125),
(137, 126),
(137, 127),
(143, 128),
(143, 129),
(143, 130),
(143, 131),
(149, 132),
(149, 133),
(149, 134),
(149, 135),
(149, 136),
(164, 137),
(164, 138),
(164, 139),
(164, 140),
(164, 141),
(29, 142),
(29, 143),
(29, 144),
(29, 145),
(157, 146),
(157, 147),
(157, 148),
(157, 149),
(157, 150);

-- --------------------------------------------------------

--
-- Table structure for table `product_thumbnails`
--

CREATE TABLE `product_thumbnails` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_translations`
--

CREATE TABLE `product_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `lang` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_units`
--

CREATE TABLE `product_units` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `unit_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_vat_taxes`
--

CREATE TABLE `product_vat_taxes` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `vat_tax_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_code` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` double DEFAULT 0,
  `paid_amount` double DEFAULT 0,
  `total_product` int(11) NOT NULL DEFAULT 0,
  `receive_date` date NOT NULL,
  `is_received` tinyint(1) NOT NULL DEFAULT 1,
  `note` text DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_products`
--

CREATE TABLE `purchase_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `price` double DEFAULT 0,
  `return_quantity` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_returns`
--

CREATE TABLE `purchase_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `return_purchase_code` varchar(255) NOT NULL DEFAULT '0',
  `purchase_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` double NOT NULL DEFAULT 0,
  `amount_return` double NOT NULL DEFAULT 0,
  `total_product` int(11) NOT NULL DEFAULT 0,
  `is_returned` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_return_products`
--

CREATE TABLE `purchase_return_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_return_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `price` double DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recent_views`
--

CREATE TABLE `recent_views` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `recent_views`
--

INSERT INTO `recent_views` (`id`, `product_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 111, 4, '2026-10-14 06:18:30', '2026-10-14 07:08:00'),
(2, 126, 4, '2026-10-14 06:29:34', '2026-10-14 20:10:28'),
(3, 45, 4, '2026-10-14 06:31:41', '2026-10-14 06:32:00'),
(4, 137, 4, '2026-10-14 06:40:06', '2026-10-14 15:08:57'),
(5, 23, 4, '2026-10-14 08:41:41', '2026-10-14 15:07:52'),
(6, 134, 4, '2026-10-14 17:44:57', '2026-10-14 17:44:57'),
(7, 119, 4, '2026-10-14 17:49:10', '2026-10-14 17:49:10'),
(8, 144, 4, '2026-10-14 17:50:29', '2026-10-14 17:50:29'),
(9, 5, 4, '2026-10-14 19:06:16', '2026-10-14 19:06:16'),
(10, 6, 4, '2026-10-14 20:13:23', '2026-10-14 20:13:23');

-- --------------------------------------------------------

--
-- Table structure for table `return_orders`
--

CREATE TABLE `return_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `amount` double DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `bank_account_number` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_status` tinyint(1) NOT NULL DEFAULT 0,
  `reason` longtext NOT NULL,
  `reject_note` longtext DEFAULT NULL,
  `return_address` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `return_order_details`
--

CREATE TABLE `return_order_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `return_order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `price` double DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `return_product_skus`
--

CREATE TABLE `return_product_skus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_return_product_id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(255) NOT NULL,
  `price` double DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rating` double NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `customer_id`, `product_id`, `shop_id`, `is_active`, `order_id`, `rating`, `description`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 11, 129, 12, 1, NULL, 1, 'Nisi voluptatibus consequatur expedita minus voluptatem. Perferendis deleniti odit dolores et repellat in. Velit ullam deleniti eos quaerat provident labore et. Sint aliquam fugiat eos officia. Assumenda esse quod fugit dolore totam nihil.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(2, 4, 133, 7, 1, NULL, 4, 'Qui et aperiam nisi. Et quia aut soluta consequuntur est a molestias. Ipsa et quam aut illo ad. Amet dolores aut exercitationem tenetur.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(3, 6, 86, 3, 1, NULL, 4, 'Dolor non molestiae omnis. Dolores ad accusantium perferendis sed. Fugiat aut dolorem blanditiis provident.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(4, 2, 142, 5, 1, NULL, 3, 'Cupiditate nam est sint ea. Modi nisi eos maiores dolor voluptate veritatis earum. Illum officia et et asperiores est.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(5, 3, 56, 10, 1, NULL, 5, 'Quod dolore doloribus quidem accusantium similique. Tempora id iste velit aspernatur dolorem omnis.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(6, 8, 5, 2, 1, NULL, 5, 'Exercitationem in dignissimos non aspernatur. Cumque sint ipsa ut quo similique doloribus dolores placeat. Consequuntur consequatur est iure consequatur. Inventore autem quis delectus.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(7, 7, 32, 8, 1, NULL, 4, 'Eos voluptatem et eum. Qui voluptatem vitae commodi sunt autem. Rerum est deleniti in praesentium.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(8, 5, 95, 7, 1, NULL, 5, 'Inventore accusantium odit molestiae. Est libero quia error consectetur ipsam velit.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(9, 5, 31, 3, 1, NULL, 1, 'Aliquid beatae commodi soluta et doloremque placeat quia. Et aliquid in reprehenderit porro. Iure totam praesentium impedit qui ut deleniti perferendis porro.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(10, 10, 135, 12, 1, NULL, 3, 'Officiis et quasi maxime rerum nihil. Dolor molestiae id ex ipsa eos et.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(11, 2, 109, 9, 1, NULL, 4, 'Ipsa facere consectetur nihil assumenda quasi quam quos. Ipsum earum et in ut ut aut et cum. Eligendi perspiciatis quia et dolores aliquam accusamus. Aut molestias quaerat molestiae sit illum optio vero.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(12, 6, 82, 5, 1, NULL, 4, 'Dignissimos exercitationem in aperiam adipisci sunt totam. Ipsa sed molestiae ducimus asperiores. Praesentium sit quod itaque est consectetur architecto.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(13, 11, 80, 3, 1, NULL, 2, 'Quia exercitationem qui eius iure tenetur quia nemo. Non dolorem molestias quia molestiae qui provident. Adipisci sed ea similique rem.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(14, 11, 59, 3, 1, NULL, 4, 'Enim et laudantium exercitationem perspiciatis voluptates. Sit dignissimos commodi sint reprehenderit nihil cum.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(15, 6, 91, 7, 1, NULL, 4, 'Ex sapiente sint tempora consectetur et veniam quia. Est veritatis iste repellat ex quidem. Unde officia ducimus odit alias nihil id.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(16, 7, 2, 6, 1, NULL, 3, 'Excepturi autem natus voluptas et sint. Vero dolorem distinctio illum ipsa et ratione. Quos et ut et corporis.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(17, 4, 54, 4, 1, NULL, 1, 'Animi quae consequatur suscipit aut officia qui. Nemo dicta ullam dolores ea qui quia quas. Et possimus voluptatem inventore est id et. Odit rerum eius harum quos dolorum animi.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(18, 6, 94, 5, 1, NULL, 1, 'Sequi aut optio maiores ex est. Provident rem quasi soluta. Distinctio earum eos voluptas laborum dolore. Dolor id veritatis in repudiandae quo vero.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(19, 1, 23, 2, 1, NULL, 5, 'Quisquam architecto ut voluptatem vitae est ut dolorem. Debitis sunt dolor quisquam quibusdam aut corporis. Voluptatem est eligendi necessitatibus accusantium nobis et est. In similique corrupti minima consequatur expedita debitis sint.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(20, 10, 2, 6, 1, NULL, 1, 'Saepe qui ut architecto porro in. Temporibus qui necessitatibus sit laudantium et. Magni error ut ipsa.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(21, 11, 137, 5, 1, NULL, 5, 'Tempore quia ullam sed recusandae. Reprehenderit nam illo aliquid velit beatae quis. Quia quia a sint. Ipsum corrupti autem aut excepturi incidunt.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(22, 11, 12, 5, 1, NULL, 5, 'Libero asperiores non provident fugit praesentium quis. Est ad eum tenetur et voluptatem commodi sunt fugiat. Fuga ut corrupti vitae omnis. Necessitatibus perferendis dolores quia.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(23, 11, 24, 3, 1, NULL, 4, 'Asperiores architecto et ut. Possimus rerum ea veritatis laboriosam nemo. Velit aut officiis itaque repudiandae suscipit. Nihil aut praesentium minima. Reiciendis iure quis labore cum praesentium.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(24, 2, 98, 5, 1, NULL, 1, 'Amet voluptatem voluptas necessitatibus atque soluta. Possimus quidem beatae autem quos qui earum. Aliquid natus accusantium libero a aut ea.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(25, 9, 19, 9, 1, NULL, 3, 'Est dolore et accusamus eveniet sunt vitae odit ut. Ut mollitia et error recusandae explicabo illo ipsum. Debitis asperiores minus omnis.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(26, 4, 39, 4, 1, NULL, 4, 'Dignissimos sit ut sequi reiciendis et. Molestiae est ea voluptate harum odit neque. Ut magni ab hic accusamus velit voluptatem. Eum rerum voluptatem recusandae voluptate iste vero placeat.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(27, 8, 107, 4, 1, NULL, 3, 'Quibusdam et non rerum et sequi. Enim molestias iure quae ut enim dolore nam voluptatum. In vel dicta pariatur quo quia natus. Ipsam blanditiis corrupti quod maxime occaecati.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(28, 3, 69, 3, 1, NULL, 1, 'Quae deserunt ex dolorum ut ab nesciunt. Et architecto consequatur et qui. Nulla alias voluptas consequatur qui natus voluptatem. Ad quaerat autem et beatae.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(29, 8, 132, 3, 1, NULL, 1, 'Tempora rerum laboriosam quos est. Architecto excepturi beatae facilis et aliquid voluptatum ipsam qui. Officiis laborum voluptatibus aut ab.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(30, 5, 66, 3, 1, NULL, 2, 'Qui ipsum dolores ut est ab. Soluta voluptatem iure rerum eum animi. Et maiores cupiditate quis dignissimos vel. Culpa dolorum et quo esse.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(31, 7, 1, 10, 1, NULL, 4, 'Ut accusantium ut et molestiae reiciendis ducimus. Et eos omnis ut voluptate dicta. Dicta sint odio quod sit ut. Voluptatem alias libero facere ex.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(32, 4, 92, 3, 1, NULL, 3, 'Quia non laborum alias qui sit voluptate consequatur. Sint corporis nostrum pariatur consequuntur et earum. Deserunt rerum laboriosam iure in.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(33, 2, 114, 4, 1, NULL, 3, 'Atque odit a temporibus illum saepe nam doloremque. Qui ut dolor cupiditate quo quia. Quis ut dolore quae eveniet. Consequatur voluptatem ut eum incidunt iste sunt.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(34, 6, 91, 7, 1, NULL, 3, 'Nam totam qui sed deleniti. Numquam eligendi non necessitatibus fuga veritatis deleniti sint. Voluptatem animi et natus voluptatem. Ut delectus enim itaque mollitia sint inventore inventore.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(35, 6, 44, 3, 1, NULL, 1, 'A quia sit eos sit velit. Sint dolorem et dignissimos aliquam et sapiente. Suscipit at qui repellendus voluptas doloremque ratione qui. Dolores in sunt consectetur laboriosam iure nesciunt autem.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(36, 9, 83, 11, 1, NULL, 1, 'Aut temporibus incidunt laboriosam. Voluptates reiciendis facere omnis ipsum. Voluptatem commodi voluptas ipsam eius doloribus qui.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(37, 1, 3, 7, 1, NULL, 3, 'Ex laudantium ea porro et qui quibusdam. Nobis soluta dolorum dignissimos voluptate eligendi facere culpa autem. Vero dolorum voluptas rem aut et.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(38, 3, 47, 7, 1, NULL, 1, 'Natus consequatur error voluptas facere delectus possimus. Quibusdam inventore est iste perspiciatis est voluptatem necessitatibus quis. Sit dolorum deserunt labore a aut dolorem.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(39, 9, 138, 6, 1, NULL, 1, 'Qui sit voluptas consequuntur temporibus rerum nemo. Illo doloribus id est inventore rerum. Sed soluta veritatis cupiditate ut.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(40, 4, 112, 3, 1, NULL, 2, 'Aut quasi sint vero rem et quaerat deleniti. Temporibus commodi consequatur animi numquam maiores qui ut. Sed hic possimus voluptatum rerum quod.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(41, 3, 25, 3, 1, NULL, 3, 'Porro qui omnis labore temporibus perspiciatis quia facilis. Veritatis ad vel ea qui. Facilis sequi sed id incidunt quam.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(42, 7, 47, 7, 1, NULL, 3, 'Id possimus molestiae autem voluptate ullam tempora nam. Ipsam exercitationem nihil possimus. Aperiam animi eum rerum quo vitae. At maiores ea consequuntur inventore nemo necessitatibus.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(43, 7, 107, 4, 1, NULL, 5, 'Natus aut fuga quam doloribus repellat. Cum voluptatem maiores et soluta. Minima et est consequatur repellendus quia deleniti molestiae.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(44, 7, 16, 4, 1, NULL, 2, 'Quia minus corrupti occaecati facere accusamus omnis. Cupiditate sunt illum culpa aut quisquam. Repudiandae eius voluptas iusto vel placeat minus voluptatum. Asperiores velit iste non aut doloremque quae ut.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(45, 8, 135, 12, 1, NULL, 4, 'Nisi beatae natus magnam. Numquam id aut deserunt sed. Reprehenderit molestias et tenetur ex quo nemo. Facilis voluptatem adipisci maiores vel et.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(46, 5, 83, 11, 1, NULL, 3, 'Aut sunt voluptate sapiente rerum dicta quae dolores quia. Natus occaecati ipsam dolorem eum. Ex nihil deserunt corporis nesciunt itaque.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(47, 8, 115, 9, 1, NULL, 4, 'Laborum et ipsum atque odit animi. Omnis quo veritatis eum unde eos repudiandae sint sit. Beatae quae qui incidunt magnam quo inventore nemo. Velit ut magnam consequatur ut eos.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(48, 7, 56, 10, 1, NULL, 4, 'Ipsa aut mollitia qui. Fugiat ut ut facere id nisi. Consequatur dolores itaque voluptatem quia doloribus ullam dignissimos. Id non nihil magnam.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(49, 9, 12, 5, 1, NULL, 4, 'Et sint et doloribus temporibus repellat. Nobis nihil consequatur a necessitatibus labore nemo. Porro praesentium dolorem quod officiis aperiam ea qui autem.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(50, 7, 150, 5, 1, NULL, 3, 'Ea ex non omnis et. A quia eligendi est laborum enim non. Est quidem delectus hic non nobis assumenda similique.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(51, 6, 59, 3, 1, NULL, 4, 'Dolores reiciendis ut similique voluptas asperiores consequuntur architecto. Dicta sunt aut ullam autem est at. Enim culpa et quam et aut et voluptatem.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(52, 3, 55, 12, 1, NULL, 5, 'In doloremque id voluptatum ut et. Tempore aut non et labore id iusto nam. A consequatur tempora eos voluptatem inventore cumque maxime.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(53, 11, 133, 7, 1, NULL, 1, 'Dignissimos eaque dolores quos sed et numquam. Magnam quas placeat ut odio. In rerum vero voluptatem reiciendis.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(54, 10, 73, 11, 1, NULL, 1, 'Quis temporibus quia dolor ut aspernatur veniam cumque. A delectus facere officia est. Quaerat perferendis voluptas doloribus autem earum nisi. Est nostrum natus ut laborum sed quas.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(55, 5, 48, 5, 1, NULL, 5, 'Ut et animi id ipsam facilis reprehenderit. Quod beatae qui natus exercitationem. Qui eum delectus similique provident ea saepe laboriosam explicabo.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(56, 8, 37, 5, 1, NULL, 1, 'Iusto occaecati cupiditate est rerum autem. Quas eos omnis molestiae ab nesciunt et sit.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(57, 2, 95, 7, 1, NULL, 1, 'Minima tempore odit atque sapiente soluta. Quos sit reiciendis architecto esse consequatur consequatur sapiente. Cumque molestiae sed qui occaecati et quo.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(58, 10, 136, 11, 1, NULL, 4, 'Ea repudiandae et placeat impedit consequuntur. Et voluptatibus cupiditate in accusantium a quibusdam. Alias excepturi ea omnis occaecati exercitationem unde qui. Accusantium qui enim est sequi.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(59, 11, 115, 9, 1, NULL, 4, 'Hic dicta maxime aut aperiam quis sint. Nobis aut dolor velit repellat maxime sint nihil. Cumque porro ut non magni. Consectetur dolor commodi velit sapiente non velit.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(60, 2, 105, 8, 1, NULL, 4, 'Nesciunt vero a quae asperiores. Ut sed quia quis et debitis nihil. Quia rerum esse totam debitis laborum asperiores recusandae. Totam voluptas ipsam autem ut.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(61, 6, 142, 5, 1, NULL, 1, 'Dolores perspiciatis assumenda nihil accusamus corrupti. Exercitationem nihil perferendis temporibus at neque. Ab rerum repudiandae magnam minus.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(62, 7, 109, 9, 1, NULL, 4, 'Magni ea architecto dolorem aspernatur est dolorum veniam sunt. Incidunt omnis magnam pariatur iste sunt quis architecto harum. Ad placeat esse sint consectetur inventore. Unde id provident consequatur et.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(63, 11, 128, 6, 1, NULL, 1, 'Eos nihil dignissimos cupiditate incidunt. Neque consequatur autem debitis qui ut sequi omnis. Iusto et suscipit voluptate aut omnis dignissimos asperiores praesentium. Modi recusandae impedit maiores.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(64, 8, 132, 3, 1, NULL, 1, 'Et est corrupti fugit nihil. Alias reiciendis enim aliquam commodi. Rerum omnis eveniet et ea.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(65, 8, 59, 3, 1, NULL, 2, 'Eveniet et facilis quia vero ducimus voluptas exercitationem. Nisi corrupti temporibus repudiandae. Tempore earum quae provident voluptatem voluptas. Et aut rerum aliquam perspiciatis. Et ut eligendi eligendi qui.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(66, 3, 84, 8, 1, NULL, 1, 'Rem ratione nam aut accusamus aut. Perspiciatis nesciunt repellendus labore in amet est. Qui non consequatur et.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(67, 7, 82, 5, 1, NULL, 1, 'Esse fugiat voluptatem ut tempore voluptatem non amet. Error ipsam molestias non expedita nemo. Aliquid quo odio ea veniam voluptates. Sapiente dolor distinctio laboriosam sit velit minima.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(68, 8, 104, 8, 1, NULL, 2, 'Ut aut odit voluptas sit maxime. Suscipit architecto et omnis ipsam perspiciatis molestiae natus. Qui quis tempore in eum et velit accusantium aspernatur. Est quo qui accusantium quos blanditiis aspernatur voluptas.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(69, 3, 71, 6, 1, NULL, 1, 'Voluptatum qui quo atque vel cumque. Minima similique neque omnis minus itaque quibusdam. Dolor delectus voluptas illo ut in fugiat aut. Sequi ut vel dolorem odit ut sed dolor.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(70, 1, 62, 3, 1, NULL, 2, 'Aut dolores error blanditiis commodi. Commodi est blanditiis nostrum non aut cupiditate. Et explicabo perspiciatis maiores qui et aspernatur voluptatem. Itaque aut ut labore similique maiores. Rerum saepe nulla ea.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(71, 4, 112, 3, 1, NULL, 5, 'Mollitia ab laborum aut voluptatem doloremque dolore ut. Qui fugiat delectus et velit ea et consequatur. In autem minima rerum tempora. Et voluptate dolor expedita reprehenderit cumque alias.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(72, 5, 57, 6, 1, NULL, 4, 'Eius consequuntur dicta aliquam ut aliquam voluptatibus assumenda blanditiis. Adipisci ut quos dolorem. Et reiciendis aliquid fugit dolorem qui.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(73, 6, 58, 1, 1, NULL, 3, 'Voluptatem expedita ut dolorum non ut saepe similique. Sit minima atque sint. Consequatur placeat et aut eos delectus sequi soluta.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(74, 11, 139, 3, 1, NULL, 4, 'Nisi voluptates aperiam rerum fugit consequuntur qui enim. Dolorem voluptatem ut et error est sed nemo. Quae a provident quia corporis sit.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(75, 2, 83, 11, 1, NULL, 2, 'Voluptatem nam voluptatem odio sint. Tenetur culpa ratione laboriosam. Voluptates ducimus ea itaque.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(76, 10, 90, 10, 1, NULL, 3, 'Quos saepe deserunt similique placeat eum. Unde dolor vitae alias itaque quos officia. Praesentium consequuntur ut ea nesciunt.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(77, 3, 100, 12, 1, NULL, 3, 'Quos esse reprehenderit quo eum ratione occaecati. Cum aspernatur est maiores inventore. Numquam assumenda blanditiis mollitia est occaecati alias.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(78, 10, 54, 4, 1, NULL, 2, 'Alias aut repellat nulla sit assumenda cumque fugiat. Ut perferendis voluptatem et sit praesentium in nostrum. Omnis in reprehenderit neque rem.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(79, 9, 121, 4, 1, NULL, 5, 'Cum architecto omnis earum quaerat distinctio. Quas aut aperiam quo. Delectus asperiores explicabo ut dolor aperiam. Officiis minus repudiandae veritatis ipsa labore voluptas quis.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(80, 1, 58, 1, 1, NULL, 3, 'Alias qui quas iure dignissimos repudiandae dolor ut earum. Hic cum molestias possimus maxime. Quia et qui aliquid minus voluptatem magnam neque.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(81, 9, 115, 9, 1, NULL, 1, 'Libero quasi assumenda quos magni. Impedit assumenda voluptatibus aut quis.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(82, 8, 84, 8, 1, NULL, 5, 'Ab ut dolorum consequuntur deleniti reprehenderit molestiae et molestias. Est eum earum sunt quidem excepturi dolorem impedit. Ullam minima architecto eum accusantium perspiciatis. Alias nesciunt et quia et rerum sint ratione.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(83, 3, 127, 3, 1, NULL, 3, 'Pariatur voluptas sit fuga qui officiis. Voluptas eos quia libero fugiat. Fuga modi dolor et consequatur omnis qui aut. Sunt laudantium at adipisci quod voluptatem.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(84, 1, 56, 10, 1, NULL, 1, 'Vitae iusto odio incidunt aut neque exercitationem et. Aut quidem consequuntur ut nihil quo. Odio doloribus aut aut.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(85, 8, 72, 11, 1, NULL, 1, 'Voluptatem delectus recusandae pariatur adipisci et recusandae aut. Enim labore maxime repudiandae officiis sunt qui cum. Et repellat quaerat veniam dolore et.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(86, 1, 66, 3, 1, NULL, 1, 'Consequuntur porro quis culpa est consequatur mollitia. Omnis iste impedit impedit. Et voluptatum placeat rerum distinctio dolores et. Quae laborum fugiat rem voluptatem repellat voluptatem quia.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(87, 5, 14, 9, 1, NULL, 5, 'Asperiores ipsum nulla iure rerum. Voluptatem quod dolore est natus quia minus. Voluptatem eos sunt et minus voluptate consequatur autem omnis. Voluptatum ipsum sit quidem quod.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(88, 2, 43, 8, 1, NULL, 1, 'Inventore voluptatum ipsum magni unde inventore. Et voluptatibus sapiente in delectus. Est nobis officiis et neque eum amet rerum alias.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(89, 3, 38, 4, 1, NULL, 2, 'Repellat quis debitis ab iste a. Deserunt repudiandae rerum incidunt labore. Sit corrupti maxime et autem inventore est aut.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(90, 11, 49, 6, 1, NULL, 5, 'Qui minus itaque omnis ut rerum. Eos repellendus consequatur et. Voluptatem ut est sint porro eos. Doloremque voluptatum optio perferendis eos.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(91, 4, 76, 1, 1, NULL, 1, 'Et est deleniti adipisci sunt est nihil ut. Fugiat dolores nesciunt a non sequi libero. Quisquam ipsa in ut laboriosam ut mollitia sit quae. Aperiam libero sed et corrupti animi dolorem qui omnis.', '2026-10-13 10:34:58', '2026-10-13 10:34:58', NULL),
(92, 11, 40, 8, 1, NULL, 5, 'Ea alias ea sunt. Saepe deleniti cum et deserunt nostrum. Aliquam natus suscipit voluptatem et a. Quo delectus dolore magnam ullam commodi.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(93, 6, 29, 10, 1, NULL, 5, 'Et ab natus blanditiis sapiente dolorem deserunt voluptatum odio. Suscipit et sapiente quis odio nostrum aliquam. Eius nihil et atque unde. Illum aliquam molestiae autem deserunt incidunt praesentium.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(94, 6, 11, 9, 1, NULL, 2, 'Vero tempora aut omnis nihil aut enim iusto omnis. Ab totam nobis eum quo quisquam. Aut in sed cupiditate enim rem tempore. Asperiores laudantium necessitatibus exercitationem tempora consectetur expedita.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(95, 6, 91, 7, 1, NULL, 4, 'Doloribus vel ex eius accusantium minima totam quo. Rerum quia modi et. Ipsum nobis libero at sit quasi fugit voluptatibus.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(96, 4, 85, 2, 1, NULL, 4, 'Dolorum animi in autem dolor velit ipsum. Architecto quaerat voluptatum rerum odio accusamus tempore sed dolores. In sapiente voluptatem commodi minus harum ut voluptatum. Impedit reprehenderit eos itaque vitae velit.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(97, 2, 57, 6, 1, NULL, 4, 'Eaque molestias explicabo sint est. Velit enim autem ut commodi adipisci qui porro quos. Est aspernatur voluptatem velit sint sint aut enim. Et et id et facilis aut reiciendis eveniet.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(98, 5, 92, 3, 1, NULL, 5, 'Atque aut molestias corrupti. Qui dolor dolores sunt sequi. Sed consequatur rerum dolor quia nihil.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(99, 5, 43, 8, 1, NULL, 5, 'Quo similique est excepturi quod et et et. Et ipsam maiores ullam non placeat debitis praesentium rem. Et nobis expedita ad doloremque nihil autem praesentium. Sequi in praesentium laboriosam corrupti aut.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(100, 3, 139, 3, 1, NULL, 2, 'Fugiat et minima sit et qui accusantium. Incidunt ut ratione veniam. Voluptas quis consequatur dolor consequatur reiciendis sunt.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(101, 4, 87, 6, 1, NULL, 1, 'Nisi quia et et. Nulla sequi commodi adipisci placeat omnis. Qui rem voluptatem cum iste modi et. Aliquid voluptatem consequatur voluptas ipsam incidunt ea velit.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(102, 7, 52, 8, 1, NULL, 4, 'Quaerat dolores aut consectetur pariatur omnis. Consequatur dolor consequatur inventore doloribus et. Quasi inventore veritatis voluptates consectetur qui delectus.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(103, 7, 72, 11, 1, NULL, 4, 'Sint ut sunt maxime velit saepe. Quo ipsa sit numquam molestiae fuga perferendis. Ut cum iure sed in.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(104, 1, 8, 4, 1, NULL, 2, 'Labore aut cupiditate et qui ut deserunt. Quia deleniti accusamus nostrum. Consequatur est exercitationem et enim et accusantium possimus. Nihil et quibusdam totam doloremque similique autem pariatur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(105, 3, 103, 9, 1, NULL, 4, 'Sit eaque est aperiam quaerat numquam non. Impedit et distinctio iure asperiores eligendi laudantium alias ut. Sunt quo et doloremque ut est doloribus quibusdam. Ex culpa quisquam rerum cupiditate dicta.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(106, 7, 24, 3, 1, NULL, 2, 'Rerum maxime odit laudantium ea. Rerum non velit sed. Aliquid quo non et non possimus.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(107, 7, 70, 10, 1, NULL, 5, 'Quasi placeat modi officia nam ut eos accusamus. Sunt non velit ut molestiae vitae iste. Quod impedit sit ea tempore.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(108, 11, 91, 7, 1, NULL, 5, 'Dolore officia omnis consequuntur in et et. Quis exercitationem in maxime vitae molestiae reprehenderit. Eos necessitatibus repellendus aperiam quis maxime odit.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(109, 4, 11, 9, 1, NULL, 5, 'Quos quas quas consequatur velit provident voluptas. Quis assumenda quidem voluptas mollitia et nostrum consequatur. Laboriosam et et quod. Optio earum temporibus autem consequatur similique quidem. Recusandae reiciendis optio omnis autem explicabo ipsum est.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(110, 9, 37, 5, 1, NULL, 5, 'Qui voluptas similique velit quo dolor nihil vel. Vel ipsa placeat a maxime nisi. Soluta veniam et est et voluptas ipsa illo voluptatibus. Blanditiis et qui vero minus.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(111, 11, 103, 9, 1, NULL, 4, 'Magni nihil eaque in consequatur magni. Est sit corporis voluptas id. Laborum fuga harum enim laborum quia cumque. Quia ut aut earum sed quo ut optio quia.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(112, 4, 28, 12, 1, NULL, 1, 'Deleniti atque quo enim non. Est sit iusto et. Repudiandae fuga occaecati at temporibus omnis saepe. Ipsa et culpa officiis perspiciatis id error.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(113, 10, 129, 12, 1, NULL, 1, 'Quo delectus quis ut dolorem. Voluptas et quos voluptatem.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(114, 3, 90, 10, 1, NULL, 4, 'Vero est nostrum veritatis beatae. Itaque dolores autem animi eum. Alias nihil consectetur sint qui. Qui maxime aut sit nam in reiciendis. Dolorum repellat et cupiditate expedita laborum assumenda.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(115, 5, 129, 12, 1, NULL, 3, 'Quia aliquid molestiae et consequatur ea. Iure fugit atque atque vel. Similique omnis nostrum qui enim magni.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(116, 2, 106, 8, 1, NULL, 4, 'Omnis facilis ipsum officia qui animi atque omnis. Consequuntur neque nam temporibus iure.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(117, 10, 146, 12, 1, NULL, 3, 'Aut architecto exercitationem magni. Dignissimos at tenetur at. Nisi libero cumque nihil qui esse assumenda eum.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(118, 6, 148, 11, 1, NULL, 1, 'Et ducimus iste animi earum ut. Vitae quibusdam fugiat odio omnis dignissimos totam eos saepe. Ea nesciunt ut quos sint sint minus.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(119, 11, 84, 8, 1, NULL, 4, 'Nisi voluptate omnis sed et quas fuga quo. In animi autem voluptas expedita voluptatem quia corrupti expedita. Aliquid error magni praesentium omnis aut rerum magni. Tenetur ut omnis omnis voluptas ut sapiente.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(120, 7, 16, 4, 1, NULL, 1, 'Voluptate deleniti sapiente nulla quos. Eos quaerat sit omnis illum ex corrupti. Impedit velit quia ut laboriosam sit consequatur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(121, 3, 85, 2, 1, NULL, 2, 'Culpa autem reiciendis at sed nihil. Sint eveniet consequatur animi quia. Culpa nemo suscipit et molestiae non ut. Quasi et qui aut.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(122, 7, 94, 5, 1, NULL, 2, 'Itaque sunt consequatur quasi. Aperiam et dolorum culpa nobis ea libero. Exercitationem non nam inventore vitae. Enim voluptatum ipsum dolores earum.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(123, 5, 50, 2, 1, NULL, 1, 'Aut qui tempore aliquam neque quia molestiae. Eaque nisi possimus facere qui officia nihil et. Ut dolorum suscipit asperiores maiores accusantium iusto aut a. Hic sit dolorum nulla quibusdam. Dignissimos dolores sit quidem repudiandae quia quo possimus exercitationem.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(124, 2, 108, 6, 1, NULL, 3, 'Ex asperiores veniam perferendis ullam molestiae. Consequatur adipisci ea non aut sunt quas eos. Similique natus expedita eum asperiores blanditiis recusandae.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(125, 9, 118, 7, 1, NULL, 5, 'Dolore minus architecto voluptatem dicta. Placeat aspernatur velit aliquam et. Maxime voluptatum consectetur aut minus cupiditate.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(126, 9, 7, 7, 1, NULL, 2, 'Officia nulla consequatur sapiente deserunt delectus. Illum dolore quisquam est ut rerum facere et. Quaerat totam totam consequatur deleniti et. Accusantium et aliquam hic consectetur qui est odit voluptas.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(127, 10, 107, 4, 1, NULL, 4, 'Eos molestiae illum minima sapiente. Est dicta nobis debitis assumenda ducimus. Nesciunt amet perspiciatis doloremque consequuntur est. Aut dolorum aut earum totam corrupti. Possimus nihil delectus itaque quidem.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(128, 11, 61, 2, 1, NULL, 3, 'Harum perspiciatis fuga aliquam tempore dolor dolorem. Nesciunt alias totam natus delectus voluptas architecto. Rerum veritatis dolor et dolorem rerum sit est. Rerum dolores non nulla consequuntur blanditiis.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(129, 5, 86, 3, 1, NULL, 3, 'Magnam ullam est corrupti minus accusantium est dolores temporibus. Dignissimos sunt voluptates necessitatibus sed. Dolores officiis sed sit et corrupti aperiam minus. Sequi numquam a omnis soluta dignissimos.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(130, 1, 34, 3, 1, NULL, 5, 'Vel nesciunt harum dolorem corrupti deserunt velit fugiat. Fugit occaecati corporis molestiae voluptatum qui mollitia. Tempore aut maiores aliquid.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(131, 11, 67, 1, 1, NULL, 4, 'Quod et consequuntur repudiandae. Veritatis rerum cupiditate fugit totam eum porro sit. Eaque non sint nesciunt non qui quae fuga.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(132, 4, 63, 6, 1, NULL, 4, 'Numquam mollitia laudantium voluptas consectetur aut. Voluptatum similique iste ut maiores corporis quis. Voluptas hic sunt accusantium in sequi assumenda libero. Porro dolorem veritatis consequuntur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(133, 3, 52, 8, 1, NULL, 2, 'Reiciendis rerum qui aut pariatur eos. Corporis cum non dolorem. Exercitationem et tenetur optio officia autem unde iure et. Consequatur ut numquam ex iure consequatur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(134, 2, 66, 3, 1, NULL, 3, 'Quibusdam dicta nihil voluptas et. Eligendi neque sapiente ullam ut. Doloribus in odit vitae illo sint. Eaque impedit aut veritatis iure.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(135, 8, 122, 12, 1, NULL, 3, 'Omnis quia quidem et et et autem. Dolores sequi assumenda ut possimus. Sed quia repellendus et dicta aut. Est nemo consequuntur et consequatur vero consequatur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(136, 8, 72, 11, 1, NULL, 5, 'Vero qui sed enim et voluptatum. Laboriosam magnam repudiandae quisquam tempore iure nulla similique autem. Quia magni facilis suscipit sed.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(137, 6, 35, 8, 1, NULL, 1, 'Sint voluptas odit fuga. Est iste hic et tempore libero. Ea inventore quis voluptatem quasi expedita. Totam consequatur quos voluptatem sit.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(138, 7, 2, 6, 1, NULL, 1, 'Itaque corrupti suscipit nulla illum officia perspiciatis velit. Similique veritatis et tenetur quam. Deserunt blanditiis delectus numquam et. Quaerat harum sed accusamus qui cumque laboriosam fugiat.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(139, 7, 127, 3, 1, NULL, 1, 'Et vitae rerum non quia ratione. Voluptatibus ratione pariatur unde impedit. Neque et neque totam omnis nostrum et quia.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(140, 6, 113, 5, 1, NULL, 2, 'Sed et suscipit vero sunt sint. Architecto cupiditate illo ad dolorem occaecati. Sunt vel eos in et qui nihil adipisci. Necessitatibus nihil voluptatum exercitationem iure excepturi vitae explicabo.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(141, 7, 105, 8, 1, NULL, 3, 'Est non inventore placeat quo aperiam. Id recusandae amet eos sunt nobis. Temporibus officia vitae beatae ex quis dolorum sit vitae. Dolorem ut delectus magni. Quia officiis doloribus sunt et.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(142, 9, 76, 1, 1, NULL, 2, 'Totam dolorem est nihil deleniti qui consequatur natus. Commodi enim reprehenderit aut itaque. Voluptatem exercitationem aut qui aperiam similique et rerum aspernatur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(143, 8, 134, 1, 1, NULL, 1, 'Pariatur reprehenderit quibusdam commodi ut. Vero qui id culpa praesentium. Officiis ad et fuga praesentium quia. Autem velit iste et non ab suscipit error. Consequatur similique aut nostrum.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(144, 10, 27, 2, 1, NULL, 3, 'Sint eius aut veritatis ipsum occaecati praesentium qui. Id occaecati rem molestiae et accusantium. Labore at occaecati pariatur repellat.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(145, 1, 126, 2, 1, NULL, 5, 'Et nihil aliquid dolores corporis voluptas hic veniam animi. Aut vel nihil accusamus maxime impedit est voluptas. Repellendus sed dolorum neque facere.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(146, 8, 103, 9, 1, NULL, 4, 'Aperiam autem vel et libero aut ad. Consectetur earum perferendis ullam quos sint qui. Aperiam ea iure reiciendis culpa.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(147, 7, 103, 9, 1, NULL, 4, 'Ipsam et consequatur dolorem qui natus id ea quia. Dolore ut error dicta quo accusamus possimus. Dicta quasi autem praesentium cum iste facilis quam est.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(148, 10, 21, 10, 1, NULL, 3, 'Omnis ut reiciendis quas vero illo voluptatem et. Qui saepe pariatur dignissimos officiis qui quia. Voluptas error ipsam aut. Quia at quaerat sint adipisci dolores in tempore.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(149, 4, 150, 5, 1, NULL, 1, 'Omnis et beatae ullam doloribus veritatis et velit. Sit qui quisquam perferendis rerum qui velit eaque. Itaque minima iure libero minima animi vel. Neque eum quibusdam animi qui est velit dolor ab. Voluptate et nesciunt delectus reiciendis.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(150, 11, 109, 9, 1, NULL, 5, 'Similique cum et repellendus. Dicta dolores dolorem fugiat exercitationem. Voluptatibus maiores officia occaecati ea.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(151, 8, 65, 6, 1, NULL, 4, 'Fugiat sed temporibus quo inventore optio sunt inventore. Error fuga tempora quis voluptatem perspiciatis.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(152, 11, 97, 3, 1, NULL, 1, 'Qui id sit quis sint dignissimos libero in. Qui non est natus architecto quo omnis. Dolor iste cumque aperiam error inventore et a. Labore sint et aut expedita nam id ea.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(153, 3, 107, 4, 1, NULL, 1, 'Quia voluptatibus nostrum deserunt magnam sed. Pariatur illum perspiciatis asperiores id aspernatur eligendi. Voluptas quam nesciunt est qui cupiditate eos nam cupiditate. Cupiditate doloribus dolores atque est quam.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(154, 9, 147, 6, 1, NULL, 1, 'Repellendus rem id et quis voluptas. Consequuntur voluptas aut mollitia non at. Occaecati quaerat alias voluptas cumque commodi commodi.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(155, 8, 131, 4, 1, NULL, 2, 'Excepturi eligendi temporibus id sit minus itaque. Nisi et eum nihil eos. Praesentium consequatur doloribus debitis distinctio repellat enim earum. Voluptatem adipisci voluptate temporibus tempora eius modi dolorum blanditiis. Sint officiis numquam sunt magnam voluptas aut.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(156, 2, 143, 12, 1, NULL, 1, 'In eius aspernatur nam dolores magni earum ab. Commodi suscipit ratione et placeat qui. Illo rerum molestias reiciendis qui ipsam deleniti.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(157, 10, 19, 9, 1, NULL, 3, 'Rerum ut ab cumque aspernatur vel et. Aliquid qui iusto qui soluta sint laborum aut nihil. Et voluptas sapiente pariatur. Consequuntur a et doloremque consequuntur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(158, 3, 55, 12, 1, NULL, 1, 'Ut quaerat consequatur suscipit asperiores animi sit. Minima aperiam explicabo harum et quos consequatur. Nulla nesciunt voluptates et vitae praesentium.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(159, 6, 80, 3, 1, NULL, 5, 'Cupiditate illum in at numquam. Ut optio aperiam mollitia saepe numquam officiis consequatur non. Esse autem placeat natus voluptatem cupiditate dolor omnis. Debitis optio et ab excepturi unde et quidem.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(160, 1, 86, 3, 1, NULL, 4, 'Similique tenetur sequi dolor nulla quod eligendi pariatur. Dignissimos alias vero rerum earum mollitia omnis assumenda accusantium. Molestiae consequatur ea vero atque exercitationem. Cumque adipisci nostrum voluptatem quidem voluptates.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(161, 11, 110, 2, 1, NULL, 1, 'Exercitationem nulla dolorem repellat minus exercitationem tempore. Quia reprehenderit eum deserunt eum. Voluptatibus consequatur voluptates voluptas. Est tempore et dolorem corrupti nisi quaerat voluptatem dolores. Rem ut est voluptatem eum.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(162, 2, 94, 5, 1, NULL, 5, 'Ab aperiam reprehenderit dolore nihil. Molestiae magnam voluptatem et praesentium doloremque non porro. Delectus molestiae reiciendis blanditiis explicabo et tempore tempora neque.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(163, 5, 45, 4, 1, NULL, 5, 'Officia quia neque architecto doloribus sit. Reprehenderit ullam in aut similique. Consequatur eos laboriosam soluta. At consequatur ut necessitatibus repellat molestiae.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(164, 4, 117, 7, 1, NULL, 5, 'Non minima rerum aut qui odit sit inventore. Dicta reiciendis assumenda vel tenetur voluptatem aut iste. Neque quod iure possimus consequuntur in atque blanditiis. Dolores dolore reiciendis et iure est sequi.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(165, 3, 96, 1, 1, NULL, 1, 'Maiores non voluptatem quam aspernatur. Maiores fugiat perferendis est soluta officiis facilis qui. Non laudantium eos eum qui voluptas. Necessitatibus qui minima aut tempora sed consequuntur corporis et. Iste impedit qui et qui temporibus maxime qui.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(166, 8, 24, 3, 1, NULL, 1, 'Reiciendis autem voluptas facere non architecto placeat. Voluptate et expedita esse molestias. Quidem et aut et animi ipsa. Expedita itaque velit et voluptatem eveniet repudiandae incidunt omnis. Voluptatem autem ut voluptatem eius provident.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(167, 11, 99, 1, 1, NULL, 5, 'Modi molestiae at ipsa rerum ab alias. Omnis labore corrupti repellat. Commodi et qui ea fugit ut delectus illo debitis. Aut rerum quis velit delectus perspiciatis nihil ipsum.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(168, 11, 145, 5, 1, NULL, 4, 'Esse et id facere. Quia modi deserunt saepe sunt debitis.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(169, 10, 57, 6, 1, NULL, 4, 'Sed hic sed iure non dolor id id molestiae. Sunt facere enim eaque nostrum nobis. Velit quaerat sint distinctio quam dolorum in est. Rerum est ea corrupti tenetur ad sunt. Maxime quisquam voluptas omnis autem voluptate aut ullam.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(170, 8, 66, 3, 1, NULL, 5, 'Culpa eveniet nesciunt rerum quae aspernatur recusandae qui. Atque consequatur quisquam esse debitis aut reprehenderit.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(171, 11, 129, 12, 1, NULL, 3, 'Labore ad qui officia debitis iste alias est. Velit aut ipsam repudiandae dolores non. Repellat harum et exercitationem eos eligendi aliquam consequuntur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(172, 9, 148, 11, 1, NULL, 3, 'Delectus impedit et hic autem magni autem. Occaecati corporis cum ipsum ut a aut. Eum eos minus et ut et. Provident cupiditate sit a et sequi exercitationem.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(173, 11, 123, 5, 1, NULL, 5, 'Commodi et aut officiis cupiditate maxime. Ipsam voluptatem velit numquam quod ut alias fuga. Possimus voluptates quam qui consectetur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(174, 3, 105, 8, 1, NULL, 4, 'Sed sapiente deserunt quisquam quas incidunt perspiciatis omnis. Animi ut dolor totam sint. Voluptatum non amet voluptatibus vel laborum.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(175, 5, 70, 10, 1, NULL, 5, 'Dolores et iure et fugiat ipsam laborum. Impedit labore esse tenetur dolor animi. Laudantium veniam esse molestiae mollitia maxime perferendis voluptas saepe.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(176, 10, 121, 4, 1, NULL, 2, 'Doloremque itaque repellat consequatur impedit porro. Nemo quae soluta iusto non dignissimos aut. Facilis omnis consequatur sint facere magni.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(177, 11, 110, 2, 1, NULL, 1, 'Et ea harum reiciendis vero et non eius. Enim nobis dolores voluptate velit. Qui a quia consectetur praesentium.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(178, 1, 82, 5, 1, NULL, 4, 'Id cupiditate cumque aut fugit ut quisquam. Et ab nam corporis quis odit. Iste sit excepturi accusamus reiciendis.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(179, 8, 144, 1, 1, NULL, 3, 'Quia amet voluptate id provident perferendis laborum. Qui sed maxime velit. Fugit dolore et sint amet sit.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(180, 5, 16, 4, 1, NULL, 2, 'Cum non in quae veritatis et aspernatur aliquam. Est aut similique ducimus voluptate sed. Tempore totam libero velit et consectetur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(181, 4, 53, 4, 1, NULL, 5, 'Molestiae nemo sapiente repellendus blanditiis voluptas occaecati. Et voluptatem distinctio tempore non repellendus fugit consectetur. Nam sit est consequatur autem qui. Nulla et perferendis sint soluta ratione.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(182, 2, 31, 3, 1, NULL, 4, 'Quia qui voluptas reiciendis dolores aut. Expedita sunt eius ut vel. Quibusdam laboriosam saepe voluptates delectus ducimus illum.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(183, 4, 57, 6, 1, NULL, 3, 'Sed voluptatem omnis id. Totam non mollitia eum deleniti nisi. Dignissimos laboriosam dolorem impedit. Voluptas dolores corrupti et dolores tempore.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(184, 7, 52, 8, 1, NULL, 3, 'Aut rerum debitis exercitationem sed id ut voluptas. Quam et quae ut et sint similique sed. Voluptas iure ea eius sit sunt id id. Quos sed est voluptas omnis eos.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(185, 11, 90, 10, 1, NULL, 1, 'Aut et minima dolores iusto possimus iusto omnis. Dolorum aut quia dolor velit molestiae minus quae. Aut fuga culpa labore earum mollitia deleniti.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(186, 4, 121, 4, 1, NULL, 1, 'Qui qui sint quia. Quis dolor ex accusamus voluptate. Maiores sed mollitia sit hic.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(187, 7, 9, 10, 1, NULL, 1, 'Debitis nihil beatae pariatur non natus. Aliquam quia dolorem neque doloribus ullam officia laborum. Voluptates expedita adipisci soluta sint nesciunt non. Maxime aut enim sed quod quae quis.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(188, 11, 108, 6, 1, NULL, 5, 'Est ut architecto saepe non consectetur quis ipsa eius. Aut corporis sit impedit ut enim quidem aspernatur. Aliquam accusantium cum ipsa pariatur.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(189, 1, 17, 3, 1, NULL, 4, 'Ea eos praesentium cum vero assumenda voluptatem dolores. Expedita voluptatem nesciunt ab nihil voluptatem. Quam dolore ullam voluptatem quidem quia aut et quasi. Sapiente qui et eos quos.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(190, 8, 102, 9, 1, NULL, 2, 'Voluptates et fuga modi dolore. Nostrum facere voluptatum omnis voluptas quo iure. Numquam alias rerum voluptate et veritatis blanditiis distinctio nisi. Adipisci voluptate ut voluptatem corporis atque laboriosam. Earum reprehenderit aliquid repellat.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(191, 11, 31, 3, 1, NULL, 3, 'Sunt eos suscipit aut aut exercitationem. Omnis soluta porro et explicabo nulla. Maiores aliquid architecto et. Eaque vero repellat sunt ea pariatur rerum hic.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL),
(192, 4, 109, 9, 1, NULL, 5, 'Non labore quasi in sequi non ut optio repellendus. Dolor iste facilis sed molestiae. Vitae nostrum fugit provident architecto veniam cumque.', '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `is_shop` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `is_shop`, `created_at`, `updated_at`) VALUES
(1, 'root', 'web', 0, '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(2, 'admin', 'web', 0, '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(3, 'shop', 'web', 0, '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(4, 'customer', 'web', 0, '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(5, 'visitor', 'web', 0, '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(6, 'driver', 'web', 0, '2026-10-13 10:25:56', '2026-10-13 10:25:56'),
(7, 'supplier', 'web', 0, '2026-10-13 10:25:56', '2026-10-13 10:25:56');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shops`
--

CREATE TABLE `shops` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `name_bn` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `logo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `banner_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_charge` double DEFAULT 0,
  `min_order_amount` double NOT NULL DEFAULT 0,
  `prefix` varchar(255) NOT NULL DEFAULT 'RC',
  `address` varchar(255) DEFAULT NULL,
  `latitude` varchar(255) DEFAULT NULL,
  `longitude` varchar(255) DEFAULT NULL,
  `opening_time` time DEFAULT NULL,
  `closing_time` time DEFAULT NULL,
  `off_day` varchar(255) DEFAULT NULL,
  `estimated_delivery_time` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_online` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `shops`
--

INSERT INTO `shops` (`id`, `name`, `name_ar`, `name_bn`, `user_id`, `logo_id`, `banner_id`, `delivery_charge`, `min_order_amount`, `prefix`, `address`, `latitude`, `longitude`, `opening_time`, `closing_time`, `off_day`, `estimated_delivery_time`, `status`, `description`, `created_at`, `updated_at`, `last_online`, `deleted_at`) VALUES
(1, 'My Shop', 'আমার শপ', NULL, 1, 263, 18, 0, 1, 'RC', '61880 Bailey Stream\nStammbury, NY 76729-8073', '45.412471', '23.280082', '06:44:20', '13:51:54', NULL, '3-4 days', 1, 'My Shop Description', '2026-10-13 10:34:49', '2026-10-15 18:20:40', '2026-10-15 18:30:40', NULL),
(2, 'Demo Shop', 'ডেমো শপ', NULL, 17, 264, 22, 0, 78.32, 'RC', '7766 Trantow Mountain Suite 180Zulaufton, PA 03062', '-42.796259', '75.451751', '21:30:00', '23:30:00', NULL, '3-4 days', 1, 'Corporis eos voluptate tempore occaecati voluptas.', '2026-10-13 10:34:49', '2026-10-14 17:18:13', '2026-10-14 15:13:20', NULL),
(3, 'dolorem', 'ডেমো শপ', NULL, 19, 265, 25, 67.74, 66.52, 'RC', '51806 Pete Track Apt. 768\nWehnerburgh, IL 88851-1049', '-21.66489', '125.195891', '06:39:22', '20:31:25', NULL, '3-4 days', 1, 'Id optio et a non rerum.', '2026-10-13 10:34:49', '2026-10-14 17:18:13', NULL, NULL),
(4, 'voluptas', 'ডেমো শপ', NULL, 20, 266, 28, 29.55, 85.44, 'RC', '13892 Griffin Vista\nLake Alphonsomouth, AL 76475-1796', '34.653076', '25.099335', '02:13:42', '05:54:47', NULL, '3-4 days', 1, 'Voluptas nisi voluptates sed repudiandae voluptatem dolore.', '2026-10-13 10:34:49', '2026-10-14 17:18:13', NULL, NULL),
(5, 'tempore', 'ডেমো শপ', NULL, 21, 267, 31, 85.31, 61.74, 'RC', '43104 Carter Falls Apt. 528\nJoanahaven, TX 54630-7209', '-36.24618', '-45.300215', '01:53:02', '11:09:45', NULL, '3-4 days', 1, 'Voluptatum error molestiae earum recusandae odio hic.', '2026-10-13 10:34:50', '2026-10-14 17:18:13', NULL, NULL),
(6, 'ipsum', 'ডেমো শপ', NULL, 22, 268, 34, 25.16, 31.38, 'RC', '8185 O\'Reilly Pike Suite 522\nPorterview, NY 33863', '66.874159', '173.34548', '17:52:35', '22:22:40', NULL, '3-4 days', 0, 'Harum molestiae aliquam est soluta incidunt error.', '2026-10-13 10:34:50', '2026-10-14 17:18:13', NULL, NULL),
(7, 'rem', 'ডেমো শপ', NULL, 23, 269, 37, 31.55, 73.63, 'RC', '8366 Rowe Meadows\nPort Taylor, CT 68294', '-79.705504', '25.702175', '18:08:42', '04:11:08', NULL, '3-4 days', 0, 'Quae delectus eaque nihil explicabo.', '2026-10-13 10:34:50', '2026-10-14 17:18:13', NULL, NULL),
(8, 'ut', 'ডেমো শপ', NULL, 24, 270, 40, 53.19, 24.93, 'RC', '941 Marlin Green Apt. 915\nMyrnashire, NC 30567', '-54.929425', '108.200721', '03:30:47', '12:48:42', NULL, '3-4 days', 0, 'Eveniet sed recusandae id.', '2026-10-13 10:34:50', '2026-10-14 17:18:13', NULL, NULL),
(9, 'magni', 'ডেমো শপ', NULL, 25, 271, 43, 79.41, 37.46, 'RC', '9866 Shad Track\nPort Vanessa, IL 03130-9290', '-45.920134', '-16.933113', '16:58:50', '19:36:55', NULL, '3-4 days', 1, 'Cumque velit dolorem qui quasi incidunt.', '2026-10-13 10:34:50', '2026-10-14 17:18:13', NULL, NULL),
(10, 'aliquid', 'ডেমো শপ', NULL, 26, 272, 46, 82.24, 94.16, 'RC', '5463 Malcolm Mountain Apt. 845\nNorth Raoul, AK 35633', '-20.307324', '145.739611', '03:29:34', '18:35:06', NULL, '3-4 days', 0, 'Et architecto quia nemo et non.', '2026-10-13 10:34:51', '2026-10-14 17:18:13', NULL, NULL),
(11, 'et', 'ডেমো শপ', NULL, 27, 273, 49, 99.4, 64.36, 'RC', '531 Glover Shores\nEast Blair, DC 54738-9196', '-0.398561', '-138.348116', '09:40:11', '20:47:32', NULL, '3-4 days', 0, 'Adipisci voluptas ut voluptas atque.', '2026-10-13 10:34:51', '2026-10-14 17:18:13', NULL, NULL),
(12, 'perspiciatis', 'ডেমো শপ', NULL, 28, 274, 52, 65.97, 37.04, 'RC', '266 Art Squares\nWest Zachariahmouth, DE 25767', '-41.376453', '164.533868', '10:27:04', '13:30:50', NULL, '3-4 days', 0, 'Dolor quis enim vero facilis.', '2026-10-13 10:34:51', '2026-10-14 17:18:13', NULL, NULL),
(13, 'My Shop', 'আমার শপ', NULL, 1, 275, 262, 0, 1, 'RC', '974 Casper Plaza Suite 887\nNew Lily, KS 77510-0018', '32.071155', '-96.770509', '05:55:27', '11:05:33', NULL, '3-4 days', 1, 'My Shop Description', '2026-10-13 10:34:59', '2026-10-14 17:18:13', NULL, NULL),
(14, 'Nehal shop', NULL, NULL, 30, 277, 278, 0, 0, 'RC', 'Nowabgonj,Dhaka,Bangladesh', '24.1307138', '39.7824587', NULL, NULL, NULL, NULL, 1, NULL, '2026-10-13 16:53:56', '2026-10-13 16:53:56', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `shop_categories`
--

CREATE TABLE `shop_categories` (
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `shop_categories`
--

INSERT INTO `shop_categories` (`shop_id`, `category_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16);

-- --------------------------------------------------------

--
-- Table structure for table `shop_subscriptions`
--

CREATE TABLE `shop_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration` int(11) DEFAULT NULL,
  `sale_limit` int(11) DEFAULT NULL,
  `starts_at` timestamp NULL DEFAULT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `remaining_sales` int(11) DEFAULT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shop_user`
--

CREATE TABLE `shop_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shop_user_chats`
--

CREATE TABLE `shop_user_chats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `is_seen` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `name`, `name_ar`, `shop_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'S', NULL, 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(2, 'M', NULL, 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(3, 'L', NULL, 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(4, 'XL', NULL, 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(5, 'XXL', NULL, 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(6, 'XXXL', NULL, 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52');

-- --------------------------------------------------------

--
-- Table structure for table `social_auths`
--

CREATE TABLE `social_auths` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `client_id` varchar(255) DEFAULT NULL,
  `client_secret` varchar(255) DEFAULT NULL,
  `redirect` varchar(255) DEFAULT NULL,
  `provider` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `social_auths`
--

INSERT INTO `social_auths` (`id`, `name`, `client_id`, `client_secret`, `redirect`, `provider`, `logo`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Google', '624695883390-4s3vbj7v43es32lfkh1kp1eq9opcnl30.apps.googleusercontent.com', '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', 'postmessage', 'google', 'assets/social/google.svg', 0, NULL, NULL),
(2, 'Facebook', '', '', '', 'facebook', 'assets/social/facebook.svg', 0, NULL, NULL),
(3, 'Apple', 'com.readyecommerce.web', '', NULL, 'apple', 'assets/social/apple.svg', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `link` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `name`, `logo`, `link`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Facebook', '/assets/social/facebook.png', NULL, 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(2, 'LinkedIn', '/assets/social/linkedin.png', 'https://www.linkedin.com/company/razinsoft', 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(3, 'Instagram', '/assets/social/instagram.png', NULL, 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(4, 'YouTube', '/assets/social/youtube.png', 'https://www.youtube.com/@razinsoft', 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(5, 'WhatsApp', '/assets/social/whatsapp.png', NULL, 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(6, 'Twitter', '/assets/social/twitter.png', NULL, 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(7, 'Telegram', '/assets/social/telegram.png', NULL, 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44'),
(8, 'Google Plus', '/assets/social/google-plus.png', NULL, 1, '2026-10-13 10:34:44', '2026-10-13 10:34:44');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration` int(11) DEFAULT NULL,
  `sale_limit` int(11) DEFAULT NULL,
  `is_popular` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sub_categories`
--

CREATE TABLE `sub_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `short_description_ar` varchar(255) DEFAULT NULL,
  `short_description_bn` text DEFAULT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `name_bn` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sub_thumbnail` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `sub_categories`
--

INSERT INTO `sub_categories` (`id`, `media_id`, `shop_id`, `name`, `short_description`, `short_description_ar`, `short_description_bn`, `name_ar`, `name_bn`, `slug`, `is_active`, `created_at`, `updated_at`, `sub_thumbnail`) VALUES
(1, NULL, 1, 'Mobile Phones', 'Browse Mobile Phones picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মোবাইল ফোন সামগ্রী এক্সপ্লোর করুন।', NULL, 'মোবাইল ফোন', NULL, 'mobile-phones', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Mobile-Phones.png'),
(2, NULL, 1, 'Laptops', 'Browse Laptops picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ল্যাপটপ সামগ্রী এক্সপ্লোর করুন।', NULL, 'ল্যাপটপ', NULL, 'laptops', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Laptops.png'),
(3, NULL, 1, 'Headphones', 'Browse Headphones picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হেডফোন সামগ্রী এক্সপ্লোর করুন।', NULL, 'হেডফোন', NULL, 'headphones', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Headphones.png'),
(4, NULL, 1, 'Smart Watches', 'Browse Smart Watches picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্মার্ট ওয়াচ সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্মার্ট ওয়াচ', NULL, 'smart-watches', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Smart-Watches.png'),
(5, NULL, 1, 'Cameras', 'Browse Cameras picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ক্যামেরা সামগ্রী এক্সপ্লোর করুন।', NULL, 'ক্যামেরা', NULL, 'cameras', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Cameras.png'),
(6, NULL, 1, 'Accessories', 'Browse Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'এক্সেসরিজ', NULL, 'accessories', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Accessories.png'),
(7, NULL, 1, 'Tablets', 'Browse Tablets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ট্যাবলেট সামগ্রী এক্সপ্লোর করুন।', NULL, 'ট্যাবলেট', NULL, 'tablets', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Tablets.png'),
(8, NULL, 1, 'Gaming Consoles', 'Browse Gaming Consoles picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গেমিং কনসোল সামগ্রী এক্সপ্লোর করুন।', NULL, 'গেমিং কনসোল', NULL, 'gaming-consoles', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Gaming-Consoles.png'),
(9, NULL, 1, 'Televisions', 'Browse Televisions picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের টেলিভিশন সামগ্রী এক্সপ্লোর করুন।', NULL, 'টেলিভিশন', NULL, 'televisions', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Televisions.png'),
(10, NULL, 1, 'Speakers', 'Browse Speakers picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্পিকার সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্পিকার', NULL, 'speakers', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Speakers.png'),
(11, NULL, 1, 'Power Banks', 'Browse Power Banks picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পাওয়ার ব্যাংক সামগ্রী এক্সপ্লোর করুন।', NULL, 'পাওয়ার ব্যাংক', NULL, 'power-banks', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Power-Banks.png'),
(12, NULL, 1, 'Computer Components', 'Browse Computer Components picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কম্পিউটার পার্টস সামগ্রী এক্সপ্লোর করুন।', NULL, 'কম্পিউটার পার্টস', NULL, 'computer-components', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Computer-Components.png'),
(13, NULL, 1, 'Networking Devices', 'Browse Networking Devices picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের নেটওয়ার্কিং ডিভাইস সামগ্রী এক্সপ্লোর করুন।', NULL, 'নেটওয়ার্কিং ডিভাইস', NULL, 'networking-devices', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Networking-Devices.png'),
(14, NULL, 1, 'Printers & Scanners', 'Browse Printers & Scanners picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের প্রিন্টার ও স্ক্যানার সামগ্রী এক্সপ্লোর করুন।', NULL, 'প্রিন্টার ও স্ক্যানার', NULL, 'printers-scanners', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Printers-&-Scanners.png'),
(15, NULL, 1, 'Wearable Devices', 'Browse Wearable Devices picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্মার্ট পরিধেয় সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্মার্ট পরিধেয় সামগ্রী', NULL, 'wearable-devices', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Accessories.png'),
(16, NULL, 1, 'Men\'s Wear', 'Browse Men\'s Wear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পুরুষদের পোশাক সামগ্রী এক্সপ্লোর করুন।', NULL, 'পুরুষদের পোশাক', NULL, 'mens-wear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Men\'s-Wear.png'),
(17, NULL, 1, 'Women\'s Wear', 'Browse Women\'s Wear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মহিলাদের পোশাক সামগ্রী এক্সপ্লোর করুন।', NULL, 'মহিলাদের পোশাক', NULL, 'womens-wear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Plus-Size-Fashion.png'),
(18, NULL, 1, 'Kids Fashion', 'Browse Kids Fashion picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের শিশুদের ফ্যাশন সামগ্রী এক্সপ্লোর করুন।', NULL, 'শিশুদের ফ্যাশন', NULL, 'kids-fashion', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Innerwear.png'),
(19, NULL, 1, 'Footwear', 'Browse Footwear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের জুতা ও স্যান্ডেল সামগ্রী এক্সপ্লোর করুন।', NULL, 'জুতা ও স্যান্ডেল', NULL, 'footwear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Footwear.png'),
(20, NULL, 1, 'Bags', 'Browse Bags picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্যাগ সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্যাগ', NULL, 'bags', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Bags.png'),
(21, NULL, 1, 'Watches', 'Browse Watches picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ঘড়ি সামগ্রী এক্সপ্লোর করুন।', NULL, 'ঘড়ি', NULL, 'watches', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Watches.png'),
(22, NULL, 1, 'Ethnic Wear', 'Browse Ethnic Wear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ঐতিহ্যবাহী পোশাক সামগ্রী এক্সপ্লোর করুন।', NULL, 'ঐতিহ্যবাহী পোশাক', NULL, 'ethnic-wear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Ethnic-Wear.png'),
(23, NULL, 1, 'Winter Clothing', 'Browse Winter Clothing picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের শীতের পোশাক সামগ্রী এক্সপ্লোর করুন।', NULL, 'শীতের পোশাক', NULL, 'winter-clothing', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/winter-coat.png'),
(24, NULL, 1, 'Sports Fashion', 'Browse Sports Fashion picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্পোর্টস পোশাক সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্পোর্টস পোশাক', NULL, 'sports-fashion', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Winter-Clothing.png'),
(25, NULL, 1, 'Innerwear', 'Browse Innerwear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের অন্তর্বাস সামগ্রী এক্সপ্লোর করুন।', NULL, 'অন্তর্বাস', NULL, 'innerwear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/shorts.png'),
(26, NULL, 1, 'Plus Size Fashion', 'Browse Plus Size Fashion picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের প্লাস সাইজ পোশাক সামগ্রী এক্সপ্লোর করুন।', NULL, 'প্লাস সাইজ পোশাক', NULL, 'plus-size-fashion', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/shorts.png'),
(27, NULL, 1, 'Travel Bags', 'Browse Travel Bags picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ট্রাভেল ব্যাগ সামগ্রী এক্সপ্লোর করুন।', NULL, 'ট্রাভেল ব্যাগ', NULL, 'travel-bags', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Travel-Bags.png'),
(28, NULL, 1, 'Jewelry Sets', 'Browse Jewelry Sets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের জুয়েলারি সেট সামগ্রী এক্সপ্লোর করুন।', NULL, 'জুয়েলারি সেট', NULL, 'jewelry-sets', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Jewelry & Accessories.png'),
(29, NULL, 1, 'Sunglasses', 'Browse Sunglasses picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের সানগ্লাস সামগ্রী এক্সপ্লোর করুন।', NULL, 'সানগ্লাস', NULL, 'sunglasses', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Sunglasses.png'),
(30, NULL, 1, 'Belts & Wallets', 'Browse Belts & Wallets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বেল্ট ও মানিব্যাগ সামগ্রী এক্সপ্লোর করুন।', NULL, 'বেল্ট ও মানিব্যাগ', NULL, 'belts-wallets', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Belts-&-Wallets.png'),
(31, NULL, 1, 'Skincare', 'Browse Skincare picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ত্বকের যত্ন সামগ্রী এক্সপ্লোর করুন।', NULL, 'ত্বকের যত্ন', NULL, 'skincare', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Margosa-oil-shampoo-food.png'),
(32, NULL, 1, 'Makeup', 'Browse Makeup picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মেকআপ সামগ্রী এক্সপ্লোর করুন।', NULL, 'মেকআপ', NULL, 'makeup', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Eyeshadow.png'),
(33, NULL, 1, 'Hair Care', 'Browse Hair Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের চুলের যত্ন সামগ্রী এক্সপ্লোর করুন।', NULL, 'চুলের যত্ন', NULL, 'hair-care', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Coconut Oil Shower Gel.jpg'),
(34, NULL, 1, 'Fragrances', 'Browse Fragrances picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পারফিউম ও সুগন্ধি সামগ্রী এক্সপ্লোর করুন।', NULL, 'পারফিউম ও সুগন্ধি', NULL, 'fragrances', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Facial-spray.png'),
(35, NULL, 1, 'Bath & Body', 'Browse Bath & Body picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বাথ ও বডি কেয়ার সামগ্রী এক্সপ্লোর করুন।', NULL, 'বাথ ও বডি কেয়ার', NULL, 'bath-body', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Coconut Oil Shower Gel.jpg'),
(36, NULL, 1, 'Personal Care Tools', 'Browse Personal Care Tools picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্যক্তিগত পরিচর্যার সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্যক্তিগত পরিচর্যার সামগ্রী', NULL, 'personal-care-tools', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/straw-hat.png'),
(37, NULL, 1, 'Nail Care', 'Browse Nail Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের নখের যত্ন সামগ্রী এক্সপ্লোর করুন।', NULL, 'নখের যত্ন', NULL, 'nail-care', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Beauty-Icon.png'),
(38, NULL, 1, 'Men Grooming', 'Browse Men Grooming picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পুরুষদের গ্রুমিং সামগ্রী এক্সপ্লোর করুন।', NULL, 'পুরুষদের গ্রুমিং', NULL, 'men-grooming', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Beauty-Icon.png'),
(39, NULL, 1, 'Beauty Devices', 'Browse Beauty Devices picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বিউটি ডিভাইস সামগ্রী এক্সপ্লোর করুন।', NULL, 'বিউটি ডিভাইস', NULL, 'beauty-devices', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Eyeshadow.png'),
(40, NULL, 1, 'Face Masks', 'Browse Face Masks picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ফেস মাস্ক সামগ্রী এক্সপ্লোর করুন।', NULL, 'ফেস মাস্ক', NULL, 'face-masks', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Vitamin C Serum (These Skincare Products).jpg'),
(41, NULL, 1, 'Organic Beauty', 'Browse Organic Beauty picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের অর্গানিক বিউটি পণ্য সামগ্রী এক্সপ্লোর করুন।', NULL, 'অর্গানিক বিউটি পণ্য', NULL, 'organic-beauty', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Toner.png'),
(42, NULL, 1, 'Sun Care', 'Browse Sun Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের সানস্ক্রিন ও সান কেয়ার সামগ্রী এক্সপ্লোর করুন।', NULL, 'সানস্ক্রিন ও সান কেয়ার', NULL, 'sun-care', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Cosmetics-Cream.png'),
(43, NULL, 1, 'Lip Care', 'Browse Lip Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ঠোঁটের যত্ন সামগ্রী এক্সপ্লোর করুন।', NULL, 'ঠোঁটের যত্ন', NULL, 'lip-care', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Lip-Gloss.png'),
(44, NULL, 1, 'Body Lotions', 'Browse Body Lotions picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বডি লোশন সামগ্রী এক্সপ্লোর করুন।', NULL, 'বডি লোশন', NULL, 'body-lotions', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Margosa-oil-shampoo-food.png'),
(45, NULL, 1, 'Salon Essentials', 'Browse Salon Essentials picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্যালুন সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্যালুন সামগ্রী', NULL, 'salon-essentials', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Mascaras.png'),
(46, NULL, 1, 'Furniture', 'Browse Furniture picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের আসবাবপত্র সামগ্রী এক্সপ্লোর করুন।', NULL, 'আসবাবপত্র', NULL, 'furniture', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/A-Charming-Floral-Armchair-that-Elegantly.png'),
(47, NULL, 1, 'Home Decor', 'Browse Home Decor picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হোম ডেকর সামগ্রী এক্সপ্লোর করুন।', NULL, 'হোম ডেকর', NULL, 'home-decor', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/shoes.png'),
(48, NULL, 1, 'Kitchen & Dining', 'Browse Kitchen & Dining picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কিচেন ও ডাইনিং সামগ্রী এক্সপ্লোর করুন।', NULL, 'কিচেন ও ডাইনিং', NULL, 'kitchen-dining', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Brown-wooden-table-and-four-Windsor-chairs-dining-set.png'),
(49, NULL, 1, 'Bedding', 'Browse Bedding picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বিছানা ও চাদর সামগ্রী এক্সপ্লোর করুন।', NULL, 'বিছানা ও চাদর', NULL, 'bedding', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Air-Conditioner.png'),
(50, NULL, 1, 'Lighting', 'Browse Lighting picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের লাইটিং ও বাতি সামগ্রী এক্সপ্লোর করুন।', NULL, 'লাইটিং ও বাতি', NULL, 'lighting', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Bluetooth-Mouse.png'),
(51, NULL, 1, 'Storage & Organization', 'Browse Storage & Organization picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্টোরেজ ও অর্গানাইজার সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্টোরেজ ও অর্গানাইজার', NULL, 'storage-organization', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Power-Bank.png'),
(52, NULL, 1, 'Curtains & Blinds', 'Browse Curtains & Blinds picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পর্দা ও ব্লাইন্ডস সামগ্রী এক্সপ্লোর করুন।', NULL, 'পর্দা ও ব্লাইন্ডস', NULL, 'curtains-blinds', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Blender.png'),
(53, NULL, 1, 'Bathroom Accessories', 'Browse Bathroom Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বাথরুম সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'বাথরুম সামগ্রী', NULL, 'bathroom-accessories', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Electric-Heater.png'),
(54, NULL, 1, 'Home Appliances', 'Browse Home Appliances picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গৃহস্থালি যন্ত্রপাতি সামগ্রী এক্সপ্লোর করুন।', NULL, 'গৃহস্থালি যন্ত্রপাতি', NULL, 'home-appliances', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Air-Conditioner.png'),
(55, NULL, 1, 'Wall Art', 'Browse Wall Art picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ওয়াল আর্ট ও ফ্রেম সামগ্রী এক্সপ্লোর করুন।', NULL, 'ওয়াল আর্ট ও ফ্রেম', NULL, 'wall-art', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Home-Appliance-Icon.png'),
(56, NULL, 1, 'Cleaning Tools', 'Browse Cleaning Tools picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পরিষ্কার-পরিচ্ছন্নতার সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'পরিষ্কার-পরিচ্ছন্নতার সামগ্রী', NULL, 'cleaning-tools', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Home-Appliance-Icon.png'),
(57, NULL, 1, 'Flooring', 'Browse Flooring picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ফ্লোরিং ও ম্যাট সামগ্রী এক্সপ্লোর করুন।', NULL, 'ফ্লোরিং ও ম্যাট', NULL, 'flooring', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Home-Appliance-Icon.png'),
(58, NULL, 1, 'Garden Decor', 'Browse Garden Decor picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বাগান সাজানোর জিনিস সামগ্রী এক্সপ্লোর করুন।', NULL, 'বাগান সাজানোর জিনিস', NULL, 'garden-decor', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Home-Appliance-Icon.png'),
(59, NULL, 1, 'Cookware', 'Browse Cookware picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের রান্নার পাত্র সামগ্রী এক্সপ্লোর করুন।', NULL, 'রান্নার পাত্র', NULL, 'cookware', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Home-Appliance-Icon.png'),
(60, NULL, 1, 'Tableware', 'Browse Tableware picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ডিনার সেট ও ক্রোকারিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'ডিনার সেট ও ক্রোকারিজ', NULL, 'tableware', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Home-Appliance-Icon.png'),
(61, NULL, 1, 'Beverages', 'Browse Beverages picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পানীয় ও জুস সামগ্রী এক্সপ্লোর করুন।', NULL, 'পানীয় ও জুস', NULL, 'beverages', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Snacks and brevarege/Beverages icon.png.png'),
(62, NULL, 1, 'Snacks', 'Browse Snacks picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্ন্যাকস ও নাস্তা সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্ন্যাকস ও নাস্তা', NULL, 'snacks', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Snacks and brevarege/Doughnuts.png.png'),
(63, NULL, 1, 'Cooking Essentials', 'Browse Cooking Essentials picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের রান্নার প্রয়োজনীয় উপাদান সামগ্রী এক্সপ্লোর করুন।', NULL, 'রান্নার প্রয়োজনীয় উপাদান', NULL, 'cooking-essentials', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Fruits-Icon.png.png'),
(64, NULL, 1, 'Dairy & Eggs', 'Browse Dairy & Eggs picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের দুধ ও ডিম সামগ্রী এক্সপ্লোর করুন।', NULL, 'দুধ ও ডিম', NULL, 'dairy-eggs', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Chicken Eggs.png'),
(65, NULL, 1, 'Cleaning Supplies', 'Browse Cleaning Supplies picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ক্লিনিং সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'ক্লিনিং সামগ্রী', NULL, 'cleaning-supplies', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Groceries-&-Essentials-Icon.png'),
(66, NULL, 1, 'Household Essentials', 'Browse Household Essentials picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের নিত্যপ্রয়োজনীয় গৃহস্থালি পণ্য সামগ্রী এক্সপ্লোর করুন।', NULL, 'নিত্যপ্রয়োজনীয় গৃহস্থালি পণ্য', NULL, 'household-essentials', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Groceries-&-Essentials-Icon.png'),
(67, NULL, 1, 'Rice & Grains', 'Browse Rice & Grains picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের চাল ও খাদ্যশস্য সামগ্রী এক্সপ্লোর করুন।', NULL, 'চাল ও খাদ্যশস্য', NULL, 'rice-grains', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Coriander-Seed-Powder.png.png'),
(68, NULL, 1, 'Spices & Seasonings', 'Browse Spices & Seasonings picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মসলা ও উপাদান সামগ্রী এক্সপ্লোর করুন।', NULL, 'মসলা ও উপাদান', NULL, 'spices-seasonings', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Red-Chillies-Masala.png.png'),
(69, NULL, 1, 'Frozen Foods', 'Browse Frozen Foods picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ফ্রোজেন ফুড সামগ্রী এক্সপ্লোর করুন।', NULL, 'ফ্রোজেন ফুড', NULL, 'frozen-foods', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Butter.png.png'),
(70, NULL, 1, 'Fresh Produce', 'Browse Fresh Produce picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের টাটকা শাকসবজি ও ফল সামগ্রী এক্সপ্লোর করুন।', NULL, 'টাটকা শাকসবজি ও ফল', NULL, 'fresh-produce', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Lays-Potato-Chips.png'),
(71, NULL, 1, 'Bakery Items', 'Browse Bakery Items picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বেকারি ও বিস্কুট সামগ্রী এক্সপ্লোর করুন।', NULL, 'বেকারি ও বিস্কুট', NULL, 'bakery-items', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Dairy Milk.png'),
(72, NULL, 1, 'Canned Foods', 'Browse Canned Foods picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ক্যানড ও টিনজাত খাবার সামগ্রী এক্সপ্লোর করুন।', NULL, 'ক্যানড ও টিনজাত খাবার', NULL, 'canned-foods', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Cottage Cheese.png'),
(73, NULL, 1, 'Breakfast Foods', 'Browse Breakfast Foods picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের সকালের নাস্তা সামগ্রী এক্সপ্লোর করুন।', NULL, 'সকালের নাস্তা', NULL, 'breakfast-foods', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Bananas.png'),
(74, NULL, 1, 'Pet Supplies', 'Browse Pet Supplies picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পোষা প্রাণীর সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'পোষা প্রাণীর সামগ্রী', NULL, 'pet-supplies', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/pet/Magic-CoCo-Coconut-Cat.png'),
(75, NULL, 1, 'Laundry Care', 'Browse Laundry Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের লন্ড্রি ও কাপড় ধোয়া সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'লন্ড্রি ও কাপড় ধোয়া সামগ্রী', NULL, 'laundry-care', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Grocery/Orange.png'),
(76, NULL, 1, 'Educational Toys', 'Browse Educational Toys picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের শিক্ষামূলক খেলনা সামগ্রী এক্সপ্লোর করুন।', NULL, 'শিক্ষামূলক খেলনা', NULL, 'educational-toys', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Toy-Gun.png'),
(77, NULL, 1, 'Action Figures', 'Browse Action Figures picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের অ্যাকশন ফিগার সামগ্রী এক্সপ্লোর করুন।', NULL, 'অ্যাকশন ফিগার', NULL, 'action-figures', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Colorful-Plastic-Building-Blocks-Toy.png'),
(78, NULL, 1, 'Board Games', 'Browse Board Games picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বোর্ড গেমস সামগ্রী এক্সপ্লোর করুন।', NULL, 'বোর্ড গেমস', NULL, 'board-games', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Pinwheel.png'),
(79, NULL, 1, 'Puzzles', 'Browse Puzzles picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ধাঁধা ও পাজল সামগ্রী এক্সপ্লোর করুন।', NULL, 'ধাঁধা ও পাজল', NULL, 'puzzles', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Toy-Gun.png'),
(80, NULL, 1, 'Remote Control Toys', 'Browse Remote Control Toys picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের রিমোট কন্ট্রোল খেলনা সামগ্রী এক্সপ্লোর করুন।', NULL, 'রিমোট কন্ট্রোল খেলনা', NULL, 'remote-control-toys', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Scooter.png'),
(81, NULL, 1, 'Outdoor Play', 'Browse Outdoor Play picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের আউটডোর খেলনা সামগ্রী এক্সপ্লোর করুন।', NULL, 'আউটডোর খেলনা', NULL, 'outdoor-play', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Duck-toys.png'),
(82, NULL, 1, 'Dolls & Playsets', 'Browse Dolls & Playsets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পুতুল ও প্লে-সেট সামগ্রী এক্সপ্লোর করুন।', NULL, 'পুতুল ও প্লে-সেট', NULL, 'dolls-playsets', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Kite-toys.png'),
(83, NULL, 1, 'Building Blocks', 'Browse Building Blocks picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বিল্ডিং ব্লকস সামগ্রী এক্সপ্লোর করুন।', NULL, 'বিল্ডিং ব্লকস', NULL, 'building-blocks', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Scooter.png'),
(84, NULL, 1, 'Pretend Play', 'Browse Pretend Play picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের প্রিটেন্ড প্লে খেলনা সামগ্রী এক্সপ্লোর করুন।', NULL, 'প্রিটেন্ড প্লে খেলনা', NULL, 'pretend-play', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Pinwheel.png'),
(85, NULL, 1, 'Ride On Toys', 'Browse Ride On Toys picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের রাইড-অন খেলনা ও গাড়ি সামগ্রী এক্সপ্লোর করুন।', NULL, 'রাইড-অন খেলনা ও গাড়ি', NULL, 'ride-on-toys', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Bicycle-toys.png'),
(86, NULL, 1, 'STEM Toys', 'Browse STEM Toys picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের বিজ্ঞান ও প্রযুক্তিভিত্তিক খেলনা সামগ্রী এক্সপ্লোর করুন।', NULL, 'বিজ্ঞান ও প্রযুক্তিভিত্তিক খেলনা', NULL, 'stem-toys', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Colorful-Plastic-Building-Blocks-Toy.png'),
(87, NULL, 1, 'Baby Toys', 'Browse Baby Toys picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ছোট শিশুদের খেলনা সামগ্রী এক্সপ্লোর করুন।', NULL, 'ছোট শিশুদের খেলনা', NULL, 'baby-toys', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Duck-toys.png'),
(88, NULL, 1, 'Card Games', 'Browse Card Games picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কার্ড গেমস সামগ্রী এক্সপ্লোর করুন।', NULL, 'কার্ড গেমস', NULL, 'card-games', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Colorful-Plastic-Building-Blocks-Toy.png'),
(89, NULL, 1, 'Toy Vehicles', 'Browse Toy Vehicles picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের খেলনা গাড়ি সামগ্রী এক্সপ্লোর করুন।', NULL, 'খেলনা গাড়ি', NULL, 'toy-vehicles', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Car-toys.png'),
(90, NULL, 1, 'Musical Toys', 'Browse Musical Toys picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের সঙ্গীতভিত্তিক খেলনা সামগ্রী এক্সপ্লোর করুন।', NULL, 'সঙ্গীতভিত্তিক খেলনা', NULL, 'musical-toys', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Toy/Teddy-bear.png'),
(91, NULL, 1, 'Fitness Equipment', 'Browse Fitness Equipment picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ফিটনেস যন্ত্রপাতি সামগ্রী এক্সপ্লোর করুন।', NULL, 'ফিটনেস যন্ত্রপাতি', NULL, 'fitness-equipment', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Football.png'),
(92, NULL, 1, 'Sportswear', 'Browse Sportswear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের খেলাধুলার পোশাক সামগ্রী এক্সপ্লোর করুন।', NULL, 'খেলাধুলার পোশাক', NULL, 'sportswear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Sports-Fashion.png'),
(93, NULL, 1, 'Camping Gear', 'Browse Camping Gear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ক্যাম্পিং সরঞ্জাম সামগ্রী এক্সপ্লোর করুন।', NULL, 'ক্যাম্পিং সরঞ্জাম', NULL, 'camping-gear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Basket-ball.png'),
(94, NULL, 1, 'Cycling', 'Browse Cycling picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের সাইকেল ও এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'সাইকেল ও এক্সেসরিজ', NULL, 'cycling', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Bat.png'),
(95, NULL, 1, 'Team Sports', 'Browse Team Sports picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের দলীয় খেলাধুলার সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'দলীয় খেলাধুলার সামগ্রী', NULL, 'team-sports', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Wickets.png'),
(96, NULL, 1, 'Outdoor Accessories', 'Browse Outdoor Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের আউটডোর এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'আউটডোর এক্সেসরিজ', NULL, 'outdoor-accessories', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Sports-Fashion.png'),
(97, NULL, 1, 'Running Gear', 'Browse Running Gear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের রানিং ও দৌড়ের সরঞ্জাম সামগ্রী এক্সপ্লোর করুন।', NULL, 'রানিং ও দৌড়ের সরঞ্জাম', NULL, 'running-gear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/BOB-MARTIN-Sensitive-Skin-Shampoo-with-tea-tree-oil.png'),
(98, NULL, 1, 'Yoga Supplies', 'Browse Yoga Supplies picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের যোগব্যায়াম সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'যোগব্যায়াম সামগ্রী', NULL, 'yoga-supplies', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Sponge.png'),
(99, NULL, 1, 'Hiking Equipment', 'Browse Hiking Equipment picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হাইকিং গিয়ার সামগ্রী এক্সপ্লোর করুন।', NULL, 'হাইকিং গিয়ার', NULL, 'hiking-equipment', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Innerwear.png'),
(100, NULL, 1, 'Fishing Gear', 'Browse Fishing Gear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মাছ ধরার সরঞ্জাম সামগ্রী এক্সপ্লোর করুন।', NULL, 'মাছ ধরার সরঞ্জাম', NULL, 'fishing-gear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Meow-Meow-Can-Tuna-Topping-Chicken-in-Jelly-Cat-Wet-Food.png'),
(101, NULL, 1, 'Water Sports', 'Browse Water Sports picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের জলক্রীড়া সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'জলক্রীড়া সামগ্রী', NULL, 'water-sports', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Snowboard.png'),
(102, NULL, 1, 'Winter Sports', 'Browse Winter Sports picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের শীতকালীন খেলাধুলার পণ্য সামগ্রী এক্সপ্লোর করুন।', NULL, 'শীতকালীন খেলাধুলার পণ্য', NULL, 'winter-sports', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Shuttlecock.png'),
(103, NULL, 1, 'Exercise Machines', 'Browse Exercise Machines picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্যায়ামের মেশিন সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্যায়ামের মেশিন', NULL, 'exercise-machines', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Snowboard.png'),
(104, NULL, 1, 'Sports Protection', 'Browse Sports Protection picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের নিরাপত্তা সরঞ্জাম সামগ্রী এক্সপ্লোর করুন।', NULL, 'নিরাপত্তা সরঞ্জাম', NULL, 'sports-protection', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Items/Hockey-Stick.png'),
(105, NULL, 1, 'Travel Outdoor Gear', 'Browse Travel Outdoor Gear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ভ্রমণ সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'ভ্রমণ সামগ্রী', NULL, 'travel-outdoor-gear', 1, '2026-10-13 10:34:51', '2026-10-14 17:17:56', 'files/1/Icon/Sports-&-Outdo..png'),
(106, NULL, 1, 'Fiction Books', 'Browse Fiction Books picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কল্পকাহিনী ও উপন্যাস সামগ্রী এক্সপ্লোর করুন।', NULL, 'কল্পকাহিনী ও উপন্যাস', NULL, 'fiction-books', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(107, NULL, 1, 'Academic Books', 'Browse Academic Books picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের একাডেমিক বই সামগ্রী এক্সপ্লোর করুন।', NULL, 'একাডেমিক বই', NULL, 'academic-books', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(108, NULL, 1, 'Children Books', 'Browse Children Books picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ছোটদের বই সামগ্রী এক্সপ্লোর করুন।', NULL, 'ছোটদের বই', NULL, 'children-books', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(109, NULL, 1, 'Office Supplies', 'Browse Office Supplies picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের অফিস সাপ্লাই সামগ্রী এক্সপ্লোর করুন।', NULL, 'অফিস সাপ্লাই', NULL, 'office-supplies', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(110, NULL, 1, 'Notebooks', 'Browse Notebooks picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের খাতা ও নোটবুক সামগ্রী এক্সপ্লোর করুন।', NULL, 'খাতা ও নোটবুক', NULL, 'notebooks', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(111, NULL, 1, 'Art Supplies', 'Browse Art Supplies picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের আর্ট ও ড্রয়িং সরঞ্জাম সামগ্রী এক্সপ্লোর করুন।', NULL, 'আর্ট ও ড্রয়িং সরঞ্জাম', NULL, 'art-supplies', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(112, NULL, 1, 'Religious Books', 'Browse Religious Books picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ধর্মীয় বই সামগ্রী এক্সপ্লোর করুন।', NULL, 'ধর্মীয় বই', NULL, 'religious-books', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(113, NULL, 1, 'Comics & Manga', 'Browse Comics & Manga picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কমিকস ও মাঙ্গা সামগ্রী এক্সপ্লোর করুন।', NULL, 'কমিকস ও মাঙ্গা', NULL, 'comics-manga', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/comic.png'),
(114, NULL, 1, 'Exam Preparation', 'Browse Exam Preparation picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের পরীক্ষার প্রস্তুতিমূলক বই সামগ্রী এক্সপ্লোর করুন।', NULL, 'পরীক্ষার প্রস্তুতিমূলক বই', NULL, 'exam-preparation', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(115, NULL, 1, 'Journals & Diaries', 'Browse Journals & Diaries picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের জার্নাল ও ডায়েরি সামগ্রী এক্সপ্লোর করুন।', NULL, 'জার্নাল ও ডায়েরি', NULL, 'journals-diaries', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(116, NULL, 1, 'School Supplies', 'Browse School Supplies picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্কুল সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্কুল সামগ্রী', NULL, 'school-supplies', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(117, NULL, 1, 'Pens & Writing', 'Browse Pens & Writing picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কলম ও লেখার সরঞ্জাম সামগ্রী এক্সপ্লোর করুন।', NULL, 'কলম ও লেখার সরঞ্জাম', NULL, 'pens-writing', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(118, NULL, 1, 'Craft Materials', 'Browse Craft Materials picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হস্তশিল্প ও ক্রাফট সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'হস্তশিল্প ও ক্রাফট সামগ্রী', NULL, 'craft-materials', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(119, NULL, 1, 'Business Books', 'Browse Business Books picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্যবসা ও ক্যারিয়ার বই সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্যবসা ও ক্যারিয়ার বই', NULL, 'business-books', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(120, NULL, 1, 'Reference Books', 'Browse Reference Books picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের রেফারেন্স বই সামগ্রী এক্সপ্লোর করুন।', NULL, 'রেফারেন্স বই', NULL, 'reference-books', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Books-Icon.png'),
(121, NULL, 1, 'Car Accessories', 'Browse Car Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গাড়ির এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'গাড়ির এক্সেসরিজ', NULL, 'car-accessories', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Accessories.png'),
(122, NULL, 1, 'Motorbike Accessories', 'Browse Motorbike Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মোটরসাইকেল পার্টস ও এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'মোটরসাইকেল পার্টস ও এক্সেসরিজ', NULL, 'motorbike-accessories', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Accessories.png'),
(123, NULL, 1, 'Engine Oils', 'Browse Engine Oils picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ইঞ্জিন অয়েল ও লুব্রিকেন্ট সামগ্রী এক্সপ্লোর করুন।', NULL, 'ইঞ্জিন অয়েল ও লুব্রিকেন্ট', NULL, 'engine-oils', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(124, NULL, 1, 'Tyres & Wheels', 'Browse Tyres & Wheels picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের টায়ার ও চাকা সামগ্রী এক্সপ্লোর করুন।', NULL, 'টায়ার ও চাকা', NULL, 'tyres-wheels', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(125, NULL, 1, 'Car Care', 'Browse Car Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গাড়ির যত্ন ও ক্লিনিং সামগ্রী এক্সপ্লোর করুন।', NULL, 'গাড়ির যত্ন ও ক্লিনিং', NULL, 'car-care', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(126, NULL, 1, 'Tools & Equipment', 'Browse Tools & Equipment picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের টুলস ও যন্ত্রপাতি সামগ্রী এক্সপ্লোর করুন।', NULL, 'টুলস ও যন্ত্রপাতি', NULL, 'tools-equipment', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(127, NULL, 1, 'Interior Accessories', 'Browse Interior Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গাড়ির ভেতরের এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'গাড়ির ভেতরের এক্সেসরিজ', NULL, 'interior-accessories', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Accessories.png'),
(128, NULL, 1, 'Exterior Accessories', 'Browse Exterior Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গাড়ির বাইরের পার্টস সামগ্রী এক্সপ্লোর করুন।', NULL, 'গাড়ির বাইরের পার্টস', NULL, 'exterior-accessories', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Electronics su-cstegory/Accessories.png'),
(129, NULL, 1, 'Helmets & Safety Gear', 'Browse Helmets & Safety Gear picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হেলমেট ও সেফটি গিয়ার সামগ্রী এক্সপ্লোর করুন।', NULL, 'হেলমেট ও সেফটি গিয়ার', NULL, 'helmets-safety-gear', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(130, NULL, 1, 'Battery & Chargers', 'Browse Battery & Chargers picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্যাটারি ও চার্জার সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্যাটারি ও চার্জার', NULL, 'battery-chargers', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(131, NULL, 1, 'GPS & Navigation', 'Browse GPS & Navigation picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের জিপিএস ও নেভিগেশন সামগ্রী এক্সপ্লোর করুন।', NULL, 'জিপিএস ও নেভিগেশন', NULL, 'gps-navigation', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(132, NULL, 1, 'Car Audio', 'Browse Car Audio picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কার সাউন্ড সিস্টেম সামগ্রী এক্সপ্লোর করুন।', NULL, 'কার সাউন্ড সিস্টেম', NULL, 'car-audio', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(133, NULL, 1, 'Emergency Kits', 'Browse Emergency Kits picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের জরুরি কিট সামগ্রী এক্সপ্লোর করুন।', NULL, 'জরুরি কিট', NULL, 'emergency-kits', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(134, NULL, 1, 'Lubricants', 'Browse Lubricants picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের লুব্রিকেন্ট ও তেল সামগ্রী এক্সপ্লোর করুন।', NULL, 'লুব্রিকেন্ট ও তেল', NULL, 'lubricants', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(135, NULL, 1, 'Seat Covers', 'Browse Seat Covers picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের সিট কভার সামগ্রী এক্সপ্লোর করুন।', NULL, 'সিট কভার', NULL, 'seat-covers', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Icon/Automotive-Icon.png'),
(136, NULL, 1, 'Vitamins & Supplements', 'Browse Vitamins & Supplements picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ভিটামিন ও সাপ্লিমেন্ট সামগ্রী এক্সপ্লোর করুন।', NULL, 'ভিটামিন ও সাপ্লিমেন্ট', NULL, 'vitamins-supplements', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(137, NULL, 1, 'Medical Supplies', 'Browse Medical Supplies picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মেডিকেল সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'মেডিকেল সামগ্রী', NULL, 'medical-supplies', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg');
INSERT INTO `sub_categories` (`id`, `media_id`, `shop_id`, `name`, `short_description`, `short_description_ar`, `short_description_bn`, `name_ar`, `name_bn`, `slug`, `is_active`, `created_at`, `updated_at`, `sub_thumbnail`) VALUES
(138, NULL, 1, 'Wellness Devices', 'Browse Wellness Devices picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্বাস্থ্য পর্যবেক্ষণ ডিভাইস সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্বাস্থ্য পর্যবেক্ষণ ডিভাইস', NULL, 'wellness-devices', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(139, NULL, 1, 'Personal Hygiene', 'Browse Personal Hygiene picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্যক্তিগত স্বাস্থ্যবিধি সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্যক্তিগত স্বাস্থ্যবিধি', NULL, 'personal-hygiene', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(140, NULL, 1, 'Sexual Wellness', 'Browse Sexual Wellness picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের যৌন স্বাস্থ্য ও সুস্থতা সামগ্রী এক্সপ্লোর করুন।', NULL, 'যৌন স্বাস্থ্য ও সুস্থতা', NULL, 'sexual-wellness', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(141, NULL, 1, 'Health Monitors', 'Browse Health Monitors picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হেলথ মনিটর ও প্রেসার মেশিন সামগ্রী এক্সপ্লোর করুন।', NULL, 'হেলথ মনিটর ও প্রেসার মেশিন', NULL, 'health-monitors', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(142, NULL, 1, 'Herbal Supplements', 'Browse Herbal Supplements picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ভেষজ ও হারবাল সাপ্লিমেন্ট সামগ্রী এক্সপ্লোর করুন।', NULL, 'ভেষজ ও হারবাল সাপ্লিমেন্ট', NULL, 'herbal-supplements', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(143, NULL, 1, 'First Aid', 'Browse First Aid picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের প্রাথমিক চিকিৎসা সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'প্রাথমিক চিকিৎসা সামগ্রী', NULL, 'first-aid', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(144, NULL, 1, 'Mobility Aids', 'Browse Mobility Aids picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হাঁটাহাঁটির সহায়ক সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'হাঁটাহাঁটির সহায়ক সামগ্রী', NULL, 'mobility-aids', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Lip-Gloss.png'),
(145, NULL, 1, 'Sleep Support', 'Browse Sleep Support picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ঘুমের সহায়ক সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'ঘুমের সহায়ক সামগ্রী', NULL, 'sleep-support', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Mirror.png'),
(146, NULL, 1, 'Protein Nutrition', 'Browse Protein Nutrition picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের প্রোটিন ও পুষ্টি উপাদান সামগ্রী এক্সপ্লোর করুন।', NULL, 'প্রোটিন ও পুষ্টি উপাদান', NULL, 'protein-nutrition', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(147, NULL, 1, 'Mental Wellness', 'Browse Mental Wellness picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মানসিক প্রশান্তি সামগ্রী সামগ্রী এক্সপ্লোর করুন।', NULL, 'মানসিক প্রশান্তি সামগ্রী', NULL, 'mental-wellness', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(148, NULL, 1, 'Oral Care', 'Browse Oral Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের দাঁতের যত্ন সামগ্রী এক্সপ্লোর করুন।', NULL, 'দাঁতের যত্ন', NULL, 'oral-care', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(149, NULL, 1, 'Sanitary Care', 'Browse Sanitary Care picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্যানিটারি ও হাইজিন কেয়ার সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্যানিটারি ও হাইজিন কেয়ার', NULL, 'sanitary-care', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/223 Pcs Stem Learning Block Preschool Educational Toys.jpg'),
(150, NULL, 1, 'Therapy Equipment', 'Browse Therapy Equipment picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের থেরাপি যন্ত্রপাতি সামগ্রী এক্সপ্লোর করুন।', NULL, 'থেরাপি যন্ত্রপাতি', NULL, 'therapy-equipment', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/med-2.jpg'),
(151, NULL, 1, 'Necklaces', 'Browse Necklaces picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গলার হার ও নেকলেস সামগ্রী এক্সপ্লোর করুন।', NULL, 'গলার হার ও নেকলেস', NULL, 'necklaces', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Bags.png'),
(152, NULL, 1, 'Earrings', 'Browse Earrings picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কানের দুল সামগ্রী এক্সপ্লোর করুন।', NULL, 'কানের দুল', NULL, 'earrings', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Bags.png'),
(153, NULL, 1, 'Rings', 'Browse Rings picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের আংটি সামগ্রী এক্সপ্লোর করুন।', NULL, 'আংটি', NULL, 'rings', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Sunglasses.png'),
(154, NULL, 1, 'Bracelets', 'Browse Bracelets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্রেসলেট সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্রেসলেট', NULL, 'bracelets', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Jewelry-Sets.png'),
(155, NULL, 1, 'Wallets', 'Browse Wallets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের মানিব্যাগ সামগ্রী এক্সপ্লোর করুন।', NULL, 'মানিব্যাগ', NULL, 'wallets', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Belts-&-Wallets.png'),
(156, NULL, 1, 'Anklets', 'Browse Anklets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের নূপুর ও পায়েল সামগ্রী এক্সপ্লোর করুন।', NULL, 'নূপুর ও পায়েল', NULL, 'anklets', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Winter-Clothing.png'),
(157, NULL, 1, 'Brooches', 'Browse Brooches picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের ব্রোচ ও পিন সামগ্রী এক্সপ্লোর করুন।', NULL, 'ব্রোচ ও পিন', NULL, 'brooches', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Nail-polish.png'),
(158, NULL, 1, 'Hair Accessories', 'Browse Hair Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের চুলের এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'চুলের এক্সেসরিজ', NULL, 'hair-accessories', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Toner.png'),
(159, NULL, 1, 'Handbags', 'Browse Handbags picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের হ্যান্ডব্যাগ সামগ্রী এক্সপ্লোর করুন।', NULL, 'হ্যান্ডব্যাগ', NULL, 'handbags', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Handbag.png'),
(160, NULL, 1, 'Scarves', 'Browse Scarves picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের স্কার্ফ ও ওড়না সামগ্রী এক্সপ্লোর করুন।', NULL, 'স্কার্ফ ও ওড়না', NULL, 'scarves', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Cosmetics-Cream.png'),
(161, NULL, 1, 'Keychains', 'Browse Keychains picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের চাবির রিং সামগ্রী এক্সপ্লোর করুন।', NULL, 'চাবির রিং', NULL, 'keychains', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Facial-spray.png'),
(162, NULL, 1, 'Cufflinks', 'Browse Cufflinks picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের কাফলিঙ্কস সামগ্রী এক্সপ্লোর করুন।', NULL, 'কাফলিঙ্কস', NULL, 'cufflinks', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Eyeshadow.png'),
(163, NULL, 1, 'Luxury Accessories', 'Browse Luxury Accessories picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের লাক্সারি এক্সেসরিজ সামগ্রী এক্সপ্লোর করুন।', NULL, 'লাক্সারি এক্সেসরিজ', NULL, 'luxury-accessories', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Gold Nekless Set.jpg'),
(164, NULL, 1, 'Gift Sets', 'Browse Gift Sets picks designed for reliable use, style, and smart shopping.', 'দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের গিফট সেট সামগ্রী এক্সপ্লোর করুন।', NULL, 'গিফট সেট', NULL, 'gift-sets', 1, '2026-10-13 10:34:52', '2026-10-14 17:17:56', 'files/1/Items/Gold Nekless Set.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `balance` double NOT NULL DEFAULT 0,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier_transactions`
--

CREATE TABLE `supplier_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_no` varchar(255) DEFAULT NULL,
  `transaction_date` date NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'credit' COMMENT 'credit, debit',
  `amount` double NOT NULL DEFAULT 0,
  `is_paid` tinyint(1) NOT NULL DEFAULT 0,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supports`
--

CREATE TABLE `supports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_items`
--

CREATE TABLE `support_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `icon` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `ar_title` varchar(255) DEFAULT NULL,
  `description` varchar(255) NOT NULL,
  `ar_description` varchar(255) DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `support_items`
--

INSERT INTO `support_items` (`id`, `icon`, `title`, `ar_title`, `description`, `ar_description`, `order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'support-items/osNt4Gz4CHjhDdVCSl5Gu5jYX0obuL7jCrjUFnFV.svg', 'Secure Payments', 'নিরাপদ পেমেন্ট', '100% safe & trusted', '১০০% নিরাপদ ও বিশ্বস্ত', 1, 1, '2026-10-13 10:34:45', '2026-10-14 19:48:05'),
(2, 'support-items/vHkheikztGFItJb9RjHembO9BQYhROZBj4H3NkTb.jpg', 'Free Delivery', 'ফ্রি ডেলিভারি', 'On orders over 999', '৯৯৯ টাকার বেশি অর্ডারে', 2, 1, '2026-10-13 10:34:45', '2026-10-15 11:43:51'),
(3, 'assets/icons/card_support.svg', '100% Authentic', '১০০% আসল পণ্য', 'Genuine products only', 'শুধুমাত্র খাঁটি ও আসল পণ্য', 3, 1, '2026-10-13 10:34:45', '2026-10-14 19:32:15'),
(4, 'support-items/NiSpiJOfl8pNDfS1U6xoLlDSZde0YWvuo4hlm2Ts.svg', '24/7 Support', '২৪/৭ কাস্টমার সাপোর্ট', 'We are always here', 'সর্বদা আপনার সেবায় প্রস্তুত', 4, 1, '2026-10-13 10:34:45', '2026-10-14 19:49:01'),
(5, 'support-items/sc8BfUiKycpAzqtAT1OPhHIXSDAcSx7eyOvLBWVd.svg', 'Easy Returns', 'সহজ রিটার্ন সুবিধা', 'Hassle free returns', 'ঝামেলাহীন ও দ্রুত রিটার্ন পলিসি', 5, 1, '2026-10-13 10:34:45', '2026-10-15 11:43:34');

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `ticket_number` varchar(255) NOT NULL,
  `order_number` varchar(255) DEFAULT NULL,
  `issue_type` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `ticket_start` timestamp NULL DEFAULT NULL,
  `ticket_end` timestamp NULL DEFAULT NULL,
  `user_chat` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_ticket_attachments`
--

CREATE TABLE `support_ticket_attachments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `support_ticket_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_ticket_messages`
--

CREATE TABLE `support_ticket_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `support_ticket_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_highlighted` tinyint(1) NOT NULL DEFAULT 0,
  `message` longtext NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `s_m_s_configs`
--

CREATE TABLE `s_m_s_configs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  `provider` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `theme_colors`
--

CREATE TABLE `theme_colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `primary` varchar(255) NOT NULL,
  `secondary` varchar(255) NOT NULL,
  `variant_50` varchar(255) DEFAULT NULL,
  `variant_100` varchar(255) DEFAULT NULL,
  `variant_200` varchar(255) DEFAULT NULL,
  `variant_300` varchar(255) DEFAULT NULL,
  `variant_400` varchar(255) DEFAULT NULL,
  `variant_500` varchar(255) DEFAULT NULL,
  `variant_600` varchar(255) DEFAULT NULL,
  `variant_700` varchar(255) DEFAULT NULL,
  `variant_800` varchar(255) DEFAULT NULL,
  `variant_900` varchar(255) DEFAULT NULL,
  `variant_950` varchar(255) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `theme_colors`
--

INSERT INTO `theme_colors` (`id`, `primary`, `secondary`, `variant_50`, `variant_100`, `variant_200`, `variant_300`, `variant_400`, `variant_500`, `variant_600`, `variant_700`, `variant_800`, `variant_900`, `variant_950`, `is_default`, `created_at`, `updated_at`) VALUES
(1, '#EE456B', '#FEE5E8', '#FFF1F3', '#FEE5E8', '#FCCFD6', '#FAA7B5', '#F7758F', '#EE456B', '#DD2C5C', '#B91747', '#9B1642', '#84173E', '#4A071D', 0, NULL, '2026-10-14 19:06:42'),
(2, '#10b981', '#d1fae5', '#ecfdf5', '#d1fae5', '#a7f3d0', '#6ee7b7', '#34d399', '#10b981', '#059669', '#047857', '#065f46', '#064e3b', '#022c22', 0, NULL, '2026-10-14 19:06:42'),
(3, '#2563eb', '#dbeafe', '#eff6ff', '#dbeafe', '#bfdbfe', '#93c5fd', '#60a5fa', '#2563eb', '#1d4ed8', '#1e40af', '#1e3a8a', '#172554', '#0f172a', 0, NULL, '2026-10-14 19:06:42'),
(4, '#f97316', '#ffedd5', '#fff7ed', '#ffedd5', '#fed7aa', '#fdba74', '#fb923c', '#f97316', '#ea580c', '#c2410c', '#9a3412', '#7c2d12', '#431407', 1, NULL, '2026-10-14 19:06:42'),
(5, '#0d9488', '#ccfbf1', '#f0fdfa', '#ccfbf1', '#99f6e4', '#5eead4', '#2dd4bf', '#0d9488', '#0f766e', '#115e59', '#134e4a', '#042f2e', '#021a19', 0, NULL, '2026-10-14 19:06:42'),
(6, '#a855f7', '#f3e8ff', '#faf5ff', '#f3e8ff', '#e9d5ff', '#d8b4fe', '#c084fc', '#a855f7', '#9333ea', '#7e22ce', '#6b21a8', '#581c87', '#3b0764', 0, NULL, '2026-10-14 19:06:42'),
(7, '#8b5cf6', '#ede9fe', '#f5f3ff', '#ede9fe', '#ddd6fe', '#c4b5fd', '#a78bfa', '#8b5cf6', '#7c3aed', '#6d28d9', '#5b21b6', '#4c1d95', '#2e1065', 0, NULL, '2026-10-14 19:06:42'),
(8, '#0f172a', '#f1f5f9', '#f8fafc', '#f1f5f9', '#e2e8f0', '#cbd5e1', '#94a3b8', '#64748b', '#475569', '#334155', '#1e293b', '#0f172a', '#020617', 0, NULL, '2026-10-14 19:06:42');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_issue_types`
--

CREATE TABLE `ticket_issue_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `wallet_id` bigint(20) UNSIGNED NOT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `is_commission` tinyint(1) NOT NULL DEFAULT 0,
  `type` varchar(255) NOT NULL DEFAULT 'credit',
  `transaction_id` varchar(255) DEFAULT NULL,
  `purpose` varchar(255) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `translate_utilities`
--

CREATE TABLE `translate_utilities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sub_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `color_id` bigint(20) UNSIGNED DEFAULT NULL,
  `size_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `lang` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `shop_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'pcs', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(2, 'kg', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(3, 'g', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(4, 'ml', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(5, 'l', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(6, 'pack', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(7, 'dozen', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(8, 'box', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(9, 'bottle', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52'),
(10, 'jar', 1, 1, '2026-10-13 10:34:52', '2026-10-13 10:34:52');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `phone_verified_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `driving_lience` varchar(255) DEFAULT NULL,
  `vehicle_type` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `phone_code` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `auth_type` varchar(255) DEFAULT NULL,
  `auth_id` varchar(255) DEFAULT NULL,
  `last_online` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `last_name`, `phone`, `email`, `media_id`, `password`, `gender`, `date_of_birth`, `is_active`, `email_verified_at`, `phone_verified_at`, `remember_token`, `driving_lience`, `vehicle_type`, `created_at`, `updated_at`, `deleted_at`, `country`, `phone_code`, `shop_id`, `auth_type`, `auth_id`, `last_online`) VALUES
(1, 'Super Admin', NULL, '01000000001', 'root@readyecommerce.com', 1, '$2y$12$.dhj0uPzeQYhcpFAVYSSjuBAzERUbyR8j2yzH/vLAyn1qJi6bLL1u', 'female', '2005-05-11', 1, '2026-10-13 10:34:45', '2026-10-13 10:34:45', 'g3hE0fiRduAIg0peaw87XZPAQxSlY4b7Y4Td6nvj4VgI8aQypqn7s2TiuJsq', NULL, NULL, '2026-10-13 10:34:45', '2026-10-13 10:34:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'Admin', NULL, '01000000002', 'admin@readyecommerce.com', 2, '$2y$12$as8OXtH6gusdi.Utk2hu8OCLrYPWEQXOY4oMQrRN2KMyJLLyslfku', 'female', '2008-06-24', 1, '2026-10-13 10:34:46', '2026-10-13 10:34:46', 'yWta30sUMa', NULL, NULL, '2026-10-13 10:34:46', '2026-10-13 10:34:46', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Visitor', NULL, '01000000003', 'visitor@readyecommerce.com', 3, '$2y$12$ZQpnnRY2tKFv8thBdUx/OO8qATK8VqgYXtQvkWF1e6eKXgNtuPoH2', 'female', '1977-04-09', 1, '2026-10-13 10:34:46', '2026-10-13 10:34:46', 'wN7njJ0rmK', NULL, NULL, '2026-10-13 10:34:46', '2026-10-13 10:34:46', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'Demo Customer', NULL, '01000000405', 'user@readyecommerce.com', 4, '$2y$12$vFJXXCOZzmDmDRARPofldu79brVAhxjK4s8PaGWldJGhDJ2Ar0w/S', 'male', '2024-05-31', 1, '2026-10-13 10:34:46', '2026-10-13 10:34:46', 'TdJNAOYuHo', NULL, NULL, '2026-10-13 10:34:46', '2026-10-15 15:48:16', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-15 15:58:16'),
(5, 'Prof. Retta Wolf', NULL, '(330) 873-7529', 'baron88@example.com', 5, '$2y$12$zN.D85dLM2kzo9ptN1.yoOqgYpswMGcgafhQUTDgitclM2oUiwr46', 'female', '1978-01-22', 1, '2026-10-13 10:34:46', '2026-10-13 10:34:46', 'ZQ3n31aMPR', NULL, NULL, '2026-10-13 10:34:46', '2026-10-13 10:34:46', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'Miss Elisa Stanton DDS', NULL, '+1 (276) 318-6765', 'rmcclure@example.net', 6, '$2y$12$4NXGngjcZqGV0ss7rJNeleAhNUM0rULtY0upGqvVV3kYfm8nX8Eyi', 'male', '2012-07-08', 1, '2026-10-13 10:34:46', '2026-10-13 10:34:46', 'dyKzGkWPn5', NULL, NULL, '2026-10-13 10:34:46', '2026-10-13 10:34:46', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'Fae Hermiston', NULL, '+12835189894', 'rowena69@example.com', 7, '$2y$12$R1lsF9pjM6Y3YiKHGXfV1u3hgRFWMaE9MiP5pfjCyQSo3Xxd7ktxe', 'male', '1982-10-05', 0, '2026-10-13 10:34:47', '2026-10-13 10:34:47', 'i0DCBkr2Cg', NULL, NULL, '2026-10-13 10:34:47', '2026-10-13 10:34:47', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'Domenick Eichmann', NULL, '+1.828.805.5988', 'hammes.jace@example.org', 8, '$2y$12$i0pMCc7fY1mrkn7UnDGs5ONS2jusZ2C9lAP28zxJOOnNpGpGxf74a', 'female', '2000-08-16', 1, '2026-10-13 10:34:47', '2026-10-13 10:34:47', 'Of407RFI6F', NULL, NULL, '2026-10-13 10:34:47', '2026-10-13 10:34:47', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'Mrs. Clemmie Conroy DVM', NULL, '(820) 653-1918', 'leuschke.cassandre@example.org', 9, '$2y$12$7pxa4dcAj.7gGoWZuG/6gOYb3YXrNsgnHIiVpwaxnfkAWoh4XlyeW', 'female', '2016-01-09', 1, '2026-10-13 10:34:47', '2026-10-13 10:34:47', 'dLKulBHiP0', NULL, NULL, '2026-10-13 10:34:47', '2026-10-13 10:34:47', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'Dr. Billy Shields', NULL, '423-257-6436', 'graham.johnathan@example.com', 10, '$2y$12$4sNeD5Pc/2vrcjrd2mt3AO2QCuMDE9bSaCmN0FUopnAM0HMzrJAJG', 'female', '1975-05-23', 0, '2026-10-13 10:34:47', '2026-10-13 10:34:47', '3DlqGdRIEI', NULL, NULL, '2026-10-13 10:34:47', '2026-10-13 10:34:47', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'Mr. Keegan Beer V', NULL, '980.505.1708', 'mante.harvey@example.net', 11, '$2y$12$4Ikk6D6Q282QQlh4dI6LvODcV/metBtua8kH2sPjth/efp9deILni', 'male', '2017-07-29', 0, '2026-10-13 10:34:47', '2026-10-13 10:34:47', '0OlgZPY0le', NULL, NULL, '2026-10-13 10:34:47', '2026-10-13 10:34:47', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'Gail Conn', NULL, '+1-785-855-0804', 'elwin.christiansen@example.net', 12, '$2y$12$iB1KYskhPWgVHhG83HEAweEj6WOPlzvXE4aMsq0aRl6t7vWC9RaNG', 'female', '1988-02-12', 1, '2026-10-13 10:34:47', '2026-10-13 10:34:47', '5GN4CWcoaf', NULL, NULL, '2026-10-13 10:34:47', '2026-10-13 10:34:47', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'Ms. Kaylin Renner I', NULL, '+18634269701', 'cmorissette@example.com', 13, '$2y$12$fq5xKxQkG25afysCgD3QBOYwdHDMozIcMG1XYShEpAN81C7nYGyoC', 'male', '2015-12-06', 1, '2026-10-13 10:34:48', '2026-10-13 10:34:48', 'LZJKWuwZ4L', NULL, NULL, '2026-10-13 10:34:48', '2026-10-13 10:34:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'Lexus Fisher', NULL, '+1.432.337.9717', 'fheathcote@example.com', 14, '$2y$12$zUkP1KmI7DZYa9ydc2SB2OnynhsTI3H/TQWCMEPy23pgXsEaZugC.', 'female', '2004-12-05', 1, '2026-10-13 10:34:48', '2026-10-13 10:34:48', 'aNSZvCEXd9', NULL, NULL, '2026-10-13 10:34:48', '2026-10-13 10:34:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'Demo Rider', NULL, '0170000000', 'rider@readyecommerce.com', 15, '$2y$12$bmYo7x7A6gl7gYtLgSWV0eOPh3G1K9Ygy54JDuixJ4g1JX3UYC41C', 'male', '1984-08-29', 1, '2026-10-13 10:34:48', '2026-10-13 10:34:48', 'Novg7gzPNC', NULL, NULL, '2026-10-13 10:34:48', '2026-10-13 10:34:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, 'Miss Salma Bernhard V', NULL, '862.847.3454', 'wade.stiedemann@example.org', 16, '$2y$12$.KqWerohMgyFi7d2YuYaduuBNFuXAw6OrOyTBpNpHmDif/bR2NmR.', 'female', '1971-03-19', 1, '2026-10-13 10:34:49', '2026-10-13 10:34:49', 'MsV7QWck2g', NULL, NULL, '2026-10-13 10:34:49', '2026-10-13 10:34:49', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, 'Test Shop', NULL, '01100000001', 'shop@readyecommerce.com', 19, '$2y$12$4i0NPjb5bnCQEBrmqBsueu/jQ/uWHoOvNsX2obT3P5nr.Dh3RPMaK', 'female', '1983-06-13', 1, '2026-10-13 10:34:49', '2026-10-13 10:34:49', 'LvM6DBqOfXdA4GOyVTsChkeednURqD658cwnneCYoBnEA8K7FOEea5ltiBxp', NULL, NULL, '2026-10-13 10:34:49', '2026-10-13 10:34:49', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, 'Mrs. Rebeka Langosh', NULL, '(470) 871-4099', 'chaya99@example.net', 20, '$2y$12$gAcdN44LD/R7p8wx4vvydubxuXuOtKfWZA1ZEcxOmsrs0Ex/9Tx6y', 'male', '2017-07-18', 0, '2026-10-13 10:34:49', '2026-10-13 10:34:49', 'Fjo7020eSw', NULL, NULL, '2026-10-13 10:34:49', '2026-10-13 10:34:49', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, 'Ms. Delpha Cruickshank I', NULL, '1-838-240-9619', 'emmie56@example.com', 23, '$2y$12$BQ4/rV8QCaCizkj9EfRL7.EyZxSVyj7D1IE8SRM1uoRamHInlA1im', 'female', '2005-01-02', 0, '2026-10-13 10:34:49', '2026-10-13 10:34:49', 'UCbPJXWag0', NULL, NULL, '2026-10-13 10:34:49', '2026-10-13 10:34:49', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, 'Emie Ratke II', NULL, '615-489-0472', 'bquigley@example.com', 26, '$2y$12$c15O6NVHSzwXs29LaEZ20.lSP9yvATr83v32KY78tGByO3HKEVwtq', 'male', '2013-11-24', 1, '2026-10-13 10:34:49', '2026-10-13 10:34:49', '28MGTPB9tQ', NULL, NULL, '2026-10-13 10:34:49', '2026-10-13 10:34:49', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, 'Roslyn Kuvalis', NULL, '+19198060174', 'ckilback@example.net', 29, '$2y$12$2TNwrDWfrZbEzBxmrhaE.O7XGmnYKP.umlgeYpjJQH2ARhJMnAncS', 'male', '1977-07-01', 1, '2026-10-13 10:34:50', '2026-10-13 10:34:50', 'Uyou4ZuvqL', NULL, NULL, '2026-10-13 10:34:50', '2026-10-13 10:34:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, 'Prof. Ezequiel Stiedemann', NULL, '586.498.0278', 'fjerde@example.com', 32, '$2y$12$JittWr4CcqbvLn2I3M4oA.aZLGHS9MULPDq0baK9q7nnjecc0RteG', 'male', '2020-09-14', 1, '2026-10-13 10:34:50', '2026-10-13 10:34:50', 'my1Hb9H0eH', NULL, NULL, '2026-10-13 10:34:50', '2026-10-13 10:34:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, 'Dawn Kirlin', NULL, '(530) 545-9756', 'wilfred.collins@example.com', 35, '$2y$12$zalIvF30maqJGpVRHI3dwO5eVCAb8DqwDCUW2T9.vtB6HG1SM/mdu', 'female', '1972-09-16', 1, '2026-10-13 10:34:50', '2026-10-13 10:34:50', 'wBJWEzRN98', NULL, NULL, '2026-10-13 10:34:50', '2026-10-13 10:34:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, 'Melody Predovic V', NULL, '380.908.3394', 'jaquelin.champlin@example.net', 38, '$2y$12$uz3veiPu3MSHinZyWwD2euN.YXtx3FH41p8P3ZGk83Pt.yxa7lSFm', 'female', '1977-06-13', 0, '2026-10-13 10:34:50', '2026-10-13 10:34:50', 'xVJDhCqV7h', NULL, NULL, '2026-10-13 10:34:50', '2026-10-13 10:34:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, 'Maverick Hahn PhD', NULL, '+17208923803', 'schinner.joshuah@example.com', 41, '$2y$12$E33ASURrozdnhSfiQbuA2./GYKGtdmbBdpU9cCBo9bz/lmLpFvQge', 'male', '1985-12-13', 0, '2026-10-13 10:34:50', '2026-10-13 10:34:50', 'xuOZzn0zpb', NULL, NULL, '2026-10-13 10:34:50', '2026-10-13 10:34:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(26, 'Mrs. Hannah Ryan', NULL, '520.526.4683', 'mason.bauch@example.org', 44, '$2y$12$etMozaIUx92htMBkfK3SZOe57ZQOVVpNQbBV0Xexod8pRMrvahYYi', 'female', '1991-01-02', 0, '2026-10-13 10:34:51', '2026-10-13 10:34:51', '2xyozgfZnC', NULL, NULL, '2026-10-13 10:34:51', '2026-10-13 10:34:51', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(27, 'Mr. Warren Hudson MD', NULL, '+1.716.417.9667', 'blair06@example.net', 47, '$2y$12$V0iKYf7bNRuPVWtg.46RMeJeAWKThVdIwaQGtpc/tGeqSedHmVGKS', 'female', '1985-12-11', 0, '2026-10-13 10:34:51', '2026-10-13 10:34:51', 'Mnxd3e7rLV', NULL, NULL, '2026-10-13 10:34:51', '2026-10-13 10:34:51', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(28, 'Kirsten Marvin', NULL, '713.256.7712', 'vandervort.monty@example.org', 50, '$2y$12$9B.ajHpy1/7oRDCj/Nw87utFDUZqeO1gQV0PfwkhMMSUNWnthb02i', 'female', '2002-01-26', 1, '2026-10-13 10:34:51', '2026-10-13 10:34:51', 'SHbIXdoaYZ', NULL, NULL, '2026-10-13 10:34:51', '2026-10-13 10:34:51', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, 'Cecile Gerlach', NULL, '(551) 602-2098', 'bernhard.eve@example.com', 260, '$2y$12$mDqZKPo.qZYH6R5S1jW1YuuhB7lCT5mt0Um83o/ug0T3aViA1Bszm', 'female', '1998-02-18', 1, '2026-10-13 10:34:59', '2026-10-13 10:34:59', 'bqwVM9R4ei', NULL, NULL, '2026-10-13 10:34:59', '2026-10-13 10:34:59', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(30, 'Sheikh', 'Nehal', '01750627421', 'sheikhshariarnehal@gmail.com', 276, '$2y$12$G2wGXSHhC5OkriH.rizM0.v0q.dzNQaE4sk3N0ii8zXQjvGX.yS7u', 'male', NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-10-13 16:53:55', '2026-10-13 16:53:56', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_non_permissions`
--

CREATE TABLE `user_non_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vat_taxes`
--

CREATE TABLE `vat_taxes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) DEFAULT 'order_base',
  `name` varchar(255) DEFAULT NULL,
  `percentage` double NOT NULL DEFAULT 0,
  `deduction` varchar(255) DEFAULT 'exclusive',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `verify_manages`
--

CREATE TABLE `verify_manages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `register_otp` tinyint(1) NOT NULL DEFAULT 0,
  `register_otp_type` varchar(255) DEFAULT NULL,
  `forgot_otp` tinyint(1) NOT NULL DEFAULT 1,
  `forgot_otp_type` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone_required` tinyint(1) NOT NULL DEFAULT 1,
  `email_required` tinyint(1) NOT NULL DEFAULT 0,
  `phone_min_length` varchar(255) DEFAULT NULL,
  `phone_max_length` varchar(255) DEFAULT NULL,
  `order_place_account_verify` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `verify_manages`
--

INSERT INTO `verify_manages` (`id`, `register_otp`, `register_otp_type`, `forgot_otp`, `forgot_otp_type`, `created_at`, `updated_at`, `phone_required`, `email_required`, `phone_min_length`, `phone_max_length`, `order_place_account_verify`) VALUES
(1, 0, 'email', 1, 'email', NULL, NULL, 0, 1, '9', '16', 0);

-- --------------------------------------------------------

--
-- Table structure for table `verify_otps`
--

CREATE TABLE `verify_otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(255) NOT NULL,
  `otp` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `balance` double NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `wallets`
--

INSERT INTO `wallets` (`id`, `user_id`, `balance`, `created_at`, `updated_at`) VALUES
(1, 15, 0, '2026-10-13 10:34:48', '2026-10-13 10:34:48'),
(2, 1, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(3, 2, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(4, 3, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(5, 4, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(6, 5, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(7, 6, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(8, 7, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(9, 8, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(10, 9, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(11, 10, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(12, 11, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(13, 12, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(14, 13, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(15, 14, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(16, 15, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(17, 16, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(18, 17, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(19, 18, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(20, 19, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(21, 20, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(22, 21, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(23, 22, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(24, 23, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(25, 24, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(26, 25, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(27, 26, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(28, 27, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(29, 28, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(30, 29, 0, '2026-10-13 10:34:59', '2026-10-13 10:34:59'),
(31, 30, 0, '2026-10-13 16:53:56', '2026-10-13 16:53:56');

-- --------------------------------------------------------

--
-- Table structure for table `weight_delivery_charges`
--

CREATE TABLE `weight_delivery_charges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `min_weight` decimal(8,2) DEFAULT 0.00,
  `max_weight` decimal(8,2) DEFAULT 0.00,
  `delivery_charge` double NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdraws`
--

CREATE TABLE `withdraws` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `contact_number` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `withdraw_method` varchar(255) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_customer_id_foreign` (`customer_id`),
  ADD KEY `addresses_area_id_foreign` (`area_id`);

--
-- Indexes for table `admin_coupons`
--
ALTER TABLE `admin_coupons`
  ADD KEY `admin_coupons_coupon_id_foreign` (`coupon_id`),
  ADD KEY `admin_coupons_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `ads`
--
ALTER TABLE `ads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ads_media_id_foreign` (`media_id`);

--
-- Indexes for table `areas`
--
ALTER TABLE `areas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `banners_media_id_foreign` (`media_id`),
  ADD KEY `banners_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blogs_user_id_foreign` (`user_id`),
  ADD KEY `blogs_media_id_foreign` (`media_id`),
  ADD KEY `blogs_category_id_foreign` (`category_id`);

--
-- Indexes for table `blog_tags`
--
ALTER TABLE `blog_tags`
  ADD KEY `blog_tags_blog_id_foreign` (`blog_id`),
  ADD KEY `blog_tags_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `blog_views`
--
ALTER TABLE `blog_views`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blog_views_blog_id_foreign` (`blog_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`),
  ADD KEY `brands_media_id_foreign` (`media_id`),
  ADD KEY `brands_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_customer_id_foreign` (`customer_id`),
  ADD KEY `carts_product_id_foreign` (`product_id`),
  ADD KEY `carts_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `cart_access_tokens`
--
ALTER TABLE `cart_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_access_tokens_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_media_id_foreign` (`media_id`);

--
-- Indexes for table `category_subcategories`
--
ALTER TABLE `category_subcategories`
  ADD KEY `category_subcategories_category_id_foreign` (`category_id`),
  ADD KEY `category_subcategories_sub_category_id_foreign` (`sub_category_id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `colors_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `contact_us`
--
ALTER TABLE `contact_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coupons_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `coupon_collects`
--
ALTER TABLE `coupon_collects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coupon_collects_coupon_id_foreign` (`coupon_id`),
  ADD KEY `coupon_collects_user_id_foreign` (`user_id`);

--
-- Indexes for table `courier_trackings`
--
ALTER TABLE `courier_trackings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `courier_trackings_pre_order_id_foreign` (`pre_order_id`),
  ADD KEY `courier_trackings_order_id_tracking_code_index` (`order_id`,`tracking_code`),
  ADD KEY `courier_trackings_consignment_id_index` (`consignment_id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customers_user_id_foreign` (`user_id`);

--
-- Indexes for table `delivery_charges`
--
ALTER TABLE `delivery_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `device_keys`
--
ALTER TABLE `device_keys`
  ADD PRIMARY KEY (`id`),
  ADD KEY `device_keys_user_id_foreign` (`user_id`);

--
-- Indexes for table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `drivers_user_id_foreign` (`user_id`);

--
-- Indexes for table `driver_locations`
--
ALTER TABLE `driver_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_locations_driver_id_foreign` (`driver_id`);

--
-- Indexes for table `driver_orders`
--
ALTER TABLE `driver_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_orders_driver_id_foreign` (`driver_id`),
  ADD KEY `driver_orders_order_id_foreign` (`order_id`);

--
-- Indexes for table `driver_pre_orders`
--
ALTER TABLE `driver_pre_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_pre_orders_driver_id_foreign` (`driver_id`),
  ADD KEY `driver_pre_orders_pre_order_id_foreign` (`pre_order_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `favorites_customer_id_foreign` (`customer_id`),
  ADD KEY `favorites_product_id_foreign` (`product_id`);

--
-- Indexes for table `flash_sales`
--
ALTER TABLE `flash_sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `flash_sales_media_id_foreign` (`media_id`);

--
-- Indexes for table `flash_sale_products`
--
ALTER TABLE `flash_sale_products`
  ADD KEY `flash_sale_products_flash_sale_id_foreign` (`flash_sale_id`),
  ADD KEY `flash_sale_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `footers`
--
ALTER TABLE `footers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `footer_items`
--
ALTER TABLE `footer_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `footer_items_footer_id_foreign` (`footer_id`);

--
-- Indexes for table `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `galleries_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `generate_settings`
--
ALTER TABLE `generate_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `generate_settings_logo_id_foreign` (`logo_id`),
  ADD KEY `generate_settings_favicon_id_foreign` (`favicon_id`),
  ADD KEY `generate_settings_footer_logo_id_foreign` (`footer_logo_id`),
  ADD KEY `generate_settings_footer_qrcode_id_foreign` (`footer_qrcode_id`),
  ADD KEY `generate_settings_app_logo_id_foreign` (`app_logo_id`),
  ADD KEY `generate_settings_currency_id_foreign` (`currency_id`),
  ADD KEY `generate_settings_dark_logo_id_foreign` (`dark_logo_id`);

--
-- Indexes for table `google_re_captchas`
--
ALTER TABLE `google_re_captchas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `legal_pages`
--
ALTER TABLE `legal_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meta_pixel_events`
--
ALTER TABLE `meta_pixel_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meta_pixel_events_user_id_foreign` (`user_id`),
  ADD KEY `meta_pixel_events_shop_id_foreign` (`shop_id`),
  ADD KEY `meta_pixel_events_event_name_created_at_index` (`event_name`,`created_at`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `module_settings`
--
ALTER TABLE `module_settings`
  ADD PRIMARY KEY (`name`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_shop_id_foreign` (`shop_id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`),
  ADD KEY `notifications_withdraw_id_foreign` (`withdraw_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_shop_id_foreign` (`shop_id`),
  ADD KEY `orders_customer_id_foreign` (`customer_id`),
  ADD KEY `orders_coupon_id_foreign` (`coupon_id`),
  ADD KEY `orders_address_id_foreign` (`address_id`);

--
-- Indexes for table `order_payments`
--
ALTER TABLE `order_payments`
  ADD KEY `order_payments_order_id_foreign` (`order_id`),
  ADD KEY `order_payments_payment_id_foreign` (`payment_id`);

--
-- Indexes for table `order_products`
--
ALTER TABLE `order_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_products_product_id_foreign` (`product_id`),
  ADD KEY `order_products_order_id_product_id_index` (`order_id`,`product_id`),
  ADD KEY `order_products_created_at_index` (`created_at`);

--
-- Indexes for table `order_vat_taxes`
--
ALTER TABLE `order_vat_taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_vat_taxes_order_id_foreign` (`order_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_gateways`
--
ALTER TABLE `payment_gateways`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_gateways_media_id_foreign` (`media_id`);

--
-- Indexes for table `paypal_payments`
--
ALTER TABLE `paypal_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `paypal_payments_payment_id_foreign` (`payment_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `pos_carts`
--
ALTER TABLE `pos_carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pos_carts_shop_id_foreign` (`shop_id`),
  ADD KEY `pos_carts_user_id_foreign` (`user_id`),
  ADD KEY `pos_carts_coupon_id_foreign` (`coupon_id`),
  ADD KEY `pos_carts_created_by_foreign` (`created_by`);

--
-- Indexes for table `pos_cart_products`
--
ALTER TABLE `pos_cart_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pos_cart_products_pos_cart_id_foreign` (`pos_cart_id`),
  ADD KEY `pos_cart_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `pre_orders`
--
ALTER TABLE `pre_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pre_orders_shop_id_foreign` (`shop_id`),
  ADD KEY `pre_orders_customer_id_foreign` (`customer_id`),
  ADD KEY `pre_orders_address_id_foreign` (`address_id`),
  ADD KEY `pre_orders_order_code_index` (`order_code`);

--
-- Indexes for table `pre_order_items`
--
ALTER TABLE `pre_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pre_order_items_pre_order_id_foreign` (`pre_order_id`),
  ADD KEY `pre_order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `pre_order_payments`
--
ALTER TABLE `pre_order_payments`
  ADD KEY `pre_order_payments_order_id_foreign` (`order_id`),
  ADD KEY `pre_order_payments_payment_id_foreign` (`payment_id`);

--
-- Indexes for table `pre_order_settings`
--
ALTER TABLE `pre_order_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_shop_id_foreign` (`shop_id`),
  ADD KEY `products_media_id_foreign` (`media_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_unit_id_foreign` (`unit_id`),
  ADD KEY `products_video_id_foreign` (`video_id`),
  ADD KEY `products_name_index` (`name`),
  ADD KEY `products_is_preorder_index` (`is_preorder`);

--
-- Indexes for table `product_attachments`
--
ALTER TABLE `product_attachments`
  ADD KEY `product_attachments_product_id_foreign` (`product_id`),
  ADD KEY `product_attachments_media_id_foreign` (`media_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD KEY `product_categories_product_id_foreign` (`product_id`),
  ADD KEY `product_categories_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_colors`
--
ALTER TABLE `product_colors`
  ADD KEY `product_colors_product_id_foreign` (`product_id`),
  ADD KEY `product_colors_color_id_foreign` (`color_id`);

--
-- Indexes for table `product_licenses`
--
ALTER TABLE `product_licenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_licenses_product_id_foreign` (`product_id`),
  ADD KEY `product_licenses_user_id_foreign` (`user_id`),
  ADD KEY `product_licenses_order_id_foreign` (`order_id`);

--
-- Indexes for table `product_search_logs`
--
ALTER TABLE `product_search_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_search_logs_keyword_index` (`keyword`);

--
-- Indexes for table `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD KEY `product_sizes_product_id_foreign` (`product_id`),
  ADD KEY `product_sizes_size_id_foreign` (`size_id`);

--
-- Indexes for table `product_skus`
--
ALTER TABLE `product_skus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_skus_product_id_foreign` (`product_id`),
  ADD KEY `product_skus_purchase_product_id_foreign` (`purchase_product_id`);

--
-- Indexes for table `product_stock_outs`
--
ALTER TABLE `product_stock_outs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_stock_outs_order_id_foreign` (`order_id`),
  ADD KEY `product_stock_outs_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_subcategories`
--
ALTER TABLE `product_subcategories`
  ADD KEY `product_subcategories_sub_category_id_foreign` (`sub_category_id`),
  ADD KEY `product_subcategories_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_thumbnails`
--
ALTER TABLE `product_thumbnails`
  ADD KEY `product_thumbnails_product_id_foreign` (`product_id`),
  ADD KEY `product_thumbnails_media_id_foreign` (`media_id`);

--
-- Indexes for table `product_translations`
--
ALTER TABLE `product_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_translations_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_units`
--
ALTER TABLE `product_units`
  ADD KEY `product_units_product_id_foreign` (`product_id`),
  ADD KEY `product_units_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `product_vat_taxes`
--
ALTER TABLE `product_vat_taxes`
  ADD KEY `product_vat_taxes_product_id_foreign` (`product_id`),
  ADD KEY `product_vat_taxes_vat_tax_id_foreign` (`vat_tax_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchases_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchases_media_id_foreign` (`media_id`),
  ADD KEY `purchases_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `purchase_products`
--
ALTER TABLE `purchase_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_products_purchase_id_foreign` (`purchase_id`),
  ADD KEY `purchase_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_returns_purchase_id_foreign` (`purchase_id`),
  ADD KEY `purchase_returns_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `purchase_return_products`
--
ALTER TABLE `purchase_return_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_return_products_purchase_return_id_foreign` (`purchase_return_id`),
  ADD KEY `purchase_return_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `recent_views`
--
ALTER TABLE `recent_views`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recent_views_product_id_foreign` (`product_id`),
  ADD KEY `recent_views_user_id_foreign` (`user_id`);

--
-- Indexes for table `return_orders`
--
ALTER TABLE `return_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `return_orders_order_id_foreign` (`order_id`),
  ADD KEY `return_orders_shop_id_foreign` (`shop_id`),
  ADD KEY `return_orders_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `return_order_details`
--
ALTER TABLE `return_order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `return_order_details_return_order_id_foreign` (`return_order_id`),
  ADD KEY `return_order_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `return_product_skus`
--
ALTER TABLE `return_product_skus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `return_product_skus_purchase_return_product_id_foreign` (`purchase_return_product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_customer_id_foreign` (`customer_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`),
  ADD KEY `reviews_shop_id_foreign` (`shop_id`),
  ADD KEY `reviews_order_id_foreign` (`order_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `shops`
--
ALTER TABLE `shops`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shops_user_id_foreign` (`user_id`),
  ADD KEY `shops_logo_id_foreign` (`logo_id`),
  ADD KEY `shops_banner_id_foreign` (`banner_id`);

--
-- Indexes for table `shop_categories`
--
ALTER TABLE `shop_categories`
  ADD KEY `shop_categories_shop_id_foreign` (`shop_id`),
  ADD KEY `shop_categories_category_id_foreign` (`category_id`);

--
-- Indexes for table `shop_subscriptions`
--
ALTER TABLE `shop_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shop_subscriptions_shop_id_foreign` (`shop_id`),
  ADD KEY `shop_subscriptions_plan_id_foreign` (`plan_id`),
  ADD KEY `shop_subscriptions_payment_id_foreign` (`payment_id`);

--
-- Indexes for table `shop_user`
--
ALTER TABLE `shop_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shop_user_shop_id_foreign` (`shop_id`),
  ADD KEY `shop_user_user_id_foreign` (`user_id`),
  ADD KEY `shop_user_product_id_foreign` (`product_id`);

--
-- Indexes for table `shop_user_chats`
--
ALTER TABLE `shop_user_chats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shop_user_chats_shop_user_id_foreign` (`shop_user_id`),
  ADD KEY `shop_user_chats_product_id_foreign` (`product_id`),
  ADD KEY `shop_user_chats_shop_id_foreign` (`shop_id`),
  ADD KEY `shop_user_chats_user_id_foreign` (`user_id`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sizes_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `social_auths`
--
ALTER TABLE `social_auths`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sub_categories_slug_unique` (`slug`),
  ADD KEY `sub_categories_media_id_foreign` (`media_id`),
  ADD KEY `sub_categories_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `suppliers_media_id_foreign` (`media_id`),
  ADD KEY `suppliers_user_id_foreign` (`user_id`),
  ADD KEY `suppliers_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `supplier_transactions`
--
ALTER TABLE `supplier_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_transactions_supplier_id_foreign` (`supplier_id`),
  ADD KEY `supplier_transactions_media_id_foreign` (`media_id`);

--
-- Indexes for table `supports`
--
ALTER TABLE `supports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supports_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `support_items`
--
ALTER TABLE `support_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_tickets_user_id_foreign` (`user_id`);

--
-- Indexes for table `support_ticket_attachments`
--
ALTER TABLE `support_ticket_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_ticket_attachments_support_ticket_id_foreign` (`support_ticket_id`),
  ADD KEY `support_ticket_attachments_media_id_foreign` (`media_id`);

--
-- Indexes for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_ticket_messages_support_ticket_id_foreign` (`support_ticket_id`),
  ADD KEY `support_ticket_messages_sender_id_foreign` (`sender_id`);

--
-- Indexes for table `s_m_s_configs`
--
ALTER TABLE `s_m_s_configs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `theme_colors`
--
ALTER TABLE `theme_colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ticket_issue_types`
--
ALTER TABLE `ticket_issue_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_wallet_id_foreign` (`wallet_id`);

--
-- Indexes for table `translate_utilities`
--
ALTER TABLE `translate_utilities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translate_utilities_category_id_foreign` (`category_id`),
  ADD KEY `translate_utilities_sub_category_id_foreign` (`sub_category_id`),
  ADD KEY `translate_utilities_brand_id_foreign` (`brand_id`),
  ADD KEY `translate_utilities_color_id_foreign` (`color_id`),
  ADD KEY `translate_utilities_size_id_foreign` (`size_id`),
  ADD KEY `translate_utilities_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `units_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `users_media_id_foreign` (`media_id`),
  ADD KEY `users_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `user_non_permissions`
--
ALTER TABLE `user_non_permissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_non_permissions_user_id_foreign` (`user_id`);

--
-- Indexes for table `vat_taxes`
--
ALTER TABLE `vat_taxes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `verify_manages`
--
ALTER TABLE `verify_manages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `verify_otps`
--
ALTER TABLE `verify_otps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallets_user_id_foreign` (`user_id`);

--
-- Indexes for table `weight_delivery_charges`
--
ALTER TABLE `weight_delivery_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdraws`
--
ALTER TABLE `withdraws`
  ADD PRIMARY KEY (`id`),
  ADD KEY `withdraws_user_id_foreign` (`user_id`),
  ADD KEY `withdraws_shop_id_foreign` (`shop_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `ads`
--
ALTER TABLE `ads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `areas`
--
ALTER TABLE `areas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `blog_views`
--
ALTER TABLE `blog_views`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `cart_access_tokens`
--
ALTER TABLE `cart_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `contact_us`
--
ALTER TABLE `contact_us`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=226;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `coupon_collects`
--
ALTER TABLE `coupon_collects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `courier_trackings`
--
ALTER TABLE `courier_trackings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `delivery_charges`
--
ALTER TABLE `delivery_charges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `device_keys`
--
ALTER TABLE `device_keys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `drivers`
--
ALTER TABLE `drivers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `driver_locations`
--
ALTER TABLE `driver_locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `driver_orders`
--
ALTER TABLE `driver_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `driver_pre_orders`
--
ALTER TABLE `driver_pre_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `flash_sales`
--
ALTER TABLE `flash_sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `footers`
--
ALTER TABLE `footers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `footer_items`
--
ALTER TABLE `footer_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `generate_settings`
--
ALTER TABLE `generate_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `google_re_captchas`
--
ALTER TABLE `google_re_captchas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `legal_pages`
--
ALTER TABLE `legal_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=279;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `meta_pixel_events`
--
ALTER TABLE `meta_pixel_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=237;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `order_products`
--
ALTER TABLE `order_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=369;

--
-- AUTO_INCREMENT for table `order_vat_taxes`
--
ALTER TABLE `order_vat_taxes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payment_gateways`
--
ALTER TABLE `payment_gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `paypal_payments`
--
ALTER TABLE `paypal_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=340;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pos_carts`
--
ALTER TABLE `pos_carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pos_cart_products`
--
ALTER TABLE `pos_cart_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pre_orders`
--
ALTER TABLE `pre_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pre_order_items`
--
ALTER TABLE `pre_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pre_order_settings`
--
ALTER TABLE `pre_order_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `product_licenses`
--
ALTER TABLE `product_licenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_search_logs`
--
ALTER TABLE `product_search_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `product_skus`
--
ALTER TABLE `product_skus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_stock_outs`
--
ALTER TABLE `product_stock_outs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `product_translations`
--
ALTER TABLE `product_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_products`
--
ALTER TABLE `purchase_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_return_products`
--
ALTER TABLE `purchase_return_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `recent_views`
--
ALTER TABLE `recent_views`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `return_orders`
--
ALTER TABLE `return_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `return_order_details`
--
ALTER TABLE `return_order_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `return_product_skus`
--
ALTER TABLE `return_product_skus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `shops`
--
ALTER TABLE `shops`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `shop_subscriptions`
--
ALTER TABLE `shop_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shop_user`
--
ALTER TABLE `shop_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shop_user_chats`
--
ALTER TABLE `shop_user_chats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `social_auths`
--
ALTER TABLE `social_auths`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sub_categories`
--
ALTER TABLE `sub_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=165;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplier_transactions`
--
ALTER TABLE `supplier_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supports`
--
ALTER TABLE `supports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_items`
--
ALTER TABLE `support_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_ticket_attachments`
--
ALTER TABLE `support_ticket_attachments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `s_m_s_configs`
--
ALTER TABLE `s_m_s_configs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `theme_colors`
--
ALTER TABLE `theme_colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `ticket_issue_types`
--
ALTER TABLE `ticket_issue_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `translate_utilities`
--
ALTER TABLE `translate_utilities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `user_non_permissions`
--
ALTER TABLE `user_non_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vat_taxes`
--
ALTER TABLE `vat_taxes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `verify_manages`
--
ALTER TABLE `verify_manages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `verify_otps`
--
ALTER TABLE `verify_otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `weight_delivery_charges`
--
ALTER TABLE `weight_delivery_charges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdraws`
--
ALTER TABLE `withdraws`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `addresses_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `admin_coupons`
--
ALTER TABLE `admin_coupons`
  ADD CONSTRAINT `admin_coupons_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `admin_coupons_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ads`
--
ALTER TABLE `ads`
  ADD CONSTRAINT `ads_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `banners`
--
ALTER TABLE `banners`
  ADD CONSTRAINT `banners_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `banners_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `blogs_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `blogs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_tags`
--
ALTER TABLE `blog_tags`
  ADD CONSTRAINT `blog_tags_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_tags_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_views`
--
ALTER TABLE `blog_views`
  ADD CONSTRAINT `blog_views_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `brands`
--
ALTER TABLE `brands`
  ADD CONSTRAINT `brands_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `brands_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_access_tokens`
--
ALTER TABLE `cart_access_tokens`
  ADD CONSTRAINT `cart_access_tokens_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `category_subcategories`
--
ALTER TABLE `category_subcategories`
  ADD CONSTRAINT `category_subcategories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_subcategories_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `sub_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `colors`
--
ALTER TABLE `colors`
  ADD CONSTRAINT `colors_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupons`
--
ALTER TABLE `coupons`
  ADD CONSTRAINT `coupons_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupon_collects`
--
ALTER TABLE `coupon_collects`
  ADD CONSTRAINT `coupon_collects_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `coupon_collects_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `courier_trackings`
--
ALTER TABLE `courier_trackings`
  ADD CONSTRAINT `courier_trackings_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `courier_trackings_pre_order_id_foreign` FOREIGN KEY (`pre_order_id`) REFERENCES `pre_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `device_keys`
--
ALTER TABLE `device_keys`
  ADD CONSTRAINT `device_keys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `drivers`
--
ALTER TABLE `drivers`
  ADD CONSTRAINT `drivers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `driver_locations`
--
ALTER TABLE `driver_locations`
  ADD CONSTRAINT `driver_locations_driver_id_foreign` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `driver_orders`
--
ALTER TABLE `driver_orders`
  ADD CONSTRAINT `driver_orders_driver_id_foreign` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `driver_orders_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `driver_pre_orders`
--
ALTER TABLE `driver_pre_orders`
  ADD CONSTRAINT `driver_pre_orders_driver_id_foreign` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `driver_pre_orders_pre_order_id_foreign` FOREIGN KEY (`pre_order_id`) REFERENCES `pre_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `flash_sales`
--
ALTER TABLE `flash_sales`
  ADD CONSTRAINT `flash_sales_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `flash_sale_products`
--
ALTER TABLE `flash_sale_products`
  ADD CONSTRAINT `flash_sale_products_flash_sale_id_foreign` FOREIGN KEY (`flash_sale_id`) REFERENCES `flash_sales` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `flash_sale_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `footer_items`
--
ALTER TABLE `footer_items`
  ADD CONSTRAINT `footer_items_footer_id_foreign` FOREIGN KEY (`footer_id`) REFERENCES `footers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `galleries`
--
ALTER TABLE `galleries`
  ADD CONSTRAINT `galleries_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `generate_settings`
--
ALTER TABLE `generate_settings`
  ADD CONSTRAINT `generate_settings_app_logo_id_foreign` FOREIGN KEY (`app_logo_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `generate_settings_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `generate_settings_dark_logo_id_foreign` FOREIGN KEY (`dark_logo_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `generate_settings_favicon_id_foreign` FOREIGN KEY (`favicon_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `generate_settings_footer_logo_id_foreign` FOREIGN KEY (`footer_logo_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `generate_settings_footer_qrcode_id_foreign` FOREIGN KEY (`footer_qrcode_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `generate_settings_logo_id_foreign` FOREIGN KEY (`logo_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `meta_pixel_events`
--
ALTER TABLE `meta_pixel_events`
  ADD CONSTRAINT `meta_pixel_events_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `meta_pixel_events_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_withdraw_id_foreign` FOREIGN KEY (`withdraw_id`) REFERENCES `withdraws` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_address_id_foreign` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_payments`
--
ALTER TABLE `order_payments`
  ADD CONSTRAINT `order_payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_payments_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_products`
--
ALTER TABLE `order_products`
  ADD CONSTRAINT `order_products_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_vat_taxes`
--
ALTER TABLE `order_vat_taxes`
  ADD CONSTRAINT `order_vat_taxes_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_gateways`
--
ALTER TABLE `payment_gateways`
  ADD CONSTRAINT `payment_gateways_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `paypal_payments`
--
ALTER TABLE `paypal_payments`
  ADD CONSTRAINT `paypal_payments_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pos_carts`
--
ALTER TABLE `pos_carts`
  ADD CONSTRAINT `pos_carts_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pos_carts_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pos_carts_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pos_carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pos_cart_products`
--
ALTER TABLE `pos_cart_products`
  ADD CONSTRAINT `pos_cart_products_pos_cart_id_foreign` FOREIGN KEY (`pos_cart_id`) REFERENCES `pos_carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pos_cart_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pre_orders`
--
ALTER TABLE `pre_orders`
  ADD CONSTRAINT `pre_orders_address_id_foreign` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pre_orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pre_orders_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pre_order_items`
--
ALTER TABLE `pre_order_items`
  ADD CONSTRAINT `pre_order_items_pre_order_id_foreign` FOREIGN KEY (`pre_order_id`) REFERENCES `pre_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pre_order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pre_order_payments`
--
ALTER TABLE `pre_order_payments`
  ADD CONSTRAINT `pre_order_payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `pre_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pre_order_payments_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_video_id_foreign` FOREIGN KEY (`video_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_attachments`
--
ALTER TABLE `product_attachments`
  ADD CONSTRAINT `product_attachments_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_attachments_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `product_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_categories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_colors`
--
ALTER TABLE `product_colors`
  ADD CONSTRAINT `product_colors_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_colors_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_licenses`
--
ALTER TABLE `product_licenses`
  ADD CONSTRAINT `product_licenses_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_licenses_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_licenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD CONSTRAINT `product_sizes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_sizes_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_skus`
--
ALTER TABLE `product_skus`
  ADD CONSTRAINT `product_skus_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_skus_purchase_product_id_foreign` FOREIGN KEY (`purchase_product_id`) REFERENCES `purchase_products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_stock_outs`
--
ALTER TABLE `product_stock_outs`
  ADD CONSTRAINT `product_stock_outs_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_stock_outs_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_subcategories`
--
ALTER TABLE `product_subcategories`
  ADD CONSTRAINT `product_subcategories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_subcategories_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `sub_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_thumbnails`
--
ALTER TABLE `product_thumbnails`
  ADD CONSTRAINT `product_thumbnails_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_thumbnails_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_translations`
--
ALTER TABLE `product_translations`
  ADD CONSTRAINT `product_translations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_units`
--
ALTER TABLE `product_units`
  ADD CONSTRAINT `product_units_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_units_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_vat_taxes`
--
ALTER TABLE `product_vat_taxes`
  ADD CONSTRAINT `product_vat_taxes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_vat_taxes_vat_tax_id_foreign` FOREIGN KEY (`vat_tax_id`) REFERENCES `vat_taxes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_products`
--
ALTER TABLE `purchase_products`
  ADD CONSTRAINT `purchase_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_products_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD CONSTRAINT `purchase_returns_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_return_products`
--
ALTER TABLE `purchase_return_products`
  ADD CONSTRAINT `purchase_return_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_return_products_purchase_return_id_foreign` FOREIGN KEY (`purchase_return_id`) REFERENCES `purchase_returns` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `recent_views`
--
ALTER TABLE `recent_views`
  ADD CONSTRAINT `recent_views_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recent_views_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `return_orders`
--
ALTER TABLE `return_orders`
  ADD CONSTRAINT `return_orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `return_orders_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `return_orders_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `return_order_details`
--
ALTER TABLE `return_order_details`
  ADD CONSTRAINT `return_order_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `return_order_details_return_order_id_foreign` FOREIGN KEY (`return_order_id`) REFERENCES `return_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `return_product_skus`
--
ALTER TABLE `return_product_skus`
  ADD CONSTRAINT `return_product_skus_purchase_return_product_id_foreign` FOREIGN KEY (`purchase_return_product_id`) REFERENCES `purchase_return_products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shops`
--
ALTER TABLE `shops`
  ADD CONSTRAINT `shops_banner_id_foreign` FOREIGN KEY (`banner_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shops_logo_id_foreign` FOREIGN KEY (`logo_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shops_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shop_categories`
--
ALTER TABLE `shop_categories`
  ADD CONSTRAINT `shop_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shop_categories_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shop_subscriptions`
--
ALTER TABLE `shop_subscriptions`
  ADD CONSTRAINT `shop_subscriptions_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`),
  ADD CONSTRAINT `shop_subscriptions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shop_subscriptions_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shop_user`
--
ALTER TABLE `shop_user`
  ADD CONSTRAINT `shop_user_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shop_user_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shop_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shop_user_chats`
--
ALTER TABLE `shop_user_chats`
  ADD CONSTRAINT `shop_user_chats_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shop_user_chats_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shop_user_chats_shop_user_id_foreign` FOREIGN KEY (`shop_user_id`) REFERENCES `shop_user` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shop_user_chats_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sizes`
--
ALTER TABLE `sizes`
  ADD CONSTRAINT `sizes_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD CONSTRAINT `sub_categories_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sub_categories_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD CONSTRAINT `suppliers_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `suppliers_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `suppliers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `supplier_transactions`
--
ALTER TABLE `supplier_transactions`
  ADD CONSTRAINT `supplier_transactions_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `supplier_transactions_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `supports`
--
ALTER TABLE `supports`
  ADD CONSTRAINT `supports_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_ticket_attachments`
--
ALTER TABLE `support_ticket_attachments`
  ADD CONSTRAINT `support_ticket_attachments_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_ticket_attachments_support_ticket_id_foreign` FOREIGN KEY (`support_ticket_id`) REFERENCES `support_tickets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  ADD CONSTRAINT `support_ticket_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_ticket_messages_support_ticket_id_foreign` FOREIGN KEY (`support_ticket_id`) REFERENCES `support_tickets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_wallet_id_foreign` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `translate_utilities`
--
ALTER TABLE `translate_utilities`
  ADD CONSTRAINT `translate_utilities_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `translate_utilities_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `translate_utilities_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `translate_utilities_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `translate_utilities_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `sub_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `translate_utilities_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `units`
--
ALTER TABLE `units`
  ADD CONSTRAINT `units_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_non_permissions`
--
ALTER TABLE `user_non_permissions`
  ADD CONSTRAINT `user_non_permissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wallets`
--
ALTER TABLE `wallets`
  ADD CONSTRAINT `wallets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `withdraws`
--
ALTER TABLE `withdraws`
  ADD CONSTRAINT `withdraws_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `withdraws_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
