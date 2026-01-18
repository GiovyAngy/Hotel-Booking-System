-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Creato il: Gen 18, 2026 alle 14:56
-- Versione del server: 9.0.1
-- Versione PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotel_booking_system`
--
CREATE DATABASE IF NOT EXISTS `hotel_booking_system` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `hotel_booking_system`;

DELIMITER $$
--
-- Procedure
--
DROP PROCEDURE IF EXISTS `AutoCloseDay`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `AutoCloseDay` (IN `closureDate` DATE)   BEGIN
    DECLARE total_rev DECIMAL(10,2);
    DECLARE total_pay DECIMAL(10,2);
    
    -- Calculate total revenue from invoices issued on that day
    SELECT COALESCE(SUM(gross_amount), 0) INTO total_rev
    FROM invoice
    WHERE DATE(issue_date) = closureDate;
    
    -- Calculate total payments received on that day
    SELECT COALESCE(SUM(amount), 0) INTO total_pay
    FROM payment
    WHERE DATE(date) = closureDate;
    
    -- Insert or update daily closure
    INSERT INTO daily_closure (date, total_revenue, total_payments)
    VALUES (closureDate, total_rev, total_pay)
    ON DUPLICATE KEY UPDATE 
        total_revenue = total_rev,
        total_payments = total_pay;
END$$

DROP PROCEDURE IF EXISTS `GetLoyaltyDiscount`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetLoyaltyDiscount` (IN `cardType` VARCHAR(20), OUT `discount` DECIMAL(5,2))   BEGIN
    CASE cardType
        WHEN 'Base' THEN SET discount = 0.00;
        WHEN 'Silver' THEN SET discount = 5.00;
        WHEN 'Gold' THEN SET discount = 10.00;
        WHEN 'Platinum' THEN SET discount = 15.00;
        WHEN 'Exclusive' THEN SET discount = 20.00;
        ELSE SET discount = 0.00;
    END CASE;
END$$

DROP PROCEDURE IF EXISTS `sp_calculate_booking_total`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_calculate_booking_total` (IN `p_booking_id` INT, OUT `p_net_total` DECIMAL(10,2), OUT `p_vat_total` DECIMAL(10,2), OUT `p_gross_total` DECIMAL(10,2))   BEGIN
    DECLARE v_nights INT;
    DECLARE v_adult_count INT;
    DECLARE v_child_count INT;
    DECLARE v_breakfast_included BOOLEAN;
    DECLARE v_room_type_id INT;
    DECLARE v_company_id INT;
    DECLARE v_guest_id INT;
    DECLARE v_vat_rate DECIMAL(5,2);
    DECLARE v_discount_rate DECIMAL(5,2);
    DECLARE v_loyalty_discount DECIMAL(5,2);
    DECLARE v_loyalty_card_type VARCHAR(20);
    DECLARE v_current_date DATE;
    DECLARE v_end_date DATE;
    DECLARE daily_price DECIMAL(10,2);
    DECLARE daily_net DECIMAL(10,2);
    
    SET p_net_total = 0;
    SET v_discount_rate = 0;
    SET v_loyalty_discount = 0;
    
    -- Get booking details
    SELECT 
        DATEDIFF(check_out, check_in),
        adult_count,
        child_count,
        breakfast_included,
        company_id,
        guest_id,
        r.room_type_id,
        DATE(check_in),
        DATE(check_out)
    INTO 
        v_nights,
        v_adult_count,
        v_child_count,
        v_breakfast_included,
        v_company_id,
        v_guest_id,
        v_room_type_id,
        v_current_date,
        v_end_date
    FROM booking b
    JOIN room r ON b.room_id = r.id
    WHERE b.id = p_booking_id;
    
    -- Get VAT rate
    IF v_company_id IS NOT NULL THEN
        SELECT vat_rate, discount_rate INTO v_vat_rate, v_discount_rate
        FROM company WHERE id = v_company_id;
    ELSE
        SET v_vat_rate = 10.00; -- Default VAT rate
    END IF;
    
    -- Get loyalty discount
    SELECT loyalty_card_type INTO v_loyalty_card_type
    FROM guest WHERE id = v_guest_id;
    
    CALL GetLoyaltyDiscount(v_loyalty_card_type, v_loyalty_discount);
    
    -- Calculate daily prices
    WHILE v_current_date < v_end_date DO
        -- Get price for this date or use base price
        SELECT COALESCE(
            (SELECT base_price + 
                (CASE WHEN v_adult_count > 2 THEN (v_adult_count - 2) * additional_adult_price ELSE 0 END) +
                (v_child_count * additional_child_price) +
                (CASE WHEN v_breakfast_included THEN 
                    (v_adult_count * breakfast_adult_price) + (v_child_count * breakfast_child_price)
                ELSE 0 END)
            FROM price_rule 
            WHERE date = v_current_date AND room_type_id = v_room_type_id),
            (SELECT base_price FROM room_type WHERE id = v_room_type_id)
        ) INTO daily_price;
        
        SET p_net_total = p_net_total + daily_price;
        SET v_current_date = DATE_ADD(v_current_date, INTERVAL 1 DAY);
    END WHILE;
    
    -- Apply discounts
    SET daily_net = p_net_total * (100 - v_discount_rate - v_loyalty_discount) / 100;
    SET p_net_total = daily_net;
    
    -- Calculate VAT and gross
    SET p_vat_total = p_net_total * v_vat_rate / 100;
    SET p_gross_total = p_net_total + p_vat_total;
    
END$$

DROP PROCEDURE IF EXISTS `sp_generate_invoice`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_generate_invoice` (IN `p_booking_id` INT, OUT `p_invoice_id` INT)   BEGIN
    DECLARE v_net DECIMAL(10,2);
    DECLARE v_vat DECIMAL(10,2);
    DECLARE v_gross DECIMAL(10,2);
    DECLARE v_guest_id INT;
    DECLARE v_company_id INT;
    
    -- Get booking details
    SELECT guest_id, company_id INTO v_guest_id, v_company_id
    FROM booking WHERE id = p_booking_id;
    
    -- Calculate totals
    CALL sp_calculate_booking_total(p_booking_id, v_net, v_vat, v_gross);
    
    -- Create invoice
    INSERT INTO invoice (
        net_amount,
        vat_amount,
        gross_amount,
        payment_status,
        issue_date,
        booking_id,
        guest_id,
        company_id
    ) VALUES (
        v_net,
        v_vat,
        v_gross,
        'Unpaid',
        NOW(),
        p_booking_id,
        v_guest_id,
        v_company_id
    );
    
    SET p_invoice_id = LAST_INSERT_ID();
    
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Struttura della tabella `address`
--

DROP TABLE IF EXISTS `address`;
CREATE TABLE `address` (
  `id` int NOT NULL,
  `street` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `address`
--

INSERT INTO `address` (`id`, `street`, `city`, `postal_code`, `country`, `created_at`) VALUES
(1, 'Hotel Street 1', 'Nürnberg', '90402', 'Germany', '2026-01-15 14:42:59'),
(2, '', '', '', 'Italia', '2026-01-15 15:33:32'),
(3, NULL, NULL, NULL, NULL, '2026-01-15 15:33:32'),
(4, NULL, NULL, NULL, NULL, '2026-01-15 15:33:32');

-- --------------------------------------------------------

--
-- Struttura della tabella `app_settings`
--

DROP TABLE IF EXISTS `app_settings`;
CREATE TABLE `app_settings` (
  `setting_key` varchar(255) NOT NULL,
  `setting_value` varchar(1000) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `app_settings`
--

INSERT INTO `app_settings` (`setting_key`, `setting_value`, `updated_at`) VALUES
('app.language', 'en', '2026-01-18 11:36:01');

-- --------------------------------------------------------

--
-- Struttura della tabella `booking`
--

DROP TABLE IF EXISTS `booking`;
CREATE TABLE `booking` (
  `id` int NOT NULL,
  `check_in` datetime NOT NULL,
  `check_out` datetime NOT NULL,
  `status` enum('Pending','CheckedIn','CheckedOut','Canceled') DEFAULT 'Pending',
  `internal_booking_number` varchar(50) NOT NULL,
  `external_booking_number` varchar(50) DEFAULT NULL,
  `notes` text,
  `adult_count` int NOT NULL DEFAULT '1',
  `child_count` int NOT NULL DEFAULT '0',
  `breakfast_included` tinyint(1) DEFAULT '0',
  `breakfast_count` int NOT NULL DEFAULT '0',
  `room_id` int NOT NULL,
  `guest_id` int NOT NULL,
  `company_id` int DEFAULT NULL,
  `external_service_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `booking`
--

INSERT INTO `booking` (`id`, `check_in`, `check_out`, `status`, `internal_booking_number`, `external_booking_number`, `notes`, `adult_count`, `child_count`, `breakfast_included`, `breakfast_count`, `room_id`, `guest_id`, `company_id`, `external_service_id`, `created_at`, `updated_at`) VALUES
(1, '2026-01-18 14:00:00', '2026-01-20 10:00:00', 'Pending', 'BK-20260115-0001', NULL, '', 2, 0, 0, 0, 1, 1, NULL, NULL, '2026-01-15 14:45:49', '2026-01-15 14:45:49'),
(5, '2026-01-15 14:00:00', '2026-01-16 10:00:00', 'Canceled', 'BK-20260116', NULL, '', 2, 0, 1, 2, 1, 1, NULL, NULL, '2026-01-15 14:51:15', '2026-01-15 18:21:47'),
(6, '2026-01-15 14:00:00', '2026-01-16 10:00:00', 'CheckedOut', 'BK-20260117', NULL, '', 2, 0, 0, 0, 2, 2, NULL, NULL, '2026-01-15 15:32:46', '2026-01-15 16:27:37'),
(7, '2026-01-16 14:00:00', '2026-01-17 10:00:00', 'Pending', 'BK-20260118', NULL, '', 1, 0, 0, 0, 1, 3, 1, NULL, '2026-01-15 15:40:28', '2026-01-15 15:40:28'),
(8, '2026-01-15 14:00:00', '2026-01-16 10:00:00', 'Canceled', 'BK-20260119', NULL, '', 1, 0, 0, 0, 3, 3, 1, NULL, '2026-01-15 16:02:11', '2026-01-15 16:18:31'),
(9, '2026-01-15 14:00:00', '2026-01-16 10:00:00', 'CheckedIn', 'BK-20260120', NULL, '', 1, 0, 0, 0, 3, 3, NULL, NULL, '2026-01-15 17:44:21', '2026-01-15 17:44:34'),
(10, '2026-01-15 14:00:00', '2026-01-16 10:00:00', 'CheckedIn', 'BK-20260121', NULL, '', 1, 0, 0, 0, 1, 1, NULL, NULL, '2026-01-15 18:22:25', '2026-01-15 18:22:37'),
(11, '2026-01-17 14:00:00', '2026-01-18 10:00:00', 'CheckedIn', 'BK-20260122', NULL, '', 1, 0, 0, 0, 2, 2, NULL, NULL, '2026-01-16 23:12:00', '2026-01-16 23:13:56');

--
-- Trigger `booking`
--
DROP TRIGGER IF EXISTS `trg_booking_checkin`;
DELIMITER $$
CREATE TRIGGER `trg_booking_checkin` AFTER UPDATE ON `booking` FOR EACH ROW BEGIN
    IF NEW.status = 'CheckedIn' AND OLD.status != 'CheckedIn' THEN
        UPDATE room SET status = 'Stay' WHERE id = NEW.room_id;
    END IF;
END
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `trg_booking_checkout`;
DELIMITER $$
CREATE TRIGGER `trg_booking_checkout` AFTER UPDATE ON `booking` FOR EACH ROW BEGIN
    IF NEW.status = 'CheckedOut' AND OLD.status != 'CheckedOut' THEN
        UPDATE room SET status = 'Dirty' WHERE id = NEW.room_id;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struttura della tabella `breakfast_detail`
--

DROP TABLE IF EXISTS `breakfast_detail`;
CREATE TABLE `breakfast_detail` (
  `id` int NOT NULL,
  `booking_id` int NOT NULL,
  `date` date NOT NULL,
  `adults` int NOT NULL DEFAULT '0',
  `children` int NOT NULL DEFAULT '0',
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `company`
--

DROP TABLE IF EXISTS `company`;
CREATE TABLE `company` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `legal_address_id` int DEFAULT NULL,
  `billing_address_id` int DEFAULT NULL,
  `vat_number` varchar(50) DEFAULT NULL,
  `vat_rate` decimal(5,2) NOT NULL,
  `discount_rate` decimal(5,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `company`
--

INSERT INTO `company` (`id`, `name`, `legal_address_id`, `billing_address_id`, `vat_number`, `vat_rate`, `discount_rate`, `created_at`, `updated_at`) VALUES
(1, 'Company Example', NULL, NULL, '2892983289', 22.00, 100.00, '2026-01-15 15:33:32', '2026-01-18 11:31:45');

-- --------------------------------------------------------

--
-- Struttura della tabella `daily_closure`
--

DROP TABLE IF EXISTS `daily_closure`;
CREATE TABLE `daily_closure` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `total_revenue` decimal(10,2) DEFAULT '0.00',
  `total_payments` decimal(10,2) DEFAULT '0.00',
  `notes` text,
  `closed_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `external_service`
--

DROP TABLE IF EXISTS `external_service`;
CREATE TABLE `external_service` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `api_key` varchar(255) DEFAULT NULL,
  `api_id` varchar(255) DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `endpoint` varchar(255) DEFAULT NULL,
  `data_format` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `external_service_import`
--

DROP TABLE IF EXISTS `external_service_import`;
CREATE TABLE `external_service_import` (
  `id` int NOT NULL,
  `external_service_id` int NOT NULL,
  `import_date` datetime NOT NULL,
  `total_bookings` int DEFAULT '0',
  `successful_imports` int DEFAULT '0',
  `failed_imports` int DEFAULT '0',
  `import_log` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `guest`
--

DROP TABLE IF EXISTS `guest`;
CREATE TABLE `guest` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `surname` varchar(100) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `loyalty_card_number` varchar(50) DEFAULT NULL,
  `loyalty_card_type` enum('Base','Silver','Gold','Platinum','Exclusive') DEFAULT 'Base',
  `address_id` int DEFAULT NULL,
  `company_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `guest`
--

INSERT INTO `guest` (`id`, `name`, `surname`, `email`, `loyalty_card_number`, `loyalty_card_type`, `address_id`, `company_id`, `created_at`, `updated_at`) VALUES
(1, 'Mario', 'Rossi', NULL, NULL, 'Base', NULL, NULL, '2026-01-15 14:45:02', '2026-01-18 11:31:00'),
(2, 'Rhysand', 'Rhys', NULL, NULL, 'Base', NULL, NULL, '2026-01-15 15:30:22', '2026-01-18 11:30:42'),
(3, 'Company', 'Employed', NULL, NULL, 'Base', NULL, 1, '2026-01-15 15:33:52', '2026-01-18 11:29:45');

-- --------------------------------------------------------

--
-- Struttura della tabella `hotel_settings`
--

DROP TABLE IF EXISTS `hotel_settings`;
CREATE TABLE `hotel_settings` (
  `id` int NOT NULL,
  `app_name` varchar(255) NOT NULL,
  `logo` longblob,
  `background` longblob,
  `hotel_address_id` int DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `iban` varchar(50) DEFAULT NULL,
  `bic` varchar(20) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `hotel_settings`
--

INSERT INTO `hotel_settings` (`id`, `app_name`, `logo`, `background`, `hotel_address_id`, `bank_name`, `iban`, `bic`, `updated_at`) VALUES
(1, 'Hotel Booking System', 0x89504e470d0a1a0a0000000d494844520000012c0000005d08060000001f745ba5000000017352474200aece1ce90000000467414d410000b18f0bfc6105000000097048597300000ec300000ec301c76fa8640000001974455874536f667477617265005061696e742e4e455420352e312e31318a0816ce000000b86558496649492a000800000005001a010500010000004a0000001b010500010000005200000028010300010000000200000031010200110000005a00000069870400010000006c00000000000000600000000100000060000000010000005061696e742e4e455420352e312e31310000030000900700040000003032333001a00300010000000100000005a004000100000096000000000000000200010002000400000052393800020007000400000030313030000000000635d473b28f723b00001d5b49444154785eed9d79781cc5b5f6df53ad916c636cc710b64030e482c1335d2333b66548f2a184182e8b8d65903109ce07840f02c461092161f9128710e0b26fc98510b2c0e5922b63cb66314b5804016cd912d2746b6cc412c038040278032fd24cf7b97f4cb7d22a8da4d93496acfa3d4f3fea79ab6a4653dd75a6aafad42940a3d168341a8d46a3d168341a8d46a319dc902a6806172df595e3ca8dd0979c148d3180912e63240080a8d330dc0e07625308659f18a1319f1e72c2931d6a798d6657421bac41022f84586b564d7305a61370840b9a4ce0090046ab797b81017c08f03b80789318160958a9b2b26679d2cb1bd5cc838144fdd4635c185f57f520a3378db8e1a0b31a76a8ba6678a20dd64ea4aeaed69854fefe09c43c9781e301eca1e62902cca08480fb57029ee1e4a867c3731b3e5733959aa6bad8d811a1b276007bab694198c457cdd92b5e5575cdf0441bac9dc09bcbabc6ecd8410b88f83c0007a8e9034c27032f11531da5687178ee8a0d6a865290a8afba9d818b543d0397446a1a6f5745cdf0441bac1292a80b9773f96e1782e94a007baae93b8124c04f9110bf4b741cf0c4dcb98b1c35c3409078746a981dd10aa04c4dcbc0c3919ac66faba266782254413330b42d9916e5b2d1abc1746b8ec68a01bc4ce085043a41383834898e2f7c3c6e64c819b57d74aa4cec4f861b61e69900ae05f04cda10654508a099ecf2b249a175ebd4c4818253e2ae2c8d15009ea62a9ae18bee61958044fdf4050cbe1940b99ad6074906dfc32edf2e4f59fd3735b12fec65557b83f97bc4f40300fbaae9bd11a9691cf0fbc15e3afd3462feb3aaf785c1bce7e173567daaea9ae1c780dfa0c399baba5a6352e8fddb01fe819ad60fad8e70e6454f6e6a571372a1a5be725c392aee62e00c352d13036db0e24fcbdd8c6d235f07b0bf9ad617c4e2f8f09c154fa9ba66f8a1878403042f8498145af760eec68a1eafa8183fbd50630500936b5a37856b1ae78391e3ff303018db475e9dabb102009053a54a9ae189365803c49acae9bf0670baaaf74303253f3ba5d80ea091398dbf26e04a552f256b1ea93a048c4b553d1b5c909ec7d200da600d0c767dd545ccfc7d55ef878f58605e786ea2534d2806e19ac6eb017e4cd54b856be08e1ce7f0ba10e0a9aaa6199e68835564ec65d3a61070a3aaf70bf34fcc931b3f52e562c2c4170228b9d36862d9f459483bc6e60583be187f74da41aaae197e688355449aee8d85c8a50772ed4930a82d5cb3ea01552f36e6ecd5ef13e326551f48def943f50876f93655cf15e10a3d2cd46883554c46ec6dfc00c0e1aade1f02b88508acea03410ac63d000664d899896d63b75f0ee06055cf1572a127de35da60158ba6bad85862fab9aa67c1d6ed65c93a551c28a2735efd270125f9bc358b8f3a10849faa7a5e08ed40aad106ab688c0c959dc3c05855ef0f021e9f32b3799baa0f242ef0a0aa0d044cee6d0c2f1c4e97c60f055f670b318e78e185ea2cbde335bb2ada601581baba5a838105aa9e1d547287c8d19b46be0460408da4bda46a0613d72872eb8872ba206d33738381917b6dda1a5175cdf0421bac2230a962ddff0170a0aa6783001a546da0f1e24bbda8eac5a2e9de588804ee5475622c38e484c62d005e57d3b2434fbc0f77b4c12a068c5354291b08fcf1e1352bdf55f592c07c0503f383879a255f2abe685c0cc6618afc70784ee3cb480f839b95b42cd10ea4c39d015d3b365c68abaf5a975f5c2b7a2e52b3f25baa3a9459b338b6af2bcada01ec1e90b7a6cac4c4ca992bfe0e00f692e93f24e23b02e959c1a036b366a5a9ea9ae183ee6115487c71d5fef9192b00c05a5518ea3886719362acc0c4d7f9c60a0020a829989e2d049e94a8abce3664b46617441bac023144fefe41cc6ec962509582c492aaaf11d377baabfcf688f23d6e092a9f75a285807c82050aa7ac23a68a9ae18336580542c493552d6b84d8650c565d5dadc184bb559d84b8545dcc7dd4dc15db5d505ebd4b82a3e7b18631da6015880b4c50b56c11ec7ca26a439570e8bdf3014415f9e9f0c92b1f5534203dbccb7358a827de8733da60150881f23658e41a8372fbad5c697f2cb62783ae51e4a4239cde379960e465b040da600d67b4c12a14e67d54295b1c2136abda50249934ae07f085a0c6c09d7d0521a43c27de01fe72a26e6ade75ae19da68835530344a55b28692255b843c50d8cba64d01d1d98afcd1880aa83dae6e8cda38220e20a5ea595161e85ed630451bac0221a000832586b4c16206914bbf56ef2302fdd4f368ef15cfdb3ea1ea59c1ae3658c3146db00a848190aa654bb2a33ce735758389b6a5d3ce06a01a8fc649b357fe49d13242c87358c87a1e6bb8a20d56e1ec50856c19616c1bb2d1075aea2bc709e07a4566b8ee826c637bb9792ed161602ab35ea5311cd117bd40124baad633e14baa9e0d4cee97cdd9abdf57f55c595b3f7d82037e47d5f38180e6704de3145557b1eba7dd49a06e112a98f107734ea33a9fd52b6d8ba74e8510ab543d1b1ce11cd6d7a4be66d744f7b00a84053e53b56c2973a95baca8a182b5f44853802e50e42d307085a2f50939dbe2f9463f15ae9e781f8e68835520cc58af6ad9e292314ed58602063b773160043562fa45ae9b6884e7263a196853f56cd00ea4c3136db00a8498f30e0fe3c21d72062bb174dab71974743791f0faf68f937775d3b28428bf792c40874c1e8e68835520047a5bd572606f55c8878d49fa88581c9fe900f0a69a3f5f1275d5a399a9c7ae3bccb868ca79cd4955cf06cad7e31d1c4dd48573da9d4833f4d193ee0592a89f7a0c433cabead9c0c45799b3575da7eac524515fd5c440d6110efa9a746fab9ffe1f005faec86f08f04f142d6b5c1213c17c83aa6785eb4e8b9cb27ab52a6b765db4c12a903797578de9e8c0c63c7babbf8dd4349ea78ac5a458066bed9269873a4476ae7b2e0e24045e10ae59d523428466d7259f46a60970c8098d5b186855f5ac20845569b0e210dd39988c551a3df13edcd006ab18302d51a56c204664283840da4ba7d500384ed50701da600d33b4c12a02ecd26255cb0606c6ae595695f34ed1a5e4d5ba234712d3adaa3e1860e0d0a6ba58ce7b416a862e83fed77da8d0565ff51280afab7a7f30f3f9e69c55f7a87ab128740ecbae9fbe90c0ea8ed6cf476a1a8f51b4bcb1164f3d580891d7d356413463d2ec95793df4d00c3d740fab4830f16daa960d42d049aa3658585b3f7d02518f27809d8e70542ff78290a7acfe1b80bca2af3a6efe31f535430f6db08a44a475d53270eee152983163b00e6b1cf0ed608c086ac474f380ace1a37c43266b07d2e1843658458216c225727b0f09dc3be515a1b233557167d3b674da71004e56e47737a7e85a452b0e4cf9f953093df13e9cd006ab88846b563f07a245aade1f045ef0c20bd58326d44ca22e5c0ea61e5bcd33f382a3e6aed8aeea4581f234588c7deca553f3dd175233c4d006abc8b86565e70194e3f65df4953d37ee28eabc502170f9ee9700385491979973563dae68458389f30a330300c442f7b28609da60151979d2cb1b5d76e7e51a3685887f692d9e7ab0aa971a2684c07cb5226fa3b2d40f15ada878911ef28c0da61d48870bda600d0072ceaa15cc747a8ebb1b8f11821e797379d51835a19410637f00ddb78327ba263cb339c75e635ee4352c24b8fa49e130411bac01c29cb37209139f9d9bd1a2c91d9d58be76c9b43dd49452c1c078455ab3e3a364491c4789f333580c8af1427d2f0f07f4451e4022b3573d00162701394425657cd5216a6a5b56f50d352917d6d64f9fd0563ffd21068e50d372c1657141bea1637227ef79acd16be59449aaa8d9f5d09eee2560cd92291187ca1e2670444deb1b7a9c99ef8c588dcfd142f4bbc34ed3bdb150c5178de348d077c05c0350859a271708b0413df71774993e316b5636a87a2e34d5c5c68e2c2f9b11d45c176388707f50cb1602ee00e1e5a026989a0eaf5999778045cde0431bac12f1e6f2e32b3a3a365e43e01fa9e185b3600331bdc8c46d0c7e0f243e17aeebb2106389792c130e02f36480a20076530b171b267ec89cbdea0c55cf8535f5d366bba07a552f267ad9ceae8736582526be6cca44c3357e05e014356da8c0841f9bb31b6f56f55ce8658d62510995a5be387166735e4b7e3483133d875562a22737b5476a1a4f65812811dd93d3fc56c17007802701fc564dc90503945ffcaf0004ae54b562428cbf6b63b5eba10dd64ec23cb9d10acf5e79be336afbbec43c178c0708fcb19aaf403e03f057106e10443376db346a5ca4a6f104306f5433e68261240b36580006d46041e419545133a8d143c241865d7fd45704a78e804094591c04f00100be44e0dd193492809148bb1f7478cea99b017cec1def03fc36406f3bc26993b39adec87617668d46a3d168341a8d46a3d168341a8d46a3d168341a8d46a3d168341a8d469337da0f2b40656565b5ebba2f2872ad65598f28da2e8fae0bcd60a487c19252de0ea0b7cd14da2dcb3a2c2898a6791811ad0d6a4188e8ebf178bcdb2afac14a2412d9db308c1948c72f7fd093736aa4fdd45f906d44f40133bf0ae037966535aa197626c5a80ba4ebe320007f61e60ed7758f4924121faa79861252cafd99f95c229ae185911ee339f0fe9399df20a226667e79f4e8d10d2b560c50fcfb614c0f83659a664c08713833ef0be0464f7e8088fec2cc9b2dcb7a2c98bfaaaa6acc8e1d3b66217d635f05e03000eb89e80a0010423cddd2d252b4252795959595aeebb620fd7987dbb6fdba9aa71848297d0ff19c1a695ff5e7e761e6dd014800f3008c4b3baee312cbb2eef8d73b0d1ef2ad0ba4ebe34222ba1be9ef7d866ddb0fa979860ad168f43466bedf8b88d10ce06900ebbd7674308059000ef1b27f6a59d69eca5b949c52b59752d1c360f9047b4eccbcc0b6edbbd53c2a52ca060047034858969563eca7ec28d50528a49122cbfaf37a1f2d00c6024831f344dbb6ffa6e6dbd914521793274fdecf719c4700743a8e332791486c50f30c05c2e170d4308c26006544f4fd783c7eaf9aa7b6b6d6686f6fbfc5eb616fb52cab7ba8e99d40a9da4ba9d08b9f77229665bd03e077decb32229aa96419f2b4b4b47c6059d6519665550f5563050086615c08a00c406b266305008b162d72c68f1f7f198077d4344d71d0066b2743446f065e7e2970ae195cf82386f714bd1b0d0d0d29225aaeea9ae2b0d38684a6699a002e26a26f00d897993b89e84d665e3a6ad4a83b1b1b1bb704f3f7f2d44ae516cbb22e0b0ad1687432335f02a01ac0de00b6026807b038140afda6b9b9795b30bf4f21c320e4507f52ca8500fc4076975b9675939205c8a3be540a29df5b5d48293f01d063c30c21c46400efbaaeab86b1f995655957237d3dc7f592fe3329e5026f62fb602f44ce73cc7c553fc36592527e0fc0ff031006e002789b88fe27954add6a18469db293f57b96654d08bcee936834fa0a331f45446fc5e3f143bd79c7dea0dada5ab168d122070062b1d89ec96432e33cae10e2a0d6d6d67791aecfcb00a8d7ff7ecbb2cef15f4829e711d1d9cc3cd99bfffc1cc0eb009e320c63514b4bcb1a94a8bdf4750da3d1e8c5cc7c1e800300ac03f0e0b66ddb6e7eebadb73a90fe9cb301fc90990f05b085889e4ca55257f4f75066a7f4b0a4949711512b119d06e061007389e8fbde64fd2fb76fdfbe361a8d4e0e9649a5526b89683e80ab02f2e54434df3f00fc77200da6695ececccd006611d17d42883944749177116e4a2693adde3cd24e61c284092398b9d67bd9e9baee12250b90677d0529b47c1f7c1f80ffa060b97f1d1cc779cf308cad81ebb25e2907d77593009ef38eadbe2ea5fc0380eb88683311ad07b027807944f44a2c16cb38891d8bc542a6692e06701f8029de64f82d44f40a335f6418c673002a90eed1be4a44f399f962f57dfa82995bbdbfff669ae62ffafab107c0beb10280cd9b377fe6d5c51fbb32302f20a2f9aeeb761932d7759ff0feb767900e1f746660ca00a669de0fe061d775c711d1d54454c3cc9702d80860a1e33809d334bf8512b5973eaee1ef5dd7fd39117de2853d9a08e0dadd76dbedcf5efa8dccfc1b66deeedd1b7b31f3998661344c98306184ff3e99e8b5d2b3ed2104c9a68725a5fc2e803f01e814427cadb5b5b5dbd64e52ca9b005c06e023c7712a558b9bed2462341a9dcfcc0f00e810424c6f6d6d0d06742329e543004e07d01a0a85a6353777df19a6b75e45b628f5f7d3f2f2f2aecd151cc719edbaae0470a9575f1f0a21ce696d6d7da2db9b14a1be0a2defe5c958179148e42821c472007f098542df56ebd0474ad9e6f57aba7a5899d28928cecc9f3a8e53ebcf7745a3d1e398f931002166bec6b6ed1e61954dd3bc8688fe3f8014809996653de5a779bd80e7bd808144440fc5e3f19ce3d14b2923005e031042fa9aae21a27b8968713c1effbb9a3f13e170781fc330d679dfe552dbb66f53f3545757976dd8b0e13d667edeb6edf9be6e9ae6d144d40060dd962d5b26befbeebb3b82e5a494ffe9fd801caf7cff52b597e035fc7b4747c7bcf6f6f6cfbcb460cff16a00a71a8671624b4bcb07487f760d332ff6ae4fc6071a3e59f5b088e82e2925f777788daf5762b1d82800fe1e777f521b0f008442a19f03d800606fc3307aecd8920db1586c1433df8af4fffe3ba5f2e175e72ff7860d95a9546a9e925e5488e8866432f9b17fb8aefb0e806500aa00dce738cee44cc6aad0fa2ab47c5f545656560b219e26a2c7274e9c384fbd81f381990f731ce73bc1c9f9783cfe3480e5480f9fbed5ad0080c30e3b6c0f22fa31d2f5fc5fc1c60a00adadad9bbcde64af3fced96059561b11cd63e62d487fd624007730f37a29658b94f23a29e5f4be3e2791487cc8ccf548973f3f53de0d1b36cc06b01f80df047522faaa77fa966aac904ebf1b804344fdeeaea452ccf6c2cc878642a1ffeb1b2ba4ebeee6402ffb5a663ec73756485fe37a667ed12bdf6d272595ac0c163337785dfffe8e3e7f6992c9e4c9fe9c877fe154bc31f2d3decb33c2e170b992a55f92c9e42c6f28d1ebe75896b51e4002e93ca7abe9c58488ee66e619fe01e078663e8b88160338db308cb74cd3bc5abd1e85d657a1e57b231a8d1ee7baee7200ff138fc7bf1b1cfe144843a61e9ee7fa01663e504da8a8a83819c008a4eb39634f381e8faf4a47632d8c783cbec475dd895e6fe1a3405225802b00ac8846a36f7873693d8c91876f880e8946a33d1a27335f08a0d5b6ed154ad226efef51a6691ea9a4211e8f272ccb2a8bc7e3cfa869fd51e4f6d2d0dc9c31967e9bf7f71ddbb69b95341051dc3bed735e312b830560b1655917f77700784b2d1884888ef2cf5dd74d744fed869f36b2acac2ce7d8dfcc1cfc9c0f62b1d89e990e00be951fd0adce5dd76db76dfb59ffb02ceb29dbb6ff188fc7cf60e699004612d12fa5947705cb155a5f8596cf84947216332f437aabb285deaf6eb1c8385c2122bfc7d5630b33669ee29f279349bb7b6a37de50857c4824121f5a9675b96559fb0921be06e07ae05ff1e399f9df00fc2e1a8d2ea9adadedb19d9b6ddb2ffa8d97992f08a6452291c389a89a99bbf5ae90ee09d77be1b04710d1cbd168b45e4a79eac489137757f3e64a91db4bc67af67ba659a4f7b8c641b23558458199f7f1cf53a994fa742148d7902058265b88685fff5c08b126381c0b1e008ef3b28def6fb26fa0b06dfb497fc803e07cd334bb963e155a5f8596cfc01c008f78f74d3911fdbe8f9e443e744ddc2af8c3cd4c9fb557e0bc2f3fafcf55a140dcd6d6d6572ccbbad2b2acc99ea7fbf5fe7760e6d96fbcf146378314e03fbdbf2785c3e12ffba2e7ebb59988ba4d8623dd13fe87e338477bbd4dc1ccb3012caaa8a8f8d434cda7a594a7673290d950e4f692b19e89c89f07ed2dddffe1cb748dbb28a9c1ca16660efe5f7d3d3eee17229a191c8ef576ecb1c71ec51ad6e40c33fb6b2d09408f799afe28b4be72287f3a115dcbcce7225d6e86699a17aa990aa0afcfee97542ad5e7cd3e905896f58e6559570a21be01c0bf9732cef57474743ce8b96b1886619c87f484fc68d775e703f8936559190d772291885b967584ebba5ff58cde47004244742c80ff6e6f6f6f8c44227babe57261b0b797921a2c66fe877f3e6ad4a8f1dd53bbf105ff440891694ea34f829f934aa59a82c3b1de8e624c1ae78b106273e0bcab5e0aadaf42cbab30f30df178fc1adbb6ff086009d237f88d52ca896ade12d23597d4cf772c68994c656565b5699a67aaba8af760e325a4ebeb00351d00bc09697f41f939e170b8dc308cf944348699fdde57afb4b5b5bd6a59d6059665edc7cc3302eb54634288db95ecfd3294da4b490d1611bdea9f337346b707a4f385bdd36d8661a84f2cfa4508f18a7f5e56567678f7d47f71e491478e94529e639a66d0a1b0e4b8aedbe55fe4baeea7fe79a1f55568791522ea9a2c0d8542e701f810e96dc7feabbababaac7beed2c0cc5d4f3e1dc791dd53bb71a82ae482e338f388e89e582c1652d332f04fef6fd70f910a11f9f3547b09214e05703e80e77b733b0887c35f8e4422eaf7736ddb7e361e8f1f4b444b3deddf953cfd3294da4b490d5628147a14c0274837ccd96a3afef528fe38a46fc607554b4e449dfeb910a26bcc1e8d466ba2d1e8dd52cafd478d1af5a8e7b0066fde25235bb76ead05709f10a24f778c12708c7f621846d7cd53687d155abe2f9a9b9b3f61e6ef792fa76cd8b0a1877f55895806c00fe372aa9206a4ef8d699ec775a1542493c9fe0c82f09c5701a0d79041f1783ce1f7c488e81600a6eaca10c4308c1f0a215eee638ee779ef6f3783baabb597921a2cef11fa8fbc97dfadacac9caa64413299fc853744f9c875dd856afab66ddbdef7e73a98b96bbccecc6731f3058ee36c5ab162c5766f790198f95ccf3fa61b52cafd015ccfcc5b7c1f949d81699a671151b5f7f2d9a00f4ca1f55568f9feb06d7b3933fb4e7e57657aff81c6b6ed8d00fec37bf91dd3344f08a65756568ef3865941378442b83b1a8d66ecadd5d6d61a52ca1b017c054092887a38860609f4b2f601f0c1f8f1e397295954768f46a367a922d2f7b9ef22e1bba800bb607be961adfb8ae754ac785852ca1f03b8c1fb65bc03c04a00bb11d169ded38f0f88e8a4783cde122ce723a57cd2ebfabec4ccb7794e7cd710d19f835ecca6695e4244377b01d6ee25a217bdef3cd97ba45c4144a778ce89bd05adbb93885633f31acbb25ef3dfbb37faaa3f3f8febba6542887dbc9bec9bf0866f1d1d1db35e7ffdf5ae21a14f11ea2be7f2b1586c542a959a830c75e1ba6e936ddbaf4b29bf49448730f31dded2977622ba1640675959597d2a953acd2b7f3d80fd012c23a24798f903cbb29e8f46a373019467485f6359d66b9e619806e09bcc7c9617f4f03ca47b280ff90dd1f30e7fd8eb61b9001e63668b88f6f47a0c7ff6fc7b4e2ec0d3fd4a00d778ee1c1d009e60e64622fad47b627a0833cf02f01566de228438331e8f67f469f289c562a1cececef7bca7740b2dcbfa859ac7474a799de7eb95f296d43ccfcc1f0b21f60130cfbb97fee6ba6e755b5b5b379fb3816a2f48f7d4fabc86a6691e2d8438c0f32f9bceccab85107712d1fad6d6d686cacaca4a668eb8ae3bc75b6af40f21c4e5003ae3f1785dd797f0e861b0fa899859b488a39148441a867131337f03c0be5e25bdc9ccf5592cc6dd8b886e65e663bd05a0eb012c1b3972e4cfd572de928a8b3dc3b09f7793bf03e019c7716e4d2412ebfcbcfd2c18edb1503413fdd49f8fe33dde7d1f400b332fb66dfb51bf0166a290fa421ee5bd5fd4de9c2d2fb12ceb7629e5538147dd41360b2126645818ebf3b46559ff2ea5dce4c50253b9c5b2accb4cd3fc011175f34df3193f7e7ca8a1a1211590484a79368073018499d921a2b5cc7c8f6ddb7f344df371223a11c07d96659d1b289735de0fda89cc7cb437843bd08b38ea78ebf9d602f88bebbabf6f6b6bcbaa4727a5fc2d80b30cc33830e8fd9d0121a53c9699670b21a6bbae7b10118d66e6cfbdf6b7cc719cbb1289440fb781816a2f5efe3eafa19472a9b2e81c48ff883d61dbf649d168f40666fe899a0e60b36559e35451a319164829574b29391a8dfe4c4ddb597843c87552ca456a9a2633259dc3d268068268343acd8ba09011d334bfe0f58810989cdee9b4b7b79fe83d0ce8d7954193461b2ccd9087992511fd4c9d70f721a25f79736c7fcd343d510aa2d1e8a152cacf03e15988887e92f639b5068d111decf498c3d268861a52ca73bc5858db98f97ecfff6c9317c1f574cf6d246118c6b1fdcc130d1881b9de1799f921efc9f0e9cc7ca2b73c4b930579ad3dd2680613071f7cf0dacecece26227289e848ef69e1f7bc70479f02b82d140a9dffda6baff5b5d6704039e0800342aeeb4e076012d12c6f11f38f2ccb5aace6d568341acd2ec0ff02d699a05d1ed7215c0000000049454e44ae426082, 0x3c7376672077696474683d2236353022206865696768743d223138302220786d6c6e733d22687474703a2f2f7777772e77332e6f72672f323030302f737667223e0d0a20203c7374796c653e0d0a2020202040696d706f72742075726c282768747470733a2f2f666f6e74732e676f6f676c65617069732e636f6d2f637373323f66616d696c793d506c6179666169722b446973706c61793a6974616c2c7767687440302c3630303b312c36303026616d703b646973706c61793d7377617027293b0d0a2020202040696d706f72742075726c282768747470733a2f2f666f6e74732e676f6f676c65617069732e636f6d2f637373323f66616d696c793d436f726d6f72616e742b476172616d6f6e643a6974616c2c7767687440302c3430303b312c34303026616d703b646973706c61793d7377617027293b0d0a0d0a202020202e672d6c6574746572207b0d0a202020202020666f6e742d66616d696c793a2027506c61796661697220446973706c6179272c2073657269663b0d0a202020202020666f6e742d7765696768743a203630303b0d0a202020202020666f6e742d7374796c653a206e6f726d616c3b0d0a202020202020666f6e742d73697a653a20373270783b0d0a20202020202066696c6c3a20234434414633373b0d0a202020207d0d0a0d0a202020202e612d6c6574746572207b0d0a202020202020666f6e742d66616d696c793a2027506c61796661697220446973706c6179272c2073657269663b0d0a202020202020666f6e742d7765696768743a203630303b0d0a202020202020666f6e742d7374796c653a206974616c69633b0d0a202020202020666f6e742d73697a653a20373270783b0d0a20202020202066696c6c3a20234434414633373b0d0a202020207d0d0a0d0a202020202e7375627469746c65207b0d0a202020202020666f6e742d66616d696c793a2027436f726d6f72616e7420476172616d6f6e64272c2073657269663b0d0a202020202020666f6e742d7765696768743a203430303b0d0a202020202020666f6e742d73697a653a20323670783b0d0a20202020202066696c6c3a20233245324532453b0d0a202020202020746578742d616e63686f723a206d6964646c653b0d0a202020207d0d0a20203c2f7374796c653e0d0a0d0a20203c212d2d2047727570706f2063656e747261746f206f72697a7a6f6e74616c6d656e7465202d2d3e0d0a20203c67207472616e73666f726d3d227472616e736c617465283332352c203930292220746578742d616e63686f723d226d6964646c65223e0d0a202020203c212d2d20506f73697a696f6e616d656e746f2072656c617469766f3a204720612073696e69737472612c20412073756269746f20646f706f202d2d3e0d0a202020203c7465787420783d222d34322220793d22302220636c6173733d22672d6c6574746572223e473c2f746578743e0d0a202020203c7465787420783d2231302220793d22302220636c6173733d22612d6c6574746572223e413c2f746578743e0d0a20203c2f673e0d0a0d0a20203c212d2d20536f74746f7469746f6c6f2063656e747261746f202d2d3e0d0a20203c7465787420783d223332352220793d223131382220636c6173733d227375627469746c65223e486f74656c20426f6f6b696e672053797374656d3c2f746578743e0d0a3c2f7376673e, 1, '', '', '', '2026-01-18 13:08:03');

-- --------------------------------------------------------

--
-- Struttura della tabella `invoice`
--

DROP TABLE IF EXISTS `invoice`;
CREATE TABLE `invoice` (
  `id` int NOT NULL,
  `net_amount` decimal(10,2) NOT NULL,
  `gross_amount` decimal(10,2) NOT NULL,
  `vat_amount` decimal(10,2) NOT NULL,
  `payment_status` enum('Unpaid','PartiallyPaid','Paid') DEFAULT 'Unpaid',
  `issue_date` datetime NOT NULL,
  `booking_id` int NOT NULL,
  `guest_id` int NOT NULL,
  `company_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `invoice`
--

INSERT INTO `invoice` (`id`, `net_amount`, `gross_amount`, `vat_amount`, `payment_status`, `issue_date`, `booking_id`, `guest_id`, `company_id`, `created_at`) VALUES
(1, 300.00, 330.00, 30.00, 'Paid', '2026-01-15 17:27:45', 6, 2, NULL, '2026-01-15 16:27:45'),
(2, 72.73, 80.00, 7.27, 'Paid', '2026-01-15 18:38:18', 5, 1, NULL, '2026-01-15 17:38:17'),
(3, 109.09, 120.00, 10.91, 'Unpaid', '2026-01-15 18:47:23', 9, 3, NULL, '2026-01-15 17:47:22'),
(4, 0.00, 0.00, 0.00, 'Unpaid', '2026-01-15 19:22:43', 10, 1, NULL, '2026-01-15 18:22:42'),
(5, 272.73, 300.00, 27.27, 'Unpaid', '2026-01-17 00:13:42', 11, 2, NULL, '2026-01-16 23:13:42');

-- --------------------------------------------------------

--
-- Struttura della tabella `invoice_detail`
--

DROP TABLE IF EXISTS `invoice_detail`;
CREATE TABLE `invoice_detail` (
  `id` int NOT NULL,
  `invoice_id` int NOT NULL,
  `description` varchar(255) NOT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT '1.00',
  `unit_price` decimal(10,2) NOT NULL,
  `vat_rate` decimal(5,2) NOT NULL,
  `net_amount` decimal(10,2) NOT NULL,
  `vat_amount` decimal(10,2) NOT NULL,
  `gross_amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `payment`
--

DROP TABLE IF EXISTS `payment`;
CREATE TABLE `payment` (
  `id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_type` enum('Cash','Card','BankTransfer','Other') NOT NULL,
  `date` datetime NOT NULL,
  `invoice_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Trigger `payment`
--
DROP TRIGGER IF EXISTS `trg_payment_insert`;
DELIMITER $$
CREATE TRIGGER `trg_payment_insert` AFTER INSERT ON `payment` FOR EACH ROW BEGIN
    DECLARE total_paid DECIMAL(10,2);
    DECLARE invoice_total DECIMAL(10,2);
    
    SELECT COALESCE(SUM(amount), 0) INTO total_paid
    FROM payment WHERE invoice_id = NEW.invoice_id;
    
    SELECT gross_amount INTO invoice_total
    FROM invoice WHERE id = NEW.invoice_id;
    
    IF total_paid >= invoice_total THEN
        UPDATE invoice SET payment_status = 'Paid' WHERE id = NEW.invoice_id;
    ELSEIF total_paid > 0 THEN
        UPDATE invoice SET payment_status = 'PartiallyPaid' WHERE id = NEW.invoice_id;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struttura della tabella `price_rule`
--

DROP TABLE IF EXISTS `price_rule`;
CREATE TABLE `price_rule` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `additional_adult_price` decimal(10,2) DEFAULT '0.00',
  `additional_child_price` decimal(10,2) DEFAULT '0.00',
  `breakfast_adult_price` decimal(10,2) DEFAULT '0.00',
  `breakfast_child_price` decimal(10,2) DEFAULT '0.00',
  `room_type_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `price_rule`
--

INSERT INTO `price_rule` (`id`, `date`, `base_price`, `additional_adult_price`, `additional_child_price`, `breakfast_adult_price`, `breakfast_child_price`, `room_type_id`, `created_at`) VALUES
(1, '2026-01-15', 300.00, 30.00, 10.00, 15.00, 15.00, 2, '2026-01-15 15:31:41'),
(2, '2026-01-16', 300.00, 30.00, 10.00, 15.00, 15.00, 2, '2026-01-15 15:31:41'),
(3, '2026-01-15', 0.00, 0.00, 0.00, 10.00, 10.00, 1, '2026-01-15 17:40:18'),
(4, '2026-01-16', 0.00, 0.00, 0.00, 10.00, 10.00, 1, '2026-01-15 17:40:18'),
(5, '2026-01-17', 0.00, 0.00, 0.00, 10.00, 10.00, 1, '2026-01-15 17:40:18');

-- --------------------------------------------------------

--
-- Struttura della tabella `role`
--

DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `role`
--

INSERT INTO `role` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'ADMIN', 'Administrator with full access', '2026-01-15 14:42:59'),
(2, 'MANAGER', 'Manager with most privileges', '2026-01-15 14:42:59'),
(3, 'RECEPTIONIST', 'Reception staff', '2026-01-15 14:42:59'),
(4, 'REVENUE', 'Revenue management', '2026-01-15 14:42:59'),
(5, 'ACCOUNTING', 'Accounting department', '2026-01-15 14:42:59'),
(6, 'HOUSEKEEPER', 'Housekeeping staff', '2026-01-15 14:42:59'),
(7, 'CARETAKER', 'Maintenance staff', '2026-01-15 14:42:59');

-- --------------------------------------------------------

--
-- Struttura della tabella `room`
--

DROP TABLE IF EXISTS `room`;
CREATE TABLE `room` (
  `id` int NOT NULL,
  `number` int NOT NULL,
  `floor` int NOT NULL,
  `description` text,
  `max_adults` int NOT NULL DEFAULT '2',
  `max_children` int NOT NULL DEFAULT '0',
  `child_age_limit` int NOT NULL DEFAULT '12',
  `status` enum('Maintenance','Clean','Stay','Departure','Dirty') DEFAULT 'Clean',
  `room_type_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `room`
--

INSERT INTO `room` (`id`, `number`, `floor`, `description`, `max_adults`, `max_children`, `child_age_limit`, `status`, `room_type_id`, `created_at`, `updated_at`) VALUES
(1, 101, 1, '', 2, 0, 12, 'Stay', 1, '2026-01-15 14:44:42', '2026-01-15 18:22:37'),
(2, 201, 1, '', 2, 0, 12, 'Stay', 2, '2026-01-15 15:30:41', '2026-01-16 23:13:56'),
(3, 301, 1, '', 2, 0, 12, 'Stay', 3, '2026-01-15 16:01:53', '2026-01-15 17:44:34');

-- --------------------------------------------------------

--
-- Struttura della tabella `room_cleaning_log`
--

DROP TABLE IF EXISTS `room_cleaning_log`;
CREATE TABLE `room_cleaning_log` (
  `id` int NOT NULL,
  `room_id` int NOT NULL,
  `cleaned_by` int NOT NULL,
  `cleaned_at` datetime NOT NULL,
  `previous_status` enum('Maintenance','Clean','Stay','Departure','Dirty') NOT NULL,
  `new_status` enum('Maintenance','Clean','Stay','Departure','Dirty') NOT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `room_type`
--

DROP TABLE IF EXISTS `room_type`;
CREATE TABLE `room_type` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `room_type`
--

INSERT INTO `room_type` (`id`, `name`, `base_price`, `description`, `created_at`) VALUES
(1, 'Single', 80.00, 'Single room with one bed', '2026-01-15 14:42:59'),
(2, 'Double', 120.00, 'Double room with double bed', '2026-01-15 14:42:59'),
(3, 'Twin', 120.00, 'Twin room with two single beds', '2026-01-15 14:42:59'),
(4, 'Suite', 200.00, 'Luxury suite', '2026-01-15 14:42:59'),
(5, 'Family', 180.00, 'Family room with multiple beds', '2026-01-15 14:42:59');

-- --------------------------------------------------------

--
-- Struttura della tabella `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL COMMENT 'BCrypt hashed password',
  `role_id` int NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2a$10$FiFiOBXLuaFFfzK4qIbFEOoZwyYxWDtuq6OfC2GjGnWcNKolH/niO', 1, 1, '2026-01-15 14:42:59', '2026-01-15 14:42:59'),
(2, 'manager', '$2a$10$Dp8bHMeCyC8Grg4auu7t1uVOIhwrBhxuRFDg5ovnnZfCK65kaLLAm', 2, 1, '2026-01-15 14:43:51', '2026-01-15 14:43:51');

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `v_active_bookings`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `v_active_bookings`;
CREATE TABLE `v_active_bookings` (
`id` int
,`internal_booking_number` varchar(50)
,`check_in` datetime
,`check_out` datetime
,`status` enum('Pending','CheckedIn','CheckedOut','Canceled')
,`guest_name` varchar(201)
,`room_number` int
,`room_type` varchar(50)
);

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `v_booking_summary`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `v_booking_summary`;
CREATE TABLE `v_booking_summary` (
`id` int
,`internal_booking_number` varchar(50)
,`external_booking_number` varchar(50)
,`check_in` datetime
,`check_out` datetime
,`status` enum('Pending','CheckedIn','CheckedOut','Canceled')
,`guest_name` varchar(201)
,`guest_email` varchar(255)
,`room_number` int
,`room_type` varchar(50)
,`company_name` varchar(255)
,`external_service_name` varchar(100)
,`nights` int
,`adult_count` int
,`child_count` int
,`breakfast_included` tinyint(1)
);

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `v_daily_revenue`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `v_daily_revenue`;
CREATE TABLE `v_daily_revenue` (
`date` date
,`total_invoices` bigint
,`total_net` decimal(32,2)
,`total_vat` decimal(32,2)
,`total_gross` decimal(32,2)
,`paid_amount` decimal(32,2)
,`unpaid_amount` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `v_invoice_details`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `v_invoice_details`;
CREATE TABLE `v_invoice_details` (
`id` int
,`issue_date` datetime
,`net_amount` decimal(10,2)
,`vat_amount` decimal(10,2)
,`gross_amount` decimal(10,2)
,`payment_status` enum('Unpaid','PartiallyPaid','Paid')
,`guest_name` varchar(201)
,`company_name` varchar(255)
,`internal_booking_number` varchar(50)
,`paid_amount` decimal(32,2)
,`balance` decimal(33,2)
);

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `v_room_occupancy`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `v_room_occupancy`;
CREATE TABLE `v_room_occupancy` (
`id` int
,`number` int
,`floor` int
,`status` enum('Maintenance','Clean','Stay','Departure','Dirty')
,`room_type` varchar(50)
,`base_price` decimal(10,2)
,`current_bookings` bigint
,`next_checkout` datetime
);

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `v_today_arrivals`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `v_today_arrivals`;
CREATE TABLE `v_today_arrivals` (
`id` int
,`internal_booking_number` varchar(50)
,`guest_name` varchar(201)
,`room_number` int
,`check_in` datetime
);

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `v_today_departures`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `v_today_departures`;
CREATE TABLE `v_today_departures` (
`id` int
,`internal_booking_number` varchar(50)
,`guest_name` varchar(201)
,`room_number` int
,`check_out` datetime
);

-- --------------------------------------------------------

--
-- Struttura per vista `v_active_bookings`
--
DROP TABLE IF EXISTS `v_active_bookings`;

DROP VIEW IF EXISTS `v_active_bookings`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_active_bookings`  AS SELECT `b`.`id` AS `id`, `b`.`internal_booking_number` AS `internal_booking_number`, `b`.`check_in` AS `check_in`, `b`.`check_out` AS `check_out`, `b`.`status` AS `status`, concat(`g`.`name`,' ',`g`.`surname`) AS `guest_name`, `r`.`number` AS `room_number`, `rt`.`name` AS `room_type` FROM (((`booking` `b` join `guest` `g` on((`b`.`guest_id` = `g`.`id`))) join `room` `r` on((`b`.`room_id` = `r`.`id`))) join `room_type` `rt` on((`r`.`room_type_id` = `rt`.`id`))) WHERE (`b`.`status` in ('Pending','CheckedIn')) ;

-- --------------------------------------------------------

--
-- Struttura per vista `v_booking_summary`
--
DROP TABLE IF EXISTS `v_booking_summary`;

DROP VIEW IF EXISTS `v_booking_summary`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_booking_summary`  AS SELECT `b`.`id` AS `id`, `b`.`internal_booking_number` AS `internal_booking_number`, `b`.`external_booking_number` AS `external_booking_number`, `b`.`check_in` AS `check_in`, `b`.`check_out` AS `check_out`, `b`.`status` AS `status`, concat(`g`.`name`,' ',`g`.`surname`) AS `guest_name`, `g`.`email` AS `guest_email`, `r`.`number` AS `room_number`, `rt`.`name` AS `room_type`, `c`.`name` AS `company_name`, `es`.`name` AS `external_service_name`, (to_days(`b`.`check_out`) - to_days(`b`.`check_in`)) AS `nights`, `b`.`adult_count` AS `adult_count`, `b`.`child_count` AS `child_count`, `b`.`breakfast_included` AS `breakfast_included` FROM (((((`booking` `b` join `guest` `g` on((`b`.`guest_id` = `g`.`id`))) join `room` `r` on((`b`.`room_id` = `r`.`id`))) join `room_type` `rt` on((`r`.`room_type_id` = `rt`.`id`))) left join `company` `c` on((`b`.`company_id` = `c`.`id`))) left join `external_service` `es` on((`b`.`external_service_id` = `es`.`id`))) ;

-- --------------------------------------------------------

--
-- Struttura per vista `v_daily_revenue`
--
DROP TABLE IF EXISTS `v_daily_revenue`;

DROP VIEW IF EXISTS `v_daily_revenue`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_daily_revenue`  AS SELECT cast(`i`.`issue_date` as date) AS `date`, count(distinct `i`.`id`) AS `total_invoices`, sum(`i`.`net_amount`) AS `total_net`, sum(`i`.`vat_amount`) AS `total_vat`, sum(`i`.`gross_amount`) AS `total_gross`, sum((case when (`i`.`payment_status` = 'Paid') then `i`.`gross_amount` else 0 end)) AS `paid_amount`, sum((case when (`i`.`payment_status` = 'Unpaid') then `i`.`gross_amount` else 0 end)) AS `unpaid_amount` FROM `invoice` AS `i` GROUP BY cast(`i`.`issue_date` as date) ;

-- --------------------------------------------------------

--
-- Struttura per vista `v_invoice_details`
--
DROP TABLE IF EXISTS `v_invoice_details`;

DROP VIEW IF EXISTS `v_invoice_details`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_invoice_details`  AS SELECT `i`.`id` AS `id`, `i`.`issue_date` AS `issue_date`, `i`.`net_amount` AS `net_amount`, `i`.`vat_amount` AS `vat_amount`, `i`.`gross_amount` AS `gross_amount`, `i`.`payment_status` AS `payment_status`, concat(`g`.`name`,' ',`g`.`surname`) AS `guest_name`, `c`.`name` AS `company_name`, `b`.`internal_booking_number` AS `internal_booking_number`, coalesce(sum(`p`.`amount`),0) AS `paid_amount`, (`i`.`gross_amount` - coalesce(sum(`p`.`amount`),0)) AS `balance` FROM ((((`invoice` `i` join `guest` `g` on((`i`.`guest_id` = `g`.`id`))) join `booking` `b` on((`i`.`booking_id` = `b`.`id`))) left join `company` `c` on((`i`.`company_id` = `c`.`id`))) left join `payment` `p` on((`p`.`invoice_id` = `i`.`id`))) GROUP BY `i`.`id` ;

-- --------------------------------------------------------

--
-- Struttura per vista `v_room_occupancy`
--
DROP TABLE IF EXISTS `v_room_occupancy`;

DROP VIEW IF EXISTS `v_room_occupancy`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_room_occupancy`  AS SELECT `r`.`id` AS `id`, `r`.`number` AS `number`, `r`.`floor` AS `floor`, `r`.`status` AS `status`, `rt`.`name` AS `room_type`, `rt`.`base_price` AS `base_price`, count(`b`.`id`) AS `current_bookings`, max(`b`.`check_out`) AS `next_checkout` FROM ((`room` `r` join `room_type` `rt` on((`r`.`room_type_id` = `rt`.`id`))) left join `booking` `b` on(((`b`.`room_id` = `r`.`id`) and (`b`.`status` = 'CheckedIn') and (curdate() between cast(`b`.`check_in` as date) and cast(`b`.`check_out` as date))))) GROUP BY `r`.`id` ;

-- --------------------------------------------------------

--
-- Struttura per vista `v_today_arrivals`
--
DROP TABLE IF EXISTS `v_today_arrivals`;

DROP VIEW IF EXISTS `v_today_arrivals`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_today_arrivals`  AS SELECT `b`.`id` AS `id`, `b`.`internal_booking_number` AS `internal_booking_number`, concat(`g`.`name`,' ',`g`.`surname`) AS `guest_name`, `r`.`number` AS `room_number`, `b`.`check_in` AS `check_in` FROM ((`booking` `b` join `guest` `g` on((`b`.`guest_id` = `g`.`id`))) join `room` `r` on((`b`.`room_id` = `r`.`id`))) WHERE ((cast(`b`.`check_in` as date) = curdate()) AND (`b`.`status` = 'Pending')) ;

-- --------------------------------------------------------

--
-- Struttura per vista `v_today_departures`
--
DROP TABLE IF EXISTS `v_today_departures`;

DROP VIEW IF EXISTS `v_today_departures`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_today_departures`  AS SELECT `b`.`id` AS `id`, `b`.`internal_booking_number` AS `internal_booking_number`, concat(`g`.`name`,' ',`g`.`surname`) AS `guest_name`, `r`.`number` AS `room_number`, `b`.`check_out` AS `check_out` FROM ((`booking` `b` join `guest` `g` on((`b`.`guest_id` = `g`.`id`))) join `room` `r` on((`b`.`room_id` = `r`.`id`))) WHERE ((cast(`b`.`check_out` as date) = curdate()) AND (`b`.`status` = 'CheckedIn')) ;

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `address`
--
ALTER TABLE `address`
  ADD PRIMARY KEY (`id`);

--
-- Indici per le tabelle `app_settings`
--
ALTER TABLE `app_settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indici per le tabelle `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `internal_booking_number` (`internal_booking_number`),
  ADD KEY `company_id` (`company_id`),
  ADD KEY `external_service_id` (`external_service_id`),
  ADD KEY `idx_booking_dates` (`check_in`,`check_out`),
  ADD KEY `idx_booking_status` (`status`),
  ADD KEY `idx_booking_guest` (`guest_id`),
  ADD KEY `idx_booking_room` (`room_id`);

--
-- Indici per le tabelle `breakfast_detail`
--
ALTER TABLE `breakfast_detail`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_breakfast` (`booking_id`,`date`);

--
-- Indici per le tabelle `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vat_number` (`vat_number`),
  ADD KEY `legal_address_id` (`legal_address_id`),
  ADD KEY `billing_address_id` (`billing_address_id`);

--
-- Indici per le tabelle `daily_closure`
--
ALTER TABLE `daily_closure`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `date` (`date`),
  ADD KEY `closed_by` (`closed_by`);

--
-- Indici per le tabelle `external_service`
--
ALTER TABLE `external_service`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indici per le tabelle `external_service_import`
--
ALTER TABLE `external_service_import`
  ADD PRIMARY KEY (`id`),
  ADD KEY `external_service_id` (`external_service_id`);

--
-- Indici per le tabelle `guest`
--
ALTER TABLE `guest`
  ADD PRIMARY KEY (`id`),
  ADD KEY `address_id` (`address_id`),
  ADD KEY `company_id` (`company_id`),
  ADD KEY `idx_guest_name` (`surname`,`name`);

--
-- Indici per le tabelle `hotel_settings`
--
ALTER TABLE `hotel_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hotel_address_id` (`hotel_address_id`);

--
-- Indici per le tabelle `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guest_id` (`guest_id`),
  ADD KEY `company_id` (`company_id`),
  ADD KEY `idx_invoice_date` (`issue_date`),
  ADD KEY `idx_invoice_booking` (`booking_id`),
  ADD KEY `idx_invoice_payment_status` (`payment_status`);

--
-- Indici per le tabelle `invoice_detail`
--
ALTER TABLE `invoice_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_id` (`invoice_id`);

--
-- Indici per le tabelle `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_id` (`invoice_id`),
  ADD KEY `idx_payment_date` (`date`);

--
-- Indici per le tabelle `price_rule`
--
ALTER TABLE `price_rule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_price_rule` (`date`,`room_type_id`),
  ADD KEY `room_type_id` (`room_type_id`),
  ADD KEY `idx_price_rule_date` (`date`);

--
-- Indici per le tabelle `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indici per le tabelle `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `number` (`number`),
  ADD KEY `room_type_id` (`room_type_id`),
  ADD KEY `idx_room_status` (`status`);

--
-- Indici per le tabelle `room_cleaning_log`
--
ALTER TABLE `room_cleaning_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `cleaned_by` (`cleaned_by`);

--
-- Indici per le tabelle `room_type`
--
ALTER TABLE `room_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indici per le tabelle `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `role_id` (`role_id`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `address`
--
ALTER TABLE `address`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT per la tabella `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT per la tabella `breakfast_detail`
--
ALTER TABLE `breakfast_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `company`
--
ALTER TABLE `company`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT per la tabella `daily_closure`
--
ALTER TABLE `daily_closure`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `external_service`
--
ALTER TABLE `external_service`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `external_service_import`
--
ALTER TABLE `external_service_import`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `guest`
--
ALTER TABLE `guest`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT per la tabella `hotel_settings`
--
ALTER TABLE `hotel_settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT per la tabella `invoice`
--
ALTER TABLE `invoice`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la tabella `invoice_detail`
--
ALTER TABLE `invoice_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `payment`
--
ALTER TABLE `payment`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `price_rule`
--
ALTER TABLE `price_rule`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la tabella `role`
--
ALTER TABLE `role`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT per la tabella `room`
--
ALTER TABLE `room`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT per la tabella `room_cleaning_log`
--
ALTER TABLE `room_cleaning_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `room_type`
--
ALTER TABLE `room_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la tabella `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`),
  ADD CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`guest_id`) REFERENCES `guest` (`id`),
  ADD CONSTRAINT `booking_ibfk_3` FOREIGN KEY (`company_id`) REFERENCES `company` (`id`),
  ADD CONSTRAINT `booking_ibfk_4` FOREIGN KEY (`external_service_id`) REFERENCES `external_service` (`id`);

--
-- Limiti per la tabella `breakfast_detail`
--
ALTER TABLE `breakfast_detail`
  ADD CONSTRAINT `breakfast_detail_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`id`) ON DELETE CASCADE;

--
-- Limiti per la tabella `company`
--
ALTER TABLE `company`
  ADD CONSTRAINT `company_ibfk_1` FOREIGN KEY (`legal_address_id`) REFERENCES `address` (`id`),
  ADD CONSTRAINT `company_ibfk_2` FOREIGN KEY (`billing_address_id`) REFERENCES `address` (`id`);

--
-- Limiti per la tabella `daily_closure`
--
ALTER TABLE `daily_closure`
  ADD CONSTRAINT `daily_closure_ibfk_1` FOREIGN KEY (`closed_by`) REFERENCES `user` (`id`);

--
-- Limiti per la tabella `external_service_import`
--
ALTER TABLE `external_service_import`
  ADD CONSTRAINT `external_service_import_ibfk_1` FOREIGN KEY (`external_service_id`) REFERENCES `external_service` (`id`);

--
-- Limiti per la tabella `guest`
--
ALTER TABLE `guest`
  ADD CONSTRAINT `guest_ibfk_1` FOREIGN KEY (`address_id`) REFERENCES `address` (`id`),
  ADD CONSTRAINT `guest_ibfk_2` FOREIGN KEY (`company_id`) REFERENCES `company` (`id`);

--
-- Limiti per la tabella `hotel_settings`
--
ALTER TABLE `hotel_settings`
  ADD CONSTRAINT `hotel_settings_ibfk_1` FOREIGN KEY (`hotel_address_id`) REFERENCES `address` (`id`);

--
-- Limiti per la tabella `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`id`),
  ADD CONSTRAINT `invoice_ibfk_2` FOREIGN KEY (`guest_id`) REFERENCES `guest` (`id`),
  ADD CONSTRAINT `invoice_ibfk_3` FOREIGN KEY (`company_id`) REFERENCES `company` (`id`);

--
-- Limiti per la tabella `invoice_detail`
--
ALTER TABLE `invoice_detail`
  ADD CONSTRAINT `invoice_detail_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`id`) ON DELETE CASCADE;

--
-- Limiti per la tabella `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`id`);

--
-- Limiti per la tabella `price_rule`
--
ALTER TABLE `price_rule`
  ADD CONSTRAINT `price_rule_ibfk_1` FOREIGN KEY (`room_type_id`) REFERENCES `room_type` (`id`);

--
-- Limiti per la tabella `room`
--
ALTER TABLE `room`
  ADD CONSTRAINT `room_ibfk_1` FOREIGN KEY (`room_type_id`) REFERENCES `room_type` (`id`);

--
-- Limiti per la tabella `room_cleaning_log`
--
ALTER TABLE `room_cleaning_log`
  ADD CONSTRAINT `room_cleaning_log_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`),
  ADD CONSTRAINT `room_cleaning_log_ibfk_2` FOREIGN KEY (`cleaned_by`) REFERENCES `user` (`id`);

--
-- Limiti per la tabella `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `user_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
