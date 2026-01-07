-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 30, 2025 at 06:12 AM
-- Server version: 5.7.23-23
-- PHP Version: 8.1.32

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `extbooks_demo_pos_main`
--

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `businesses`
--

CREATE TABLE `businesses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cash_registers`
--

CREATE TABLE `cash_registers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `opened_at` datetime DEFAULT NULL,
  `opening_cash` decimal(15,2) DEFAULT NULL,
  `closing_cash` decimal(15,2) DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT '1',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cash_registers`
--

INSERT INTO `cash_registers` (`id`, `user_id`, `opened_at`, `opening_cash`, `closing_cash`, `closed_at`, `status`, `notes`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-06-30 09:27:34', 0.00, NULL, NULL, 1, NULL, '2025-06-30 15:27:34', '2025-06-30 15:27:34');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chart_of_accounts`
--

CREATE TABLE `chart_of_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level` int(11) NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` enum('asset','liability','equity','revenue','expense') COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_lock` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chart_of_accounts`
--

INSERT INTO `chart_of_accounts` (`id`, `name`, `description`, `level`, `parent_id`, `type`, `category`, `is_lock`, `is_active`, `created_by`, `updated_by`, `branch_id`, `business_id`, `created_at`, `updated_at`) VALUES
(100000, 'Assets', NULL, 1, NULL, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(110000, 'Current Assets', NULL, 2, 100000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(111000, 'Cash', NULL, 3, 110000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(111100, 'Cash in Hand', NULL, 4, 111000, 'asset', 'cash', 1, 1, NULL, NULL, NULL, NULL, NULL, '2025-05-25 14:32:58'),
(111200, 'Petty Cash', NULL, 4, 111000, 'asset', 'cash', 1, 1, NULL, NULL, NULL, NULL, NULL, '2025-06-10 16:38:24'),
(112000, 'Accounts Receivable', NULL, 3, 110000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(112100, 'Accounts Receivable - Customers', NULL, 4, 112000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(112101, 'Output VAT', NULL, 4, 112000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:15:45', '2025-05-30 16:15:45'),
(113000, 'Inventory', NULL, 3, 110000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(113001, 'Stock Purchase', NULL, 4, 113000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 12:57:56', '2025-06-02 19:07:14'),
(114000, 'Bank', NULL, 3, 110000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(114001, 'Emirates NBD', NULL, 4, 114000, 'asset', 'bank', 1, 1, NULL, NULL, NULL, NULL, '2025-04-29 07:38:35', '2025-06-30 02:17:06'),
(114002, 'ADCB Bank', NULL, 4, 114000, 'asset', 'card', 1, 1, NULL, NULL, NULL, NULL, '2025-06-30 02:17:29', '2025-06-30 02:19:30'),
(115000, 'Deposits (Real Estate, DEWA, Ejari)', NULL, 3, 110000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:06:32', '2025-06-02 19:06:32'),
(116000, 'Prepaid Expences', NULL, 3, 110000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-13 23:19:25', '2025-06-13 23:19:25'),
(116001, 'License Fee', NULL, 4, 116000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-13 23:25:58', '2025-06-13 23:25:58'),
(116002, 'Interior Cost', NULL, 4, 116000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-13 23:26:21', '2025-06-13 23:26:21'),
(120000, 'Fixed Assets', NULL, 2, 100000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(121000, 'Furniture, Fixtures, Equipment', NULL, 3, 120000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:03:00', '2025-06-02 19:03:00'),
(121001, 'Shop Setup (Interior, License, Equipment, Machines, IT Systems)', NULL, 4, 121000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:04:34', '2025-06-02 19:04:34'),
(121002, 'Company Initial Setup cost', NULL, 4, 121000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:04:49', '2025-06-14 19:19:59'),
(121003, 'Software/Domain/Server', NULL, 4, 121000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:05:06', '2025-06-02 19:05:06'),
(121004, 'Name Boards & Branding', NULL, 4, 121000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:05:21', '2025-06-02 19:05:21'),
(122000, 'IT Cost', NULL, 3, 120000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:24:07', '2025-06-02 19:24:07'),
(122001, 'POS + Software', NULL, 4, 122000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:24:32', '2025-06-02 19:24:32'),
(122002, 'Domain,Email Server,Printer', NULL, 4, 122000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:24:54', '2025-06-02 19:24:54'),
(130000, 'Other Assets', NULL, 2, 100000, 'asset', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(200000, 'Liabilities', NULL, 1, NULL, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(210000, 'Current Liabilities', NULL, 2, 200000, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(211000, 'Accounts Payable', NULL, 3, 210000, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(211100, 'Accounts Payable - Suppliers', NULL, 4, 211000, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(211101, 'Output VAT', NULL, 4, 211000, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-12 14:00:18', '2025-06-12 14:00:18'),
(212000, 'Short-term Loans', NULL, 3, 210000, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(220000, 'Long-term Liabilities', NULL, 2, 200000, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(221000, 'Long-term Loans', NULL, 3, 220000, 'liability', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(300000, 'Equity', NULL, 1, NULL, 'equity', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(310000, 'Owner\'s Equity', NULL, 2, 300000, 'equity', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(311000, 'Owner Investments', NULL, 3, 310000, 'equity', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:09:01', '2025-06-11 16:22:34'),
(320000, 'Retained Earnings', NULL, 2, 300000, 'equity', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(400000, 'Revenue', NULL, 1, NULL, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(410000, 'Sales Revenue', NULL, 2, 400000, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(411000, 'Sales', NULL, 3, 410000, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-12 12:11:56', '2025-06-12 12:11:56'),
(411001, 'Sale', NULL, 4, 411000, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-12 12:12:04', '2025-06-12 12:12:04'),
(412000, 'Sales Adjustments', NULL, 3, 410000, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-12 13:59:31', '2025-06-12 13:59:31'),
(412001, 'Sales Discounts Given', NULL, 4, 412000, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-12 13:59:42', '2025-06-12 13:59:42'),
(420000, 'Service Revenue', NULL, 2, 400000, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(430000, 'Other Revenue', NULL, 2, 400000, 'revenue', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(500000, 'Expenses', NULL, 1, NULL, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(510000, 'Cost of Goods Sold (COGS)', NULL, 2, 500000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(511000, 'Purchased Goods Costs', NULL, 3, 510000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-14 16:58:57', '2025-06-14 16:58:57'),
(511001, 'Finished Products - COGS', NULL, 4, 511000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-14 16:59:06', '2025-06-14 16:59:06'),
(520000, 'Operating Expenses', NULL, 2, 500000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(521000, 'Utility Expenses+Rent', NULL, 3, 520000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:00:39', '2025-06-02 19:28:20'),
(521001, 'Telephone Expense', NULL, 4, 521000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:09:28', '2025-05-30 16:09:28'),
(521002, 'DEWA', NULL, 4, 521000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:13:23', '2025-06-02 19:10:57'),
(521003, 'Rent', NULL, 4, 521000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:28:28', '2025-06-02 19:28:28'),
(522000, 'Office Expense', NULL, 3, 520000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:13:07', '2025-05-30 16:13:07'),
(522001, 'Water Expense', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:13:46', '2025-05-30 16:13:46'),
(522002, 'Office Rent', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:14:07', '2025-05-30 16:14:07'),
(522003, 'Food & Refreshments', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:14:20', '2025-05-30 16:14:20'),
(522004, 'Office Stationaries', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:15:24', '2025-06-02 19:15:24'),
(522005, 'Tailoring Consumables', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:15:39', '2025-06-02 19:15:39'),
(522006, 'Branding(Cover,Tags,Card,Fliers,Media)', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:22:04', '2025-06-02 19:22:04'),
(522007, 'Repairs and maintenance', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-14 19:27:01', '2025-06-14 19:27:01'),
(522008, 'Office Maintenance', NULL, 4, 522000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-14 19:27:42', '2025-06-14 19:27:42'),
(523000, 'Salaries and Wages', NULL, 3, 520000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:16:31', '2025-06-02 19:16:31'),
(523001, 'Salaries and Wages', NULL, 4, 523000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:16:50', '2025-06-02 19:20:56'),
(524000, 'HR & Staff Expences', NULL, 3, 520000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:19:50', '2025-06-02 19:19:50'),
(524001, 'Visa', NULL, 4, 524000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:20:10', '2025-06-02 19:20:10'),
(524002, 'Labor Card', NULL, 4, 524000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:20:22', '2025-06-02 19:20:22'),
(524003, 'Typing Charges', NULL, 4, 524000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:20:34', '2025-06-02 19:20:34'),
(524004, 'Visa-Deposits', NULL, 4, 524000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:22:40', '2025-06-02 19:22:40'),
(525000, 'Transportation Charges', NULL, 3, 520000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:25:31', '2025-06-02 19:25:31'),
(525001, 'Freight(Stock)', NULL, 4, 525000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:25:48', '2025-06-02 19:25:48'),
(525002, 'Air Ticket/Tran for stock Purchase', NULL, 4, 525000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:26:28', '2025-06-02 19:26:28'),
(525003, 'Taxi Fair-Local', NULL, 4, 525000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:26:47', '2025-06-02 19:26:47'),
(526000, 'Maintenance', NULL, 3, 520000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:29:24', '2025-06-02 19:29:24'),
(527000, 'Depreciation', NULL, 3, 520000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-13 23:27:57', '2025-06-13 23:27:57'),
(530000, 'Other Expenses', NULL, 2, 500000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(531000, 'Advance Tax Paid', NULL, 3, 530000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:15:18', '2025-05-30 16:15:18'),
(531001, 'Input VAT', NULL, 4, 531000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-05-30 16:15:27', '2025-05-30 16:15:27'),
(532000, 'MISCELLANEOUS EXPENCES', NULL, 3, 530000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:12:08', '2025-06-13 22:52:12'),
(532001, 'Gift', NULL, 4, 532000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:29:56', '2025-06-02 19:29:56'),
(532002, 'Commission', NULL, 4, 532000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:30:10', '2025-06-02 19:30:10'),
(532003, 'Tips', NULL, 4, 532000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-02 19:30:21', '2025-06-02 19:30:21'),
(532004, 'MISCELLANEOUS EXPENCES', NULL, 4, 532000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-13 22:51:31', '2025-06-13 22:51:31'),
(532005, 'Inauguration Expenses', NULL, 4, 532000, 'expense', NULL, 1, 1, NULL, NULL, NULL, NULL, '2025-06-14 19:09:12', '2025-06-14 19:09:12');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL COMMENT 'Don''t Delete Record',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `whatsapp_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trn_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `name`, `email`, `address`, `contact_no`, `whatsapp_no`, `trn_no`, `website`, `logo`, `created_at`, `updated_at`) VALUES
(1, 'EITS', NULL, NULL, NULL, NULL, NULL, NULL, '1751285491.png', '2025-06-24 01:23:01', '2025-06-30 18:11:31');

-- --------------------------------------------------------

--
-- Table structure for table `custom_fields`
--

CREATE TABLE `custom_fields` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `date` date DEFAULT NULL,
  `expense_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expense_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cash_register_id` bigint(20) DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'supplier',
  `chart_of_account_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'account used to pay the expense',
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `total_amount` decimal(15,2) DEFAULT NULL,
  `total_tax_amount` decimal(15,2) DEFAULT NULL,
  `grand_total` decimal(15,2) DEFAULT NULL,
  `attachment` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tax_filing_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_tax_filed` int(11) NOT NULL DEFAULT '0',
  `spend_by` bigint(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_details`
--

CREATE TABLE `expense_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `expense_id` bigint(20) UNSIGNED NOT NULL,
  `date` date DEFAULT NULL,
  `expense_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chart_of_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `amount` decimal(15,2) DEFAULT NULL,
  `tax_percentage` decimal(5,2) DEFAULT NULL,
  `tax_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_amount` decimal(15,2) DEFAULT NULL,
  `total` decimal(15,2) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_details`
--

CREATE TABLE `invoice_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_master_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_no` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_variation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `selling_price` decimal(15,2) DEFAULT NULL,
  `unit_cost` decimal(15,2) DEFAULT NULL,
  `variation_barcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_category` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_barcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_no` int(11) DEFAULT NULL,
  `child_no` int(11) DEFAULT NULL,
  `quantity` decimal(15,4) DEFAULT NULL,
  `unit_price` decimal(15,2) DEFAULT NULL,
  `cost_amount` decimal(15,2) DEFAULT NULL,
  `subtotal` decimal(15,2) DEFAULT NULL,
  `stock_quantity` decimal(15,2) DEFAULT NULL,
  `discount_unit_price` decimal(15,2) DEFAULT NULL,
  `discount_amount` decimal(15,2) DEFAULT NULL,
  `discount_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_value` decimal(15,2) DEFAULT NULL,
  `subtotal_after_discount` decimal(15,2) DEFAULT NULL,
  `tax_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_amount` decimal(15,2) DEFAULT NULL,
  `tax_value` decimal(15,2) DEFAULT NULL,
  `subtotal_after_tax` decimal(15,2) DEFAULT NULL,
  `grand_total` decimal(15,2) DEFAULT NULL,
  `base_unit_value` decimal(10,2) DEFAULT NULL,
  `base_unit_amount` decimal(10,2) DEFAULT NULL,
  `base_unit_qty` decimal(10,3) DEFAULT NULL,
  `child_unit_value` decimal(10,2) DEFAULT NULL,
  `child_unit_amount` decimal(10,2) DEFAULT NULL,
  `child_unit_qty` decimal(10,3) DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_masters`
--

CREATE TABLE `invoice_masters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invoice_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_mode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `biller_id` bigint(20) UNSIGNED DEFAULT NULL,
  `waiter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `saleman_id` bigint(20) UNSIGNED DEFAULT NULL,
  `total_quantity` decimal(15,2) DEFAULT NULL,
  `total_cost_amount` decimal(15,2) DEFAULT NULL,
  `subtotal_items` decimal(15,2) DEFAULT NULL,
  `subtotal_addons` decimal(15,2) DEFAULT NULL,
  `subtotal_before_discount` decimal(15,2) DEFAULT NULL,
  `discount_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_value` decimal(15,2) DEFAULT NULL,
  `discount_amount` decimal(15,2) DEFAULT NULL,
  `subtotal_after_discount` decimal(15,2) DEFAULT NULL,
  `tax_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_value` decimal(15,2) DEFAULT NULL,
  `tax_amount` decimal(15,2) DEFAULT NULL,
  `subtotal_after_tax` decimal(15,2) DEFAULT NULL,
  `tip_amount` decimal(15,2) DEFAULT NULL,
  `shipping_fee` decimal(15,2) DEFAULT NULL,
  `grand_total` decimal(15,2) DEFAULT NULL,
  `serving_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `table_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `rider_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address` text COLLATE utf8mb4_unicode_ci,
  `customer_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_locked` tinyint(4) NOT NULL DEFAULT '0',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_payments`
--

CREATE TABLE `invoice_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_master_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `voucher_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `voucher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `mode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number_of_payments` int(11) DEFAULT NULL,
  `chart_of_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(15,2) DEFAULT NULL,
  `cash_register_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `journals`
--

CREATE TABLE `journals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `date` date DEFAULT NULL,
  `voucher_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chart_of_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `narration` text COLLATE utf8mb4_unicode_ci,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'Used when a client is both a customer and supplier. Represents the party entity.',
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `voucher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_master_id` bigint(20) UNSIGNED DEFAULT NULL,
  `production_id` bigint(20) UNSIGNED DEFAULT NULL,
  `expense_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tax_filing_id` bigint(20) UNSIGNED DEFAULT NULL,
  `debit` decimal(20,2) DEFAULT NULL,
  `credit` decimal(20,2) DEFAULT NULL,
  `trace` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `materials`
--

CREATE TABLE `materials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `collection_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversions_disk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2014_10_12_100000_create_password_resets_table', 2),
(6, '2024_10_04_113017_create_brands_table', 2),
(7, '2024_10_04_113109_create_categories_table', 2),
(8, '2024_10_04_130906_create_media_table', 2),
(9, '2024_10_04_132415_create_taxes_table', 2),
(10, '2024_10_04_132450_create_warehouses_table', 2),
(11, '2024_10_04_132519_create_units_table', 2),
(12, '2024_10_04_150554_create_parties_table', 2),
(13, '2024_10_31_150317_create_party_warehouses_table', 2),
(17, '2025_01_09_120101_create_branches_table', 2),
(18, '2025_01_09_120741_create_businesses_table', 2),
(19, '2024_11_02_105133_create_chart_of_accounts_table', 3),
(20, '2024_11_04_104730_create_expenses_expense_details_table', 3),
(21, '2024_11_07_115358_create_voucher_types_table', 3),
(22, '2024_11_13_095414_create_vouchers_voucher_details_table', 3),
(23, '2024_11_13_121006_create_journals_table', 3),
(26, '2014_10_12_000000_create_users_table', 3),
(308, '2025_04_29_124045_create_variations_table', 4),
(309, '2025_04_29_124048_create_product_types_table', 4),
(310, '2025_04_29_124050_create_products_table', 4),
(311, '2025_04_30_055939_create_product_variations_table', 4),
(312, '2025_04_30_114839_create_invoice_masters_table', 4),
(313, '2025_04_30_121557_create_invoice_details_table', 4),
(314, '2025_05_01_123657_create_serving_tables_table', 4),
(315, '2025_05_02_055917_create_recipes_table', 4),
(316, '2025_05_02_055956_create_recipe_details_table', 4),
(317, '2025_05_02_072508_create_cash_registers_table', 4),
(318, '2025_05_02_073358_create_invoice_payments_table', 4),
(319, '2025_05_08_074625_create_pos_settings_table', 4),
(320, '2025_05_09_102718_create_product_groups_table', 4),
(321, '2025_05_09_102738_create_materials_table', 4),
(322, '2025_05_09_102817_create_custom_fields_table', 4),
(323, '2025_05_09_103025_create_product_models_table', 4),
(324, '2025_05_14_064928_create_purchase_categories_table', 5),
(325, '2025_05_16_091715_create_variation_barcodes_table', 6),
(326, '2025_05_22_122058_create_permission_tables', 6),
(327, '2025_06_23_063517_create_companies_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3),
(3, 'App\\Models\\User', 4);

-- --------------------------------------------------------

--
-- Table structure for table `parties`
--

CREATE TABLE `parties` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `party_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `business_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_person` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prefix` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `middle_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alternate_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `landline` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opening_balance` decimal(22,4) DEFAULT '0.0000',
  `pay_term_type` enum('days','months') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `credit_limit` int(10) DEFAULT NULL,
  `address_line_1` text COLLATE utf8mb4_unicode_ci,
  `address_line_2` text COLLATE utf8mb4_unicode_ci,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `party_warehouses`
--

CREATE TABLE `party_warehouses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pos_settings`
--

CREATE TABLE `pos_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tax_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_value` decimal(8,2) NOT NULL DEFAULT '0.00',
  `default_customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `currency` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enable_receipt_printing` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pos_settings`
--

INSERT INTO `pos_settings` (`id`, `tax_type`, `tax_value`, `default_customer_id`, `currency`, `enable_receipt_printing`, `created_at`, `updated_at`) VALUES
(1, 'inclusive', 5.00, NULL, 'USD', 1, '2025-05-09 05:40:45', '2025-06-30 01:41:18');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `variation_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_group_id` bigint(20) UNSIGNED DEFAULT NULL,
  `material_id` bigint(20) UNSIGNED DEFAULT NULL,
  `custom_field_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_model_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `check_stock_qty` tinyint(1) NOT NULL DEFAULT '1',
  `is_price_editable` tinyint(1) NOT NULL DEFAULT '0',
  `is_decimal_qty_allowed` tinyint(1) NOT NULL DEFAULT '0',
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_groups`
--

CREATE TABLE `product_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_models`
--

CREATE TABLE `product_models` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_types`
--

CREATE TABLE `product_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_types`
--

INSERT INTO `product_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'raw', NULL, NULL),
(2, 'dish', NULL, NULL),
(3, 'item', NULL, NULL),
(4, 'addon', NULL, NULL),
(5, 'service', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_variations`
--

CREATE TABLE `product_variations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `selling_price` decimal(10,2) DEFAULT NULL,
  `purchase_price` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `check_stock_qty` tinyint(1) NOT NULL DEFAULT '1',
  `is_price_editable` tinyint(1) NOT NULL DEFAULT '0',
  `is_decimal_qty_allowed` tinyint(1) NOT NULL DEFAULT '0',
  `is_featured` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_categories`
--

CREATE TABLE `purchase_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_categories`
--

INSERT INTO `purchase_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'A', '2025-05-14 01:50:36', '2025-05-14 01:50:36'),
(2, 'B', '2025-05-14 01:50:36', '2025-05-14 01:50:36'),
(3, 'C', '2025-05-14 01:50:36', '2025-05-14 01:50:36'),
(4, 'D', '2025-05-14 01:50:36', '2025-05-14 01:50:36'),
(5, 'E', '2025-05-14 01:50:36', '2025-05-14 01:50:36');

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `product_variation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `total_quantity` decimal(10,2) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `end_date` date DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recipe_details`
--

CREATE TABLE `recipe_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `recipe_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_variation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(10,2) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super-admin', 'web', '2025-06-04 16:11:26', '2025-06-04 16:11:26'),
(2, 'admin', 'web', '2025-06-04 16:11:26', '2025-06-04 16:11:26'),
(3, 'user', 'web', '2025-06-04 16:11:26', '2025-06-04 16:11:26');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `serving_tables`
--

CREATE TABLE `serving_tables` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `table_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seating_capacity` int(11) DEFAULT NULL,
  `location` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `serving_tables`
--

INSERT INTO `serving_tables` (`id`, `table_number`, `seating_capacity`, `location`, `status`, `created_by`, `updated_by`, `branch_id`, `business_id`, `created_at`, `updated_at`) VALUES
(1, 'T01', 4, 'Near Window', 'Available', NULL, NULL, NULL, NULL, '2025-05-09 05:40:44', '2025-05-09 05:40:44'),
(2, 'T02', 2, 'Center Area', 'Occupied', NULL, NULL, NULL, NULL, '2025-05-09 05:40:44', '2025-05-09 05:40:44'),
(3, 'T03', 6, 'Corner', 'Reserved', NULL, NULL, NULL, NULL, '2025-05-09 05:40:44', '2025-05-09 05:40:44');

-- --------------------------------------------------------

--
-- Table structure for table `taxes`
--

CREATE TABLE `taxes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` decimal(10,2) NOT NULL DEFAULT '0.00',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `taxes`
--

INSERT INTO `taxes` (`id`, `name`, `rate`, `is_active`, `created_by`, `updated_by`, `branch_id`, `business_id`, `created_at`, `updated_at`) VALUES
(1, 'Tax Free', 0.00, 1, NULL, NULL, NULL, NULL, '2025-04-29 07:10:27', '2025-04-29 07:10:27'),
(2, 'Exclusive', 5.00, 1, NULL, NULL, NULL, NULL, '2025-04-29 07:10:27', '2025-04-29 07:10:27');

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `base_unit` char(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `child_unit` char(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `base_unit_value` decimal(10,2) UNSIGNED DEFAULT NULL,
  `operator` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `child_unit_value` decimal(10,2) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `base_unit`, `child_unit`, `base_unit_value`, `operator`, `child_unit_value`, `is_active`, `created_by`, `updated_by`, `branch_id`, `business_id`, `created_at`, `updated_at`) VALUES
(1, 'Kg', 'Kg', 1.00, '*', 1.00, 1, NULL, NULL, NULL, NULL, '2025-06-17 18:11:15', '2025-06-17 18:11:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hint` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `mobile_no`, `email`, `type`, `email_verified_at`, `password`, `hint`, `image`, `is_active`, `created_by`, `updated_by`, `branch_id`, `business_id`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', NULL, 'superadmin@extbooks.com', 'super-admin', NULL, '$2y$12$7zkbeo/2e6NP/7j9zgRQ6OmtEQcm4hZuCKQWAMQXsKi0JfrGSXfBa', '123456', NULL, '1', NULL, NULL, NULL, NULL, 'n8WCbKzYXpmy4MHNYNrPQNtxITpvByTSuvQZYIExl0wSmreoPgtV5ztvTNdy', NULL, '2025-06-04 17:06:42'),
(2, 'Admin', NULL, 'admin@extbooks.com', 'admin', NULL, '$2y$12$7zkbeo/2e6NP/7j9zgRQ6OmtEQcm4hZuCKQWAMQXsKi0JfrGSXfBa', '123456', NULL, '1', NULL, NULL, NULL, NULL, 'NdjzQNuAL4efygybDVFu0yXzKU6n7eAQklXMPfxdJU1woZ3mIGXEsG7KVsEz', '2025-05-13 07:09:10', '2025-05-29 11:35:05'),
(3, 'Biller', NULL, 'biller@extbooks.com', 'user', NULL, '$2y$12$7zkbeo/2e6NP/7j9zgRQ6OmtEQcm4hZuCKQWAMQXsKi0JfrGSXfBa', '123456', NULL, '1', NULL, NULL, NULL, NULL, 'GcgvVC9GEzKyA7KPAl578Z1ysQIVIhpgtl0qp8AB8BzWTjMKN5UOkmQvM2wq', '2025-05-13 07:09:42', '2025-05-25 14:26:53');

-- --------------------------------------------------------

--
-- Table structure for table `variations`
--

CREATE TABLE `variations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `variation_barcodes`
--

CREATE TABLE `variation_barcodes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_master_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_detail_id` bigint(20) UNSIGNED NOT NULL,
  `variation_barcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_category` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_barcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `is_printed` tinyint(4) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `voucher_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chart_of_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_master_id` bigint(20) UNSIGNED DEFAULT NULL,
  `narration` text COLLATE utf8mb4_unicode_ci,
  `total_amount` decimal(20,2) DEFAULT NULL,
  `attachment` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `voucher_details`
--

CREATE TABLE `voucher_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `voucher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date` date DEFAULT NULL,
  `voucher_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chart_of_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_master_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'Used when a client is both a customer and supplier. Represents the party entity.',
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `narration` text COLLATE utf8mb4_unicode_ci,
  `reference_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `debit` decimal(20,2) DEFAULT NULL,
  `credit` decimal(20,2) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `voucher_types`
--

CREATE TABLE `voucher_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `voucher_types`
--

INSERT INTO `voucher_types` (`id`, `code`, `name`, `created_by`, `updated_by`, `branch_id`, `business_id`, `created_at`, `updated_at`) VALUES
(1, 'BP', 'Bank Payment', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'BR', 'Bank Receipt', NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'CP', 'Cash Payment', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'CR', 'Cash Receipt', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'JV', 'Journal Voucher', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_product_variation_inventory`
-- (See below for the actual view)
--
CREATE TABLE `v_product_variation_inventory` (
`variation_barcode` varchar(100)
,`product_variation_id` bigint(20) unsigned
,`selling_price` decimal(10,2)
,`name` varchar(255)
,`product_description` varchar(255)
,`product_type` varchar(50)
,`product_code` varchar(255)
,`image` varchar(255)
,`stock_in` decimal(37,2)
,`stock_out` decimal(37,2)
,`stock` decimal(38,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_purchase_wise_product_variation`
-- (See below for the actual view)
--
CREATE TABLE `v_purchase_wise_product_variation` (
`stock_barcode` varchar(100)
,`variation_barcode` varchar(100)
,`product_variation_id` bigint(20) unsigned
,`selling_price` decimal(10,2)
,`NAME` varchar(255)
,`product_description` varchar(255)
,`product_type` varchar(50)
,`is_price_editable` tinyint(1)
,`is_decimal_qty_allowed` tinyint(1)
,`stock_in` decimal(37,2)
,`stock_out` decimal(37,2)
,`stock` decimal(38,2)
,`unit_cost` decimal(15,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_variation_stock_barcode`
-- (See below for the actual view)
--
CREATE TABLE `v_variation_stock_barcode` (
`stock_barcode` varchar(100)
,`variation_barcode` varchar(100)
,`product_variation_id` bigint(20) unsigned
,`selling_price` decimal(10,2)
,`name` varchar(255)
,`product_description` varchar(255)
,`product_type` varchar(50)
,`stock_in` decimal(37,2)
,`stock_out` decimal(37,2)
,`stock` decimal(38,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `warehouses`
--

CREATE TABLE `warehouses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `warehouses`
--

INSERT INTO `warehouses` (`id`, `name`, `phone`, `email`, `address`, `is_active`, `created_by`, `updated_by`, `branch_id`, `business_id`, `created_at`, `updated_at`) VALUES
(1, 'Main Warehouse', '123-456-7890', 'mainwarehouse@example.com', '123 Main St, Cityville, Country', 1, NULL, NULL, NULL, NULL, '2025-04-29 07:10:27', '2025-04-29 07:10:27'),
(2, 'Secondary Warehouse', '098-765-4321', 'secondarywarehouse@example.com', '456 Secondary St, Townsville, Country', 1, NULL, NULL, NULL, NULL, '2025-04-29 07:10:27', '2025-04-29 07:10:27'),
(3, 'Overseas Warehouse', '555-123-4567', 'overseaswarehouse@example.com', '789 Overseas Rd, Metropolis, Country', 1, NULL, NULL, NULL, NULL, '2025-04-29 07:10:27', '2025-04-29 07:10:27'),
(4, 'Backup Warehouse', '555-987-6543', 'backupwarehouse@example.com', '101 Backup Lane, Hamlet, Country', 0, NULL, NULL, NULL, NULL, '2025-04-29 07:10:27', '2025-04-29 07:10:27');

-- --------------------------------------------------------

--
-- Structure for view `v_product_variation_inventory`
--
DROP TABLE IF EXISTS `v_product_variation_inventory`;

CREATE OR REPLACE VIEW `v_product_variation_inventory`  AS SELECT `invoice_details`.`variation_barcode` AS `variation_barcode`, `invoice_details`.`product_variation_id` AS `product_variation_id`, `pv`.`selling_price` AS `selling_price`, `pv`.`name` AS `name`, `p`.`description` AS `product_description`, `p`.`product_type` AS `product_type`, `p`.`name` AS `product_code`, `p`.`image` AS `image`, sum((case when (`invoice_details`.`type` = 'PI') then `invoice_details`.`stock_quantity` else 0 end)) AS `stock_in`, sum((case when (`invoice_details`.`type` = 'INV') then `invoice_details`.`stock_quantity` else 0 end)) AS `stock_out`, (sum((case when (`invoice_details`.`type` = 'PI') then `invoice_details`.`stock_quantity` else 0 end)) - sum((case when (`invoice_details`.`type` = 'INV') then `invoice_details`.`stock_quantity` else 0 end))) AS `stock` FROM ((`invoice_details` join `product_variations` `pv` on((`invoice_details`.`product_variation_id` = `pv`.`id`))) join `products` `p` on((`pv`.`product_id` = `p`.`id`))) GROUP BY `invoice_details`.`variation_barcode`, `invoice_details`.`product_variation_id`, `pv`.`selling_price`, `pv`.`name`, `p`.`description`, `p`.`product_type`, `p`.`name`, `p`.`image` ;

-- --------------------------------------------------------

--
-- Structure for view `v_purchase_wise_product_variation`
--
DROP TABLE IF EXISTS `v_purchase_wise_product_variation`;

CREATE OR REPLACE VIEW `v_purchase_wise_product_variation`  AS SELECT `idt`.`stock_barcode` AS `stock_barcode`, `idt`.`variation_barcode` AS `variation_barcode`, `idt`.`product_variation_id` AS `product_variation_id`, `pv`.`selling_price` AS `selling_price`, `pv`.`name` AS `NAME`, `p`.`description` AS `product_description`, `p`.`product_type` AS `product_type`, `p`.`is_price_editable` AS `is_price_editable`, `p`.`is_decimal_qty_allowed` AS `is_decimal_qty_allowed`, sum((case when (`idt`.`type` = 'PI') then `idt`.`stock_quantity` else 0 end)) AS `stock_in`, sum((case when (`idt`.`type` = 'INV') then `idt`.`stock_quantity` else 0 end)) AS `stock_out`, (sum((case when (`idt`.`type` = 'PI') then `idt`.`stock_quantity` else 0 end)) - sum((case when (`idt`.`type` = 'INV') then `idt`.`stock_quantity` else 0 end))) AS `stock`, `lp`.`unit_price` AS `unit_cost` FROM ((((`invoice_details` `idt` join `product_variations` `pv` on((`idt`.`product_variation_id` = `pv`.`id`))) join `products` `p` on((`pv`.`product_id` = `p`.`id`))) left join (select `invoice_details`.`stock_barcode` AS `stock_barcode`,max(`invoice_details`.`id`) AS `latest_id` from `invoice_details` where (`invoice_details`.`type` = 'PI') group by `invoice_details`.`stock_barcode`) `latest_pi` on((`latest_pi`.`stock_barcode` = `idt`.`stock_barcode`))) left join `invoice_details` `lp` on((`lp`.`id` = `latest_pi`.`latest_id`))) GROUP BY `idt`.`stock_barcode`, `idt`.`variation_barcode`, `idt`.`product_variation_id`, `pv`.`selling_price`, `pv`.`name`, `p`.`description`, `p`.`product_type`, `p`.`is_price_editable`, `p`.`is_decimal_qty_allowed`, `lp`.`unit_price` ;

-- --------------------------------------------------------

--
-- Structure for view `v_variation_stock_barcode`
--
DROP TABLE IF EXISTS `v_variation_stock_barcode`;

CREATE OR REPLACE VIEW `v_variation_stock_barcode`  AS SELECT `invoice_details`.`stock_barcode` AS `stock_barcode`, `invoice_details`.`variation_barcode` AS `variation_barcode`, `invoice_details`.`product_variation_id` AS `product_variation_id`, `pv`.`selling_price` AS `selling_price`, `pv`.`name` AS `name`, `p`.`description` AS `product_description`, `p`.`product_type` AS `product_type`, sum((case when (`invoice_details`.`type` = 'PI') then `invoice_details`.`stock_quantity` else 0 end)) AS `stock_in`, sum((case when (`invoice_details`.`type` = 'INV') then `invoice_details`.`stock_quantity` else 0 end)) AS `stock_out`, (sum((case when (`invoice_details`.`type` = 'PI') then `invoice_details`.`stock_quantity` else 0 end)) - sum((case when (`invoice_details`.`type` = 'INV') then `invoice_details`.`stock_quantity` else 0 end))) AS `stock` FROM ((`invoice_details` join `product_variations` `pv` on((`invoice_details`.`product_variation_id` = `pv`.`id`))) join `products` `p` on((`pv`.`product_id` = `p`.`id`))) GROUP BY `invoice_details`.`stock_barcode`, `invoice_details`.`variation_barcode`, `invoice_details`.`product_variation_id`, `pv`.`selling_price`, `pv`.`name`, `p`.`description`, `p`.`product_type` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `businesses`
--
ALTER TABLE `businesses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cash_registers`
--
ALTER TABLE `cash_registers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cash_registers_user_id_foreign` (`user_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chart_of_accounts`
--
ALTER TABLE `chart_of_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chart_of_accounts_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custom_fields`
--
ALTER TABLE `custom_fields`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `expenses_expense_no_unique` (`expense_no`);

--
-- Indexes for table `expense_details`
--
ALTER TABLE `expense_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_details_expense_id_foreign` (`expense_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `invoice_details`
--
ALTER TABLE `invoice_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invoice_masters`
--
ALTER TABLE `invoice_masters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoice_masters_invoice_no_unique` (`invoice_no`);

--
-- Indexes for table `invoice_payments`
--
ALTER TABLE `invoice_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_payments_invoice_master_id_foreign` (`invoice_master_id`);

--
-- Indexes for table `journals`
--
ALTER TABLE `journals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `journals_voucher_id_foreign` (`voucher_id`),
  ADD KEY `journals_expense_id_foreign` (`expense_id`);

--
-- Indexes for table `materials`
--
ALTER TABLE `materials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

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
-- Indexes for table `parties`
--
ALTER TABLE `parties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parties_type_index` (`type`);

--
-- Indexes for table `party_warehouses`
--
ALTER TABLE `party_warehouses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `party_warehouses_party_id_foreign` (`party_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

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
-- Indexes for table `pos_settings`
--
ALTER TABLE `pos_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_groups`
--
ALTER TABLE `product_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_models`
--
ALTER TABLE `product_models`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_types`
--
ALTER TABLE `product_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_variations`
--
ALTER TABLE `product_variations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase_categories`
--
ALTER TABLE `purchase_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recipe_details`
--
ALTER TABLE `recipe_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recipe_details_recipe_id_foreign` (`recipe_id`);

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
-- Indexes for table `serving_tables`
--
ALTER TABLE `serving_tables`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `taxes`
--
ALTER TABLE `taxes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `variations`
--
ALTER TABLE `variations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `variation_barcodes`
--
ALTER TABLE `variation_barcodes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `variation_barcodes_barcode_unique` (`barcode`),
  ADD KEY `variation_barcodes_invoice_master_id_foreign` (`invoice_master_id`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vouchers_voucher_no_unique` (`voucher_no`);

--
-- Indexes for table `voucher_details`
--
ALTER TABLE `voucher_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `voucher_details_voucher_id_foreign` (`voucher_id`);

--
-- Indexes for table `voucher_types`
--
ALTER TABLE `voucher_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `warehouses`
--
ALTER TABLE `warehouses`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `businesses`
--
ALTER TABLE `businesses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cash_registers`
--
ALTER TABLE `cash_registers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chart_of_accounts`
--
ALTER TABLE `chart_of_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=532006;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Don''t Delete Record', AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `custom_fields`
--
ALTER TABLE `custom_fields`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense_details`
--
ALTER TABLE `expense_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_details`
--
ALTER TABLE `invoice_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_masters`
--
ALTER TABLE `invoice_masters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_payments`
--
ALTER TABLE `invoice_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `journals`
--
ALTER TABLE `journals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `materials`
--
ALTER TABLE `materials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=328;

--
-- AUTO_INCREMENT for table `parties`
--
ALTER TABLE `parties`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `party_warehouses`
--
ALTER TABLE `party_warehouses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pos_settings`
--
ALTER TABLE `pos_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_groups`
--
ALTER TABLE `product_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_models`
--
ALTER TABLE `product_models`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_types`
--
ALTER TABLE `product_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product_variations`
--
ALTER TABLE `product_variations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_categories`
--
ALTER TABLE `purchase_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `recipe_details`
--
ALTER TABLE `recipe_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `serving_tables`
--
ALTER TABLE `serving_tables`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `taxes`
--
ALTER TABLE `taxes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `variations`
--
ALTER TABLE `variations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `variation_barcodes`
--
ALTER TABLE `variation_barcodes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `voucher_details`
--
ALTER TABLE `voucher_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `voucher_types`
--
ALTER TABLE `voucher_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `warehouses`
--
ALTER TABLE `warehouses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cash_registers`
--
ALTER TABLE `cash_registers`
  ADD CONSTRAINT `cash_registers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chart_of_accounts`
--
ALTER TABLE `chart_of_accounts`
  ADD CONSTRAINT `chart_of_accounts_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `chart_of_accounts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `expense_details`
--
ALTER TABLE `expense_details`
  ADD CONSTRAINT `expense_details_expense_id_foreign` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoice_payments`
--
ALTER TABLE `invoice_payments`
  ADD CONSTRAINT `invoice_payments_invoice_master_id_foreign` FOREIGN KEY (`invoice_master_id`) REFERENCES `invoice_masters` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `journals`
--
ALTER TABLE `journals`
  ADD CONSTRAINT `journals_expense_id_foreign` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `journals_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE;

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
-- Constraints for table `party_warehouses`
--
ALTER TABLE `party_warehouses`
  ADD CONSTRAINT `party_warehouses_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `recipe_details`
--
ALTER TABLE `recipe_details`
  ADD CONSTRAINT `recipe_details_recipe_id_foreign` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `variation_barcodes`
--
ALTER TABLE `variation_barcodes`
  ADD CONSTRAINT `variation_barcodes_invoice_master_id_foreign` FOREIGN KEY (`invoice_master_id`) REFERENCES `invoice_masters` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `voucher_details`
--
ALTER TABLE `voucher_details`
  ADD CONSTRAINT `voucher_details_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
