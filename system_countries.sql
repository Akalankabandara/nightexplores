-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 15, 2026 at 06:46 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecoairseacargo_com`
--

-- --------------------------------------------------------

--
-- Table structure for table `system_countries`
--

CREATE TABLE `system_countries` (
  `id` int(11) NOT NULL,
  `code` char(2) NOT NULL,
  `name` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_countries`
--

INSERT INTO `system_countries` (`id`, `code`, `name`, `is_active`, `sort_order`) VALUES
(1, 'NZ', 'New Zealand', 1, 0),
(2, 'AU', 'Australia', 1, 0),
(3, 'LK', 'Sri Lanka', 1, 0),
(4, 'PH', 'Philippines', 1, 0),
(5, 'AF', 'Afghanistan', 1, 0),
(6, 'AX', 'Åland Islands', 1, 0),
(7, 'AL', 'Albania', 1, 0),
(8, 'DZ', 'Algeria', 1, 0),
(9, 'AS', 'American Samoa', 1, 0),
(10, 'AD', 'Andorra', 1, 0),
(11, 'AO', 'Angola', 1, 0),
(12, 'AI', 'Anguilla', 1, 0),
(13, 'AQ', 'Antarctica', 1, 0),
(14, 'AG', 'Antigua and Barbuda', 1, 0),
(15, 'AR', 'Argentina', 1, 0),
(16, 'AM', 'Armenia', 1, 0),
(17, 'AW', 'Aruba', 1, 0),
(18, 'AT', 'Austria', 1, 0),
(19, 'AZ', 'Azerbaijan', 1, 0),
(20, 'BS', 'Bahamas', 1, 0),
(21, 'BH', 'Bahrain', 1, 0),
(22, 'BD', 'Bangladesh', 1, 0),
(23, 'BB', 'Barbados', 1, 0),
(24, 'BY', 'Belarus', 1, 0),
(25, 'BE', 'Belgium', 1, 0),
(26, 'BZ', 'Belize', 1, 0),
(27, 'BJ', 'Benin', 1, 0),
(28, 'BM', 'Bermuda', 1, 0),
(29, 'BT', 'Bhutan', 1, 0),
(30, 'BO', 'Bolivia', 1, 0),
(31, 'BA', 'Bosnia and Herzegovina', 1, 0),
(32, 'BW', 'Botswana', 1, 0),
(33, 'BV', 'Bouvet Island', 1, 0),
(34, 'BR', 'Brazil', 1, 0),
(35, 'IO', 'British Indian Ocean Territory', 1, 0),
(36, 'BN', 'Brunei Darussalam', 1, 0),
(37, 'BG', 'Bulgaria', 1, 0),
(38, 'BF', 'Burkina Faso', 1, 0),
(39, 'BI', 'Burundi', 1, 0),
(40, 'KH', 'Cambodia', 1, 0),
(41, 'CM', 'Cameroon', 1, 0),
(42, 'CA', 'Canada', 1, 0),
(43, 'CV', 'Cape Verde', 1, 0),
(44, 'KY', 'Cayman Islands', 1, 0),
(45, 'CF', 'Central African Republic', 1, 0),
(46, 'TD', 'Chad', 1, 0),
(47, 'CL', 'Chile', 1, 0),
(48, 'CN', 'China', 1, 0),
(49, 'CX', 'Christmas Island', 1, 0),
(50, 'CC', 'Cocos (Keeling) Islands', 1, 0),
(51, 'CO', 'Colombia', 1, 0),
(52, 'KM', 'Comoros', 1, 0),
(53, 'CG', 'Congo', 1, 0),
(54, 'CD', 'Congo, The Democratic Republic of the', 1, 0),
(55, 'CK', 'Cook Islands', 1, 0),
(56, 'CR', 'Costa Rica', 1, 0),
(57, 'CI', 'Cote D\'Ivoire', 1, 0),
(58, 'HR', 'Croatia', 1, 0),
(59, 'CU', 'Cuba', 1, 0),
(60, 'CY', 'Cyprus', 1, 0),
(61, 'CZ', 'Czech Republic', 1, 0),
(62, 'DK', 'Denmark', 1, 0),
(63, 'DJ', 'Djibouti', 1, 0),
(64, 'DM', 'Dominica', 1, 0),
(65, 'DO', 'Dominican Republic', 1, 0),
(66, 'EC', 'Ecuador', 1, 0),
(67, 'EG', 'Egypt', 1, 0),
(68, 'SV', 'El Salvador', 1, 0),
(69, 'GQ', 'Equatorial Guinea', 1, 0),
(70, 'ER', 'Eritrea', 1, 0),
(71, 'EE', 'Estonia', 1, 0),
(72, 'ET', 'Ethiopia', 1, 0),
(73, 'FK', 'Falkland Islands (Malvinas)', 1, 0),
(74, 'FO', 'Faroe Islands', 1, 0),
(75, 'FJ', 'Fiji', 1, 0),
(76, 'FI', 'Finland', 1, 0),
(77, 'FR', 'France', 1, 0),
(78, 'GF', 'French Guiana', 1, 0),
(79, 'PF', 'French Polynesia', 1, 0),
(80, 'TF', 'French Southern Territories', 1, 0),
(81, 'GA', 'Gabon', 1, 0),
(82, 'GM', 'Gambia', 1, 0),
(83, 'GE', 'Georgia', 1, 0),
(84, 'DE', 'Germany', 1, 0),
(85, 'GH', 'Ghana', 1, 0),
(86, 'GI', 'Gibraltar', 1, 0),
(87, 'GR', 'Greece', 1, 0),
(88, 'GL', 'Greenland', 1, 0),
(89, 'GD', 'Grenada', 1, 0),
(90, 'GP', 'Guadeloupe', 1, 0),
(91, 'GU', 'Guam', 1, 0),
(92, 'GT', 'Guatemala', 1, 0),
(93, 'GG', 'Guernsey', 1, 0),
(94, 'GN', 'Guinea', 1, 0),
(95, 'GW', 'Guinea-Bissau', 1, 0),
(96, 'GY', 'Guyana', 1, 0),
(97, 'HT', 'Haiti', 1, 0),
(98, 'HM', 'Heard Island and Mcdonald Islands', 1, 0),
(99, 'VA', 'Holy See (Vatican City State)', 1, 0),
(100, 'HN', 'Honduras', 1, 0),
(101, 'HK', 'Hong Kong', 1, 0),
(102, 'HU', 'Hungary', 1, 0),
(103, 'IS', 'Iceland', 1, 0),
(104, 'IN', 'India', 1, 0),
(105, 'ID', 'Indonesia', 1, 0),
(106, 'IR', 'Iran, Islamic Republic Of', 1, 0),
(107, 'IQ', 'Iraq', 1, 0),
(108, 'IE', 'Ireland', 1, 0),
(109, 'IM', 'Isle of Man', 1, 0),
(110, 'IL', 'Israel', 1, 0),
(111, 'IT', 'Italy', 1, 0),
(112, 'JM', 'Jamaica', 1, 0),
(113, 'JP', 'Japan', 1, 0),
(114, 'JE', 'Jersey', 1, 0),
(115, 'JO', 'Jordan', 1, 0),
(116, 'KZ', 'Kazakhstan', 1, 0),
(117, 'KE', 'Kenya', 1, 0),
(118, 'KI', 'Kiribati', 1, 0),
(119, 'KP', 'Korea, Democratic People\'S Republic of', 1, 0),
(120, 'KR', 'Korea, Republic of', 1, 0),
(121, 'KW', 'Kuwait', 1, 0),
(122, 'KG', 'Kyrgyzstan', 1, 0),
(123, 'LA', 'Lao People\'S Democratic Republic', 1, 0),
(124, 'LV', 'Latvia', 1, 0),
(125, 'LB', 'Lebanon', 1, 0),
(126, 'LS', 'Lesotho', 1, 0),
(127, 'LR', 'Liberia', 1, 0),
(128, 'LY', 'Libyan Arab Jamahiriya', 1, 0),
(129, 'LI', 'Liechtenstein', 1, 0),
(130, 'LT', 'Lithuania', 1, 0),
(131, 'LU', 'Luxembourg', 1, 0),
(132, 'MO', 'Macao', 1, 0),
(133, 'MK', 'Macedonia, The Former Yugoslav Republic of', 1, 0),
(134, 'MG', 'Madagascar', 1, 0),
(135, 'MW', 'Malawi', 1, 0),
(136, 'MY', 'Malaysia', 1, 0),
(137, 'MV', 'Maldives', 1, 0),
(138, 'ML', 'Mali', 1, 0),
(139, 'MT', 'Malta', 1, 0),
(140, 'MH', 'Marshall Islands', 1, 0),
(141, 'MQ', 'Martinique', 1, 0),
(142, 'MR', 'Mauritania', 1, 0),
(143, 'MU', 'Mauritius', 1, 0),
(144, 'YT', 'Mayotte', 1, 0),
(145, 'MX', 'Mexico', 1, 0),
(146, 'FM', 'Micronesia, Federated States of', 1, 0),
(147, 'MD', 'Moldova, Republic of', 1, 0),
(148, 'MC', 'Monaco', 1, 0),
(149, 'MN', 'Mongolia', 1, 0),
(150, 'MS', 'Montserrat', 1, 0),
(151, 'MA', 'Morocco', 1, 0),
(152, 'MZ', 'Mozambique', 1, 0),
(153, 'MM', 'Myanmar', 1, 0),
(154, 'NA', 'Namibia', 1, 0),
(155, 'NR', 'Nauru', 1, 0),
(156, 'NP', 'Nepal', 1, 0),
(157, 'NL', 'Netherlands', 1, 0),
(158, 'AN', 'Netherlands Antilles', 1, 0),
(159, 'NC', 'New Caledonia', 1, 0),
(160, 'NI', 'Nicaragua', 1, 0),
(161, 'NE', 'Niger', 1, 0),
(162, 'NG', 'Nigeria', 1, 0),
(163, 'NU', 'Niue', 1, 0),
(164, 'NF', 'Norfolk Island', 1, 0),
(165, 'MP', 'Northern Mariana Islands', 1, 0),
(166, 'NO', 'Norway', 1, 0),
(167, 'OM', 'Oman', 1, 0),
(168, 'PK', 'Pakistan', 1, 0),
(169, 'PW', 'Palau', 1, 0),
(170, 'PS', 'Palestinian Territory, Occupied', 1, 0),
(171, 'PA', 'Panama', 1, 0),
(172, 'PG', 'Papua New Guinea', 1, 0),
(173, 'PY', 'Paraguay', 1, 0),
(174, 'PE', 'Peru', 1, 0),
(175, 'PN', 'Pitcairn', 1, 0),
(176, 'PL', 'Poland', 1, 0),
(177, 'PT', 'Portugal', 1, 0),
(178, 'PR', 'Puerto Rico', 1, 0),
(179, 'QA', 'Qatar', 1, 0),
(180, 'RE', 'Reunion', 1, 0),
(181, 'RO', 'Romania', 1, 0),
(182, 'RU', 'Russian Federation', 1, 0),
(183, 'RW', 'RWANDA', 1, 0),
(184, 'SH', 'Saint Helena', 1, 0),
(185, 'KN', 'Saint Kitts and Nevis', 1, 0),
(186, 'LC', 'Saint Lucia', 1, 0),
(187, 'PM', 'Saint Pierre and Miquelon', 1, 0),
(188, 'VC', 'Saint Vincent and the Grenadines', 1, 0),
(189, 'WS', 'Samoa', 1, 0),
(190, 'SM', 'San Marino', 1, 0),
(191, 'ST', 'Sao Tome and Principe', 1, 0),
(192, 'SA', 'Saudi Arabia', 1, 0),
(193, 'SN', 'Senegal', 1, 0),
(194, 'CS', 'Serbia and Montenegro', 1, 0),
(195, 'SC', 'Seychelles', 1, 0),
(196, 'SL', 'Sierra Leone', 1, 0),
(197, 'SG', 'Singapore', 1, 0),
(198, 'SK', 'Slovakia', 1, 0),
(199, 'SI', 'Slovenia', 1, 0),
(200, 'SB', 'Solomon Islands', 1, 0),
(201, 'SO', 'Somalia', 1, 0),
(202, 'ZA', 'South Africa', 1, 0),
(203, 'GS', 'South Georgia and the South Sandwich Islands', 1, 0),
(204, 'ES', 'Spain', 1, 0),
(205, 'SD', 'Sudan', 1, 0),
(206, 'SR', 'Suriname', 1, 0),
(207, 'SJ', 'Svalbard and Jan Mayen', 1, 0),
(208, 'SZ', 'Swaziland', 1, 0),
(209, 'SE', 'Sweden', 1, 0),
(210, 'CH', 'Switzerland', 1, 0),
(211, 'SY', 'Syrian Arab Republic', 1, 0),
(212, 'TW', 'Taiwan, Province of China', 1, 0),
(213, 'TJ', 'Tajikistan', 1, 0),
(214, 'TZ', 'Tanzania, United Republic of', 1, 0),
(215, 'TH', 'Thailand', 1, 0),
(216, 'TL', 'Timor-Leste', 1, 0),
(217, 'TG', 'Togo', 1, 0),
(218, 'TK', 'Tokelau', 1, 0),
(219, 'TO', 'Tonga', 1, 0),
(220, 'TT', 'Trinidad and Tobago', 1, 0),
(221, 'TN', 'Tunisia', 1, 0),
(222, 'TR', 'Turkey', 1, 0),
(223, 'TM', 'Turkmenistan', 1, 0),
(224, 'TC', 'Turks and Caicos Islands', 1, 0),
(225, 'TV', 'Tuvalu', 1, 0),
(226, 'UG', 'Uganda', 1, 0),
(227, 'UA', 'Ukraine', 1, 0),
(228, 'AE', 'United Arab Emirates', 1, 0),
(229, 'GB', 'United Kingdom', 1, 0),
(230, 'US', 'United States', 1, 0),
(231, 'UM', 'United States Minor Outlying Islands', 1, 0),
(232, 'UY', 'Uruguay', 1, 0),
(233, 'UZ', 'Uzbekistan', 1, 0),
(234, 'VU', 'Vanuatu', 1, 0),
(235, 'VE', 'Venezuela', 1, 0),
(236, 'VN', 'Viet Nam', 1, 0),
(237, 'VG', 'Virgin Islands, British', 1, 0),
(238, 'VI', 'Virgin Islands, U.S.', 1, 0),
(239, 'WF', 'Wallis and Futuna', 1, 0),
(240, 'EH', 'Western Sahara', 1, 0),
(241, 'YE', 'Yemen', 1, 0),
(242, 'ZM', 'Zambia', 1, 0),
(243, 'ZW', 'Zimbabwe', 1, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `system_countries`
--
ALTER TABLE `system_countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_active_sort` (`is_active`,`sort_order`,`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `system_countries`
--
ALTER TABLE `system_countries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=244;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
