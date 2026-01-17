-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 25, 2025 at 12:23 PM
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
-- Database: `airbnb_chatbot`
--

-- --------------------------------------------------------

--
-- Table structure for table `availability`
--

CREATE TABLE `availability` (
  `availability_id` int(11) NOT NULL,
  `listing_id` int(11) DEFAULT NULL,
  `available_date` date DEFAULT NULL,
  `guests_allowed` int(11) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `availability`
--

INSERT INTO `availability` (`availability_id`, `listing_id`, `available_date`, `guests_allowed`, `is_available`) VALUES
(1, 1, '2025-05-16', 2, 0),
(2, 2, '2025-05-16', 3, 0),
(3, 3, '2025-05-16', 4, 1),
(4, 4, '2025-05-16', 1, 1),
(5, 5, '2025-05-16', 2, 1),
(6, 6, '2025-05-16', 3, 1),
(7, 7, '2025-05-16', 4, 1),
(8, 8, '2025-05-16', 1, 1),
(9, 9, '2025-05-17', 2, 1),
(10, 10, '2025-05-17', 3, 1),
(11, 11, '2025-05-17', 4, 0),
(12, 12, '2025-05-17', 1, 1),
(13, 13, '2025-05-16', 2, 0),
(14, 14, '2025-05-16', 3, 1),
(15, 15, '2025-05-16', 4, 0),
(16, 16, '2025-05-17', 1, 1),
(17, 17, '2025-05-17', 2, 0),
(18, 18, '2025-05-16', 3, 1),
(19, 19, '2025-05-17', 4, 0),
(20, 20, '2025-05-17', 1, 1),
(21, 21, '2025-05-16', 2, 0),
(22, 22, '2025-05-16', 3, 1),
(23, 23, '2025-05-16', 4, 0),
(24, 24, '2025-05-16', 1, 1),
(25, 25, '2025-05-17', 2, 0),
(26, 26, '2025-05-15', 3, 1),
(27, 27, '2025-05-15', 4, 0),
(28, 28, '2025-05-15', 1, 1),
(29, 29, '2025-05-15', 2, 0),
(30, 30, '2025-05-15', 3, 1),
(31, 31, '2025-05-15', 4, 0),
(32, 32, '2025-05-15', 1, 1),
(33, 33, '2025-05-15', 2, 0),
(34, 34, '2025-05-15', 3, 1),
(35, 35, '2025-05-15', 4, 0),
(36, 36, '2025-05-15', 1, 1),
(37, 37, '2025-05-15', 2, 0),
(38, 38, '2025-05-15', 3, 1),
(39, 39, '2025-05-15', 4, 0),
(40, 40, '2025-05-15', 1, 1),
(41, 41, '2025-05-15', 2, 0),
(42, 42, '2025-05-15', 3, 1),
(43, 43, '2025-05-15', 4, 0),
(44, 44, '2025-05-15', 1, 1),
(45, 45, '2025-05-15', 2, 0),
(46, 46, '2025-05-15', 3, 1),
(47, 47, '2025-05-15', 4, 0),
(48, 48, '2025-05-15', 1, 1),
(49, 49, '2025-05-15', 2, 0),
(50, 50, '2025-05-15', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `nic` varchar(20) DEFAULT NULL,
  `listing_id` int(11) DEFAULT NULL,
  `booking_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `guests` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `user_name`, `nic`, `listing_id`, `booking_date`, `created_at`, `guests`) VALUES
(1, 'sanjee', '123456789V', 1, '2025-05-17', '2025-05-15 15:02:33', 2),
(2, 'Sanju', '200210090471', 4, '2025-05-16', '2025-05-15 19:45:52', 1),
(3, 'Janan', '200210900242', 1, '2025-05-16', '2025-05-16 04:02:16', 1),
(4, 'Lagu', '200210900471', 2, '2025-05-16', '2025-05-16 04:36:41', 1);

-- --------------------------------------------------------

--
-- Table structure for table `dynamic_responses`
--

CREATE TABLE `dynamic_responses` (
  `response_id` int(11) NOT NULL,
  `intent` varchar(50) DEFAULT NULL,
  `response_text` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dynamic_responses`
--

INSERT INTO `dynamic_responses` (`response_id`, `intent`, `response_text`) VALUES
(1, 'Greeting', 'Hello! How can I assist you with your accommodation needs today?'),
(2, 'Greeting', 'Hi there! What can I do for you?'),
(3, 'Greeting', 'Hey! Need help with a booking?'),
(4, 'Thanks', 'You are welcome! Is there anything else I can help you with?'),
(5, 'Thanks', 'Glad I could help!'),
(6, 'Farewell', 'Thank you for chatting with Airbnb Assistant. Have a great day!'),
(7, 'Farewell', 'See you next time!'),
(8, 'Farewell', 'Goodbye!');

-- --------------------------------------------------------

--
-- Table structure for table `facilities`
--

CREATE TABLE `facilities` (
  `facility_id` int(11) NOT NULL,
  `facility_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `facilities`
--

INSERT INTO `facilities` (`facility_id`, `facility_name`) VALUES
(1, 'WiFi'),
(2, 'Parking'),
(3, 'Air Conditioning'),
(4, 'Swimming Pool'),
(5, 'Breakfast'),
(6, 'Gym'),
(7, 'Pet Friendly'),
(8, 'Restaurant'),
(9, 'Bar'),
(10, 'Laundry Service');

-- --------------------------------------------------------

--
-- Table structure for table `interaction_log`
--

CREATE TABLE `interaction_log` (
  `interaction_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `query` text DEFAULT NULL,
  `response` text DEFAULT NULL,
  `interaction_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `context_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`context_data`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `interaction_log`
--

INSERT INTO `interaction_log` (`interaction_id`, `user_id`, `query`, `response`, `interaction_date`, `context_data`) VALUES
(1, 51, 'can u say my friend name', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-15 14:57:09', '{\"last_intent\": \"unknown\", \"entities\": {}, \"learning_pending\": true, \"last_unknown_question\": \"can u say my friend name\"}'),
(2, 51, 'my fried name is vk', 'Thank you! I\'ve learned something new.', '2025-05-15 14:57:25', '{\"entities\": {}, \"last_intent\": \"unknown\"}'),
(3, 51, 'what is my fridend name ?', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-15 14:57:35', '{\"entities\": {}, \"last_intent\": \"unknown\", \"learning_pending\": true, \"last_unknown_question\": \"what is my fridend name ?\"}'),
(4, 51, 'can u say my friend name', 'my fried name is vk', '2025-05-15 14:57:43', '{\"entities\": {}, \"last_intent\": \"unknown\", \"last_unknown_question\": \"what is my fridend name ?\", \"learning_pending\": true}'),
(5, 51, 'can u say my father name', 'Thank you! I\'ve learned something new.', '2025-05-15 14:58:40', '{\"entities\": {}, \"last_intent\": \"unknown\"}'),
(6, 51, 'hi', 'Hi there! What can I do for you?', '2025-05-15 14:58:49', '{\"entities\": {}, \"last_intent\": \"greeting\", \"last_Greeting_response\": \"Hi there! What can I do for you?\"}'),
(7, 51, 'can u say my fathers name', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-15 14:58:55', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"unknown\", \"learning_pending\": true, \"last_unknown_question\": \"can u say my fathers name\"}'),
(8, 51, 'Can I book Hotel 15 for this weekend?', 'Hotel 1 can be booked Saturday, May 17. Would you like to book it? Please provide your name, number of guests, and NIC (e.g., \'My name is John, 2 guests, NIC 123456789V\').', '2025-05-15 14:59:07', '{\"entities\": {\"hotel\": \"book  hotel\", \"date\": \"weekend\"}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"availability\", \"last_unknown_question\": \"can u say my fathers name\", \"learning_pending\": true, \"last_hotel\": \"book  hotel\", \"last_date\": \"weekend\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-17\", \"booking_pending\": {\"hotel\": \"Hotel 1\", \"listing_id\": 1, \"date\": \"2025-05-17\"}}'),
(9, 52, 'hi', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-15 15:01:12', '{\"last_intent\": \"greeting\", \"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\"}'),
(10, 52, 'hi', 'Hi there! What can I do for you?', '2025-05-15 15:01:14', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"greeting\"}'),
(11, 52, 'hi', 'Hey! Need help with a booking?', '2025-05-15 15:01:18', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"greeting\"}'),
(12, 52, 'Can I book Hotel 10 for this weekend?', 'Hotel 1 can be booked Saturday, May 17. Would you like to book it? Please provide your name, number of guests, and NIC (e.g., \'My name is John, 2 guests, NIC 123456789V\').', '2025-05-15 15:02:15', '{\"entities\": {\"hotel\": \"book  hotel\", \"date\": \"weekend\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"availability\", \"last_hotel\": \"book  hotel\", \"last_date\": \"weekend\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-17\", \"booking_pending\": {\"hotel\": \"Hotel 1\", \"listing_id\": 1, \"date\": \"2025-05-17\"}}'),
(13, 52, 'My name is sanjee, 2 guests, NIC 123456789V', 'Thank you, sanjee! Your booking for 2 guest(s) at Hotel 1 on 2025-05-17 is confirmed. Your NIC: 123456789V.', '2025-05-15 15:02:33', '{\"entities\": {\"date\": \"weekend\", \"hotel\": \"book  hotel\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\"}'),
(14, 52, 'Can I book Hotel 10 for this weekend?', 'I\'m sorry, Hotel 1 is not available Saturday, May 17.', '2025-05-15 15:02:46', '{\"entities\": {\"hotel\": \"book  hotel\", \"date\": \"weekend\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\"}'),
(15, 52, 'what is my name ?', 'I don\'t know your name yet. You can tell me by saying \'My name is...\'', '2025-05-15 15:03:02', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"user_info\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\"}'),
(16, 52, 'my name is sanjee', 'Nice to meet you, Sanjee! How can I help you today?', '2025-05-15 15:03:13', '{\"entities\": {\"person_name\": \"sanjee\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"name_providing\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"last_person_name\": \"sanjee\", \"user_name\": \"Sanjee\"}'),
(17, 52, 'what is my name ?', 'Your name is Sanjee!', '2025-05-15 15:03:22', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"user_info\", \"last_person_name\": \"sanjee\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"user_name\": \"Sanjee\"}'),
(18, 52, 'what is my car name ?', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-15 15:03:46', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"unknown\", \"last_person_name\": \"sanjee\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"user_name\": \"Sanjee\", \"learning_pending\": true, \"last_unknown_question\": \"what is my car name ?\"}'),
(19, 52, 'car name is jarvis', 'Thank you! I\'ve learned something new.', '2025-05-15 15:04:15', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"unknown\", \"last_person_name\": \"sanjee\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"user_name\": \"Sanjee\"}'),
(20, 52, 'what is my car name ?', 'car name is jarvis', '2025-05-15 15:04:21', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"weekend\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"unknown\", \"last_person_name\": \"sanjee\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"user_name\": \"Sanjee\"}'),
(21, 53, 'What is the price of Hotel 1?', 'A night at Hotel 1 is $102.00.', '2025-05-15 15:09:53', '{\"last_intent\": \"price\", \"entities\": {\"hotel\": \"of  hotel\"}, \"last_hotel\": \"of  hotel\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"price\"}'),
(22, 53, 'What is the price of Hotel 1?', 'You can book Hotel 1 for $102.00 a night.', '2025-05-15 15:10:00', '{\"entities\": {\"hotel\": \"of  hotel\"}, \"last_hotel\": \"of  hotel\", \"last_intent\": \"price\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"price\"}'),
(23, 53, 'What is the price of Hotel 1?', 'A night at Hotel 1 is $102.00.', '2025-05-15 15:10:08', '{\"entities\": {\"hotel\": \"of  hotel\"}, \"last_hotel\": \"of  hotel\", \"last_intent\": \"price\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"price\"}'),
(24, 53, 'Where is Hotel 1 ?', 'I couldn\'t find location information for is  hotel.', '2025-05-15 15:12:07', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_hotel\": \"is  hotel\", \"last_intent\": \"location\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"price\"}'),
(25, 54, 'Where is Hotel 1 ?', 'I couldn\'t find location information for is  hotel.', '2025-05-15 15:12:26', '{\"last_intent\": \"location\", \"entities\": {\"hotel\": \"is  hotel\"}, \"last_hotel\": \"is  hotel\"}'),
(26, 54, 'Where is Hotel 1 located ?', 'I couldn\'t find location information for is  hotel.', '2025-05-15 15:13:04', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_hotel\": \"is  hotel\", \"last_intent\": \"location\"}'),
(27, 55, 'Where is Hotel 1?', 'I couldn\'t find location information for is  hotel.', '2025-05-15 15:15:11', '{\"last_intent\": \"location\", \"entities\": {\"hotel\": \"is  hotel\"}, \"last_hotel\": \"is  hotel\", \"last_user_message\": \"Where is Hotel 1?\"}'),
(28, 56, 'Where is Hotel 1?', 'I couldn\'t find location information for is  hotel.', '2025-05-15 15:16:54', '{\"last_intent\": \"location\", \"entities\": {\"hotel\": \"is  hotel\"}, \"last_hotel\": \"is  hotel\", \"last_user_message\": \"Where is Hotel 1?\"}'),
(29, 53, 'Where is Hotel 1?', 'Hotel 1 is located in Jaffna.', '2025-05-15 15:17:54', '{\"last_intent\": \"location\", \"entities\": {\"hotel\": \"is  hotel\"}, \"last_hotel\": \"is  hotel\", \"last_user_message\": \"Where is Hotel 1?\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"location\"}'),
(30, 53, 'Where is Hotel 15 ?', 'Hotel 15 is located in City 15, Country.', '2025-05-15 15:18:03', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_hotel\": \"is  hotel\", \"last_intent\": \"location\", \"last_queried_listing\": \"Hotel 15\", \"last_query_type\": \"location\", \"last_user_message\": \"Where is Hotel 15 ?\"}'),
(31, 57, 'hi', 'Hi there! What can I do for you?', '2025-05-15 15:35:30', '{\"last_intent\": \"greeting\", \"entities\": {}, \"last_user_message\": \"hi\", \"last_Greeting_response\": \"Hi there! What can I do for you?\"}'),
(32, 57, 'hi', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-15 15:35:34', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hi\"}'),
(33, 57, 'where is the hotel 1?', 'Hotel 1 is located in Jaffna.', '2025-05-15 15:35:42', '{\"entities\": {\"hotel\": \"the  hotel\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_intent\": \"location\", \"last_user_message\": \"where is the hotel 1?\", \"last_hotel\": \"the  hotel\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"location\"}'),
(34, 58, 'facilities of Hotel 5 ?', 'I couldn\'t find facility information for of  hotel.', '2025-05-15 19:28:58', '{\"last_intent\": \"facilities\", \"entities\": {\"hotel\": \"of  hotel\"}, \"last_hotel\": \"of  hotel\", \"last_user_message\": \"facilities of Hotel 5 ?\"}'),
(35, 58, 'Is Hotel 5 available today?', 'I\'m sorry, Hotel 5 is not available today.', '2025-05-15 19:29:09', '{\"entities\": {\"hotel\": \"is  hotel\", \"date\": \"today\"}, \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_user_message\": \"Is Hotel 5 available today?\", \"last_date\": \"today\", \"last_queried_listing\": \"Hotel 5\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\"}'),
(36, 58, 'Is Hotel 15 available today?', 'Hotel 15 is not free today.', '2025-05-15 19:29:17', '{\"entities\": {\"hotel\": \"is  hotel\", \"date\": \"today\"}, \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 15\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"Is Hotel 15 available today?\"}'),
(37, 58, 'where is Hotel 15 ?', 'Hotel 15 is located in City 15, Country.', '2025-05-15 19:29:31', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"location\", \"last_queried_listing\": \"Hotel 15\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"location\", \"last_user_message\": \"where is Hotel 15 ?\"}'),
(38, 58, 'is does Hotel 1 have parking?', 'I couldn\'t find facility information for does  hotel.', '2025-05-15 19:29:55', '{\"entities\": {\"hotel\": \"does  hotel\"}, \"last_date\": \"today\", \"last_hotel\": \"does  hotel\", \"last_intent\": \"facilities\", \"last_queried_listing\": \"Hotel 15\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"location\", \"last_user_message\": \"is does Hotel 1 have parking?\"}'),
(39, 58, 'parking is in Hotel 1?', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-15 19:30:11', '{\"entities\": {\"hotel\": \"in  hotel\"}, \"last_date\": \"today\", \"last_hotel\": \"in  hotel\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 15\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"location\", \"last_user_message\": \"parking is in Hotel 1?\", \"learning_pending\": true, \"last_unknown_question\": \"parking is in Hotel 1?\"}'),
(40, 58, 'no', 'Thank you! I\'ve learned something new.', '2025-05-15 19:30:16', '{\"entities\": {}, \"last_date\": \"today\", \"last_hotel\": \"in  hotel\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 15\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"location\", \"last_user_message\": \"no\"}'),
(41, 58, 'hi', 'Hey! Need help with a booking?', '2025-05-15 19:30:21', '{\"entities\": {}, \"last_date\": \"today\", \"last_hotel\": \"in  hotel\", \"last_intent\": \"greeting\", \"last_queried_listing\": \"Hotel 15\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"location\", \"last_user_message\": \"hi\", \"last_Greeting_response\": \"Hey! Need help with a booking?\"}'),
(42, 58, 'How much is Hotel 2 ?', 'The price for Hotel 1 is $102.00 per night.', '2025-05-15 19:31:24', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"price\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_user_message\": \"How much is Hotel 2 ?\"}'),
(43, 58, 'How much is Hotel 2 ?', 'A night at Hotel 1 is $102.00.', '2025-05-15 19:31:34', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"price\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_user_message\": \"How much is Hotel 2 ?\"}'),
(44, 58, 'How much is Hotel 3 ?', 'Hotel 1 costs $102.00 per night.', '2025-05-15 19:31:52', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"price\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_user_message\": \"How much is Hotel 3 ?\"}'),
(45, 58, 'can i book Hotel 7 ?', 'Unfortunately, Hotel 7 is booked today.', '2025-05-15 19:32:23', '{\"entities\": {\"hotel\": \"book  hotel\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 7\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"can i book Hotel 7 ?\"}'),
(46, 58, 'tomorrow ?', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-15 19:32:39', '{\"entities\": {\"date\": \"tomorrow\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 7\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"tomorrow ?\", \"learning_pending\": true, \"last_unknown_question\": \"tomorrow ?\"}'),
(47, 58, 'hi', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-15 19:32:49', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"greeting\", \"last_queried_listing\": \"Hotel 7\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_unknown_question\": \"tomorrow ?\", \"last_user_message\": \"hi\", \"learning_pending\": true}'),
(48, 58, 'can i book Hotel 7 ?', 'I\'m sorry, Hotel 7 is not available today.', '2025-05-15 19:33:49', '{\"entities\": {\"hotel\": \"book  hotel\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 7\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_unknown_question\": \"tomorrow ?\", \"last_user_message\": \"can i book Hotel 7 ?\", \"learning_pending\": true}'),
(49, 58, 'Is it available tomorrow?', 'Which hotel\'s availability would you like to check?', '2025-05-15 19:33:54', '{\"entities\": {\"date\": \"tomorrow\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"book  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 7\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_unknown_question\": \"tomorrow ?\", \"last_user_message\": \"Is it available tomorrow?\", \"learning_pending\": true}'),
(50, 58, 'Is Hotel 20 available today?', 'No availability for Hotel 20 today.', '2025-05-15 19:35:02', '{\"entities\": {\"hotel\": \"is  hotel\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 20\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_unknown_question\": \"tomorrow ?\", \"last_user_message\": \"Is Hotel 20 available today?\", \"learning_pending\": true}'),
(51, 58, 'Is it available tomorrow?', 'Which hotel\'s availability would you like to check?', '2025-05-15 19:35:42', '{\"entities\": {\"date\": \"tomorrow\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 20\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_unknown_question\": \"tomorrow ?\", \"last_user_message\": \"Is it available tomorrow?\", \"learning_pending\": true}'),
(52, 58, 'Is Hotel 15 available today?', 'Unfortunately, Hotel 15 is booked today.', '2025-05-15 19:35:54', '{\"entities\": {\"hotel\": \"is  hotel\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 15\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_unknown_question\": \"tomorrow ?\", \"last_user_message\": \"Is Hotel 15 available today?\", \"learning_pending\": true}'),
(53, 58, 'is hotel 12 available tomorrow?', 'Unfortunately, Hotel 12 is booked tomorrow.', '2025-05-15 19:36:46', '{\"entities\": {\"hotel\": \"is  hotel\", \"date\": \"tomorrow\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 12\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"last_unknown_question\": \"tomorrow ?\", \"last_user_message\": \"is hotel 12 available tomorrow?\", \"learning_pending\": true}'),
(54, 58, 'iam sanjeeth', 'Thank you! I\'ve learned something new.', '2025-05-15 19:37:11', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 12\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"last_user_message\": \"iam sanjeeth\"}'),
(55, 58, 'what is my name?', 'I don\'t know your name yet. You can tell me by saying \'My name is...\'', '2025-05-15 19:37:17', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"user_info\", \"last_queried_listing\": \"Hotel 12\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"last_user_message\": \"what is my name?\"}'),
(56, 58, 'my name is Sanjeeth', 'Nice to meet you, Sanjeeth! How can I help you today?', '2025-05-15 19:37:26', '{\"entities\": {\"person_name\": \"sanjeeth\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"name_providing\", \"last_queried_listing\": \"Hotel 12\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"last_user_message\": \"my name is Sanjeeth\", \"last_person_name\": \"sanjeeth\", \"user_name\": \"Sanjeeth\"}'),
(57, 58, 'what is my name?', 'Your name is Sanjeeth!', '2025-05-15 19:37:38', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"user_info\", \"last_person_name\": \"sanjeeth\", \"last_queried_listing\": \"Hotel 12\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"last_user_message\": \"what is my name?\", \"user_name\": \"Sanjeeth\"}'),
(58, 58, 'what hotel is available today?', 'Which hotel\'s availability would you like to check?', '2025-05-15 19:38:11', '{\"entities\": {\"hotel\": \"what  hotel\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"what  hotel\", \"last_intent\": \"availability\", \"last_person_name\": \"sanjeeth\", \"last_queried_listing\": \"Hotel 12\", \"last_query_date\": \"2025-05-17\", \"last_query_type\": \"availability\", \"last_user_message\": \"what hotel is available today?\", \"user_name\": \"Sanjeeth\"}'),
(59, 59, 'Is Hotel 3 available today?', 'Unfortunately, Hotel 3 is booked today.', '2025-05-15 19:44:50', '{\"last_intent\": \"availability\", \"entities\": {\"hotel\": \"is  hotel\", \"date\": \"today\"}, \"last_hotel\": \"is  hotel\", \"last_date\": \"today\", \"last_user_message\": \"Is Hotel 3 available today?\", \"last_queried_listing\": \"Hotel 3\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\"}'),
(60, 59, 'Is Hotel 4 available today?', 'Good news! Hotel 4 is free today. Would you like to book it?', '2025-05-15 19:45:04', '{\"entities\": {\"hotel\": \"is  hotel\", \"date\": \"today\"}, \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"Is Hotel 4 available today?\", \"booking_offer_pending\": {\"hotel\": \"Hotel 4\", \"listing_id\": 4, \"date\": \"2025-05-16\"}}'),
(61, 59, 'yes', 'Great! Please provide your name, number of guests, and NIC (e.g., \'My name is John, 2 guests, NIC 123456789V\').', '2025-05-15 19:45:09', '{\"entities\": {\"date\": \"today\", \"hotel\": \"is  hotel\"}, \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"Is Hotel 4 available today?\", \"booking_pending\": {\"date\": \"2025-05-16\", \"hotel\": \"Hotel 4\", \"listing_id\": 4}}'),
(62, 59, 'my name isSanju,1 guest, NIC 200210090471', 'Thank you, Sanju! Your booking for 1 guest(s) at Hotel 4 on 2025-05-16 is confirmed. Your NIC: 200210090471.', '2025-05-15 19:45:52', '{\"entities\": {\"date\": \"today\", \"hotel\": \"is  hotel\"}, \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"Is Hotel 4 available today?\"}'),
(63, 59, 'how much for this?', 'Hotel 4 costs $108.00 per night.', '2025-05-15 19:46:06', '{\"entities\": {}, \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"price\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_user_message\": \"how much for this?\"}'),
(64, 59, 'ok thankyou', 'Glad I could help!', '2025-05-15 19:46:16', '{\"entities\": {}, \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"thanks\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_user_message\": \"ok thankyou\", \"last_Thanks_response\": \"Glad I could help!\"}'),
(65, 59, 'where is Hotel 4 located?', 'Hotel 4 is located in City 4, Country.', '2025-05-15 19:46:42', '{\"entities\": {\"hotel\": \"is  hotel\"}, \"last_Thanks_response\": \"Glad I could help!\", \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"location\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"location\", \"last_user_message\": \"where is Hotel 4 located?\"}'),
(66, 59, 'what facilities it have?', 'The facilities at Hotel 4 include: WiFi, parking, air conditioning, and a swimming pool. Sample hotel description 4', '2025-05-15 19:47:09', '{\"entities\": {}, \"last_Thanks_response\": \"Glad I could help!\", \"last_date\": \"today\", \"last_hotel\": \"is  hotel\", \"last_intent\": \"facilities\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"facilities\", \"last_user_message\": \"what facilities it have?\"}'),
(67, 59, 'parking is available in hotel 4?', 'I\'m sorry, Hotel 4 is not available today.', '2025-05-15 19:47:28', '{\"entities\": {\"hotel\": \"in  hotel\"}, \"last_Thanks_response\": \"Glad I could help!\", \"last_date\": \"today\", \"last_hotel\": \"in  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"parking is available in hotel 4?\"}'),
(68, 59, 'parking facility is available in hotel 4?', 'Unfortunately, Hotel 4 is booked today.', '2025-05-15 19:48:01', '{\"entities\": {\"hotel\": \"in  hotel\"}, \"last_Thanks_response\": \"Glad I could help!\", \"last_date\": \"today\", \"last_hotel\": \"in  hotel\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 4\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"parking facility is available in hotel 4?\"}'),
(69, 60, 'hi', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-16 01:03:57', '{\"last_user_message\": \"hi\", \"last_intent\": \"greeting\", \"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\"}'),
(70, 60, 'good morning', 'Hey! Need help with a booking?', '2025-05-16 01:04:02', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"greeting\", \"last_user_message\": \"good morning\"}'),
(71, 60, 'yes', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-16 01:04:06', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"unknown\", \"last_user_message\": \"yes\", \"learning_pending\": true, \"last_unknown_question\": \"yes\"}'),
(72, 60, 'good morning', 'Hi there! What can I do for you?', '2025-05-16 01:04:18', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"greeting\", \"last_unknown_question\": \"yes\", \"last_user_message\": \"good morning\", \"learning_pending\": true}'),
(73, 60, 'is hotel 5 is available today?', 'No availability for Hotel 5 today.', '2025-05-16 01:04:32', '{\"entities\": {\"hotel\": \"hotel 5\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"availability\", \"last_unknown_question\": \"yes\", \"last_user_message\": \"is hotel 5 is available today?\", \"learning_pending\": true, \"last_hotel\": \"hotel 5\", \"last_date\": \"today\", \"last_queried_listing\": \"Hotel 5\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\"}'),
(74, 60, 'how much for one night?', 'A night at Hotel 5 is $110.00.', '2025-05-16 01:04:54', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 5\", \"last_intent\": \"price\", \"last_queried_listing\": \"Hotel 5\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_unknown_question\": \"yes\", \"last_user_message\": \"how much for one night?\", \"learning_pending\": true}'),
(75, 60, 'can i book ?', 'Which hotel\'s availability would you like to check?', '2025-05-16 01:05:06', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 5\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 5\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_unknown_question\": \"yes\", \"last_user_message\": \"can i book ?\", \"learning_pending\": true}'),
(76, 60, 'hello', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-16 01:06:05', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 5\", \"last_intent\": \"greeting\", \"last_queried_listing\": \"Hotel 5\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_unknown_question\": \"yes\", \"last_user_message\": \"hello\", \"learning_pending\": true}'),
(77, 60, 'is there swimming fool in hotle 8?', 'Thank you! I\'ve learned something new.', '2025-05-16 01:06:32', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 5\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 5\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"price\", \"last_user_message\": \"is there swimming fool in hotle 8?\"}'),
(78, 61, 'is there swimming fool in hotle 8?', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-16 01:07:06', '{\"last_user_message\": \"is there swimming fool in hotle 8?\", \"last_intent\": \"unknown\", \"entities\": {}, \"learning_pending\": true, \"last_unknown_question\": \"is there swimming fool in hotle 8?\"}'),
(79, 61, 'hi', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-16 01:07:19', '{\"entities\": {}, \"last_intent\": \"greeting\", \"last_unknown_question\": \"is there swimming fool in hotle 8?\", \"last_user_message\": \"hi\", \"learning_pending\": true, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\"}'),
(80, 61, 'is hotel 1 is available today?', 'I\'m sorry, Hotel 1 is not available today.', '2025-05-16 01:07:37', '{\"entities\": {\"hotel\": \"hotel 1\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_intent\": \"availability\", \"last_unknown_question\": \"is there swimming fool in hotle 8?\", \"last_user_message\": \"is hotel 1 is available today?\", \"learning_pending\": true, \"last_hotel\": \"hotel 1\", \"last_date\": \"today\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\"}'),
(81, 61, 'where is hotel 1 located?', 'Hotel 1 is located in Jaffna.', '2025-05-16 01:07:50', '{\"entities\": {\"hotel\": \"hotel 1\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 1\", \"last_intent\": \"location\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"location\", \"last_unknown_question\": \"is there swimming fool in hotle 8?\", \"last_user_message\": \"where is hotel 1 located?\", \"learning_pending\": true}'),
(82, 61, 'what facility does it have?', 'Hotel 1 offers: WiFi, parking, air conditioning, and a swimming pool. Sample hotel description 1', '2025-05-16 01:08:47', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 1\", \"last_intent\": \"facilities\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"facilities\", \"last_unknown_question\": \"is there swimming fool in hotle 8?\", \"last_user_message\": \"what facility does it have?\", \"learning_pending\": true}'),
(83, 61, 'parking facility is available in hotel 1?', 'Yes, hotel 1 offers parking facility.', '2025-05-16 01:09:35', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 1\", \"last_intent\": \"facilities\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"facilities\", \"last_unknown_question\": \"is there swimming fool in hotle 8?\", \"last_user_message\": \"parking facility is available in hotel 1?\", \"learning_pending\": true}'),
(84, 61, 'is this available tomorrow?', 'Which hotel\'s availability would you like to check?', '2025-05-16 01:11:11', '{\"entities\": {\"date\": \"tomorrow\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_date\": \"tomorrow\", \"last_hotel\": \"hotel 1\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"facilities\", \"last_unknown_question\": \"is there swimming fool in hotle 8?\", \"last_user_message\": \"is this available tomorrow?\", \"learning_pending\": true}'),
(85, 62, 'hi', 'I\'m not sure how to help with that. You can ask about hotel availability, prices, or facilities.', '2025-05-16 02:20:20', '{\"last_user_message\": \"hi\"}'),
(86, 63, 'hi', 'Hello! How can I assist you today?', '2025-05-16 02:21:28', '{\"last_user_message\": \"hi\"}'),
(87, 63, 'is hotel 1 available today?', 'I\'m sorry, Hotel 1 is not available today.', '2025-05-16 02:21:41', '{\"last_user_message\": \"is hotel 1 available today?\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\"}'),
(88, 64, 'hi', 'Hi there! What can I do for you?', '2025-05-16 03:49:04', '{\"last_user_message\": \"hi\", \"last_intent\": \"greeting\", \"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\"}'),
(89, 64, 'hi', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-16 03:49:07', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hi\"}'),
(90, 64, 'hi', 'Hi there! What can I do for you?', '2025-05-16 03:49:09', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hi\"}'),
(91, 64, 'hello', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-16 03:49:13', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hello\"}'),
(92, 64, 'hi vytvy', 'Hey! Need help with a booking?', '2025-05-16 03:49:21', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hi vytvy\"}'),
(93, 64, 'yes', 'is there swimming fool in hotle 8?', '2025-05-16 03:49:25', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"unknown\", \"last_user_message\": \"yes\"}'),
(94, 64, 'yes', 'is there swimming fool in hotle 8?', '2025-05-16 03:49:38', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"unknown\", \"last_user_message\": \"yes\"}'),
(95, 64, 'hi', 'Hello! How can I assist you with your accommodation needs today?', '2025-05-16 03:49:47', '{\"entities\": {}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hi\"}'),
(96, 64, 'is hotel 1 available today?', 'I\'m sorry, Hotel 1 is not available today.', '2025-05-16 03:49:57', '{\"entities\": {\"hotel\": \"hotel 1\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hello! How can I assist you with your accommodation needs today?\", \"last_intent\": \"availability\", \"last_user_message\": \"is hotel 1 available today?\", \"last_hotel\": \"hotel 1\", \"last_date\": \"today\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\"}'),
(98, 65, 'hi', 'Hey! Need help with a booking?', '2025-05-16 03:58:25', '{\"last_user_message\": \"hi\", \"last_intent\": \"greeting\", \"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\"}'),
(99, 65, 'hi', 'Hi there! What can I do for you?', '2025-05-16 03:58:28', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hi\"}'),
(100, 65, 'yes', 'is there swimming fool in hotle 8?', '2025-05-16 03:58:31', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"unknown\", \"last_user_message\": \"yes\"}'),
(101, 65, 'parking facility available in hotel 4?', 'Yes, hotel 4 offers parking facility.', '2025-05-16 03:58:49', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"unknown\", \"last_user_message\": \"parking facility available in hotel 4?\"}'),
(102, 66, 'hi', 'Hi there! What can I do for you?', '2025-05-16 04:00:19', '{\"last_user_message\": \"hi\", \"last_intent\": \"greeting\", \"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\"}'),
(103, 66, 'Can you recommend a hotel with a pool and free breakfast?', 'Based on your preferences, I recommend:\n1. Hotel 10\n2. Hotel 2\n3. Hotel 6\n', '2025-05-16 04:00:28', '{\"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"greeting\", \"last_user_message\": \"Can you recommend a hotel with a pool and free breakfast?\"}'),
(104, 66, 'is hotel 1 available today?', 'Yes, Hotel 1 is available today! Would you like to book it?', '2025-05-16 04:01:36', '{\"entities\": {\"hotel\": \"hotel 1\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_intent\": \"availability\", \"last_user_message\": \"is hotel 1 available today?\", \"last_hotel\": \"hotel 1\", \"last_date\": \"today\", \"last_queried_listing\": \"Hotel 1\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\", \"booking_offer_pending\": {\"hotel\": \"Hotel 1\", \"listing_id\": 1, \"date\": \"2025-05-16\"}}'),
(105, 66, 'yes', 'Great! Please provide your name, number of guests, and NIC (e.g., \'My name is John, 2 guests, NIC 123456789V\').', '2025-05-16 04:01:39', '{\"entities\": {\"date\": \"today\", \"hotel\": \"hotel 1\"}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 1\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"yes\", \"booking_pending\": {\"date\": \"2025-05-16\", \"hotel\": \"Hotel 1\", \"listing_id\": 1}}'),
(106, 66, 'My name is Janan, 1 guests, NIC 200210900242', 'Thank you, Janan! Your booking for 1 guest(s) at Hotel 1 on 2025-05-16 is confirmed. Your NIC: 200210900242.', '2025-05-16 04:02:16', '{\"entities\": {\"date\": \"today\", \"hotel\": \"hotel 1\"}, \"last_Greeting_response\": \"Hi there! What can I do for you?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 1\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 1\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"My name is Janan, 1 guests, NIC 200210900242\"}'),
(107, 67, 'hi', 'Hi there! What can I do for you?', '2025-05-16 04:34:59', '{\"last_user_message\": \"hi\", \"last_intent\": \"greeting\", \"entities\": {}, \"last_Greeting_response\": \"Hi there! What can I do for you?\"}'),
(108, 67, 'hi', 'Hey! Need help with a booking?', '2025-05-16 04:35:04', '{\"entities\": {}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"greeting\", \"last_user_message\": \"hi\"}'),
(109, 67, 'is hotel 2 available today?', 'Good news! Hotel 2 is free today. Would you like to book it?', '2025-05-16 04:35:23', '{\"entities\": {\"hotel\": \"hotel 2\", \"date\": \"today\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_intent\": \"availability\", \"last_user_message\": \"is hotel 2 available today?\", \"last_hotel\": \"hotel 2\", \"last_date\": \"today\", \"last_queried_listing\": \"Hotel 2\", \"last_query_type\": \"availability\", \"last_query_date\": \"2025-05-16\", \"booking_offer_pending\": {\"hotel\": \"Hotel 2\", \"listing_id\": 2, \"date\": \"2025-05-16\"}}'),
(110, 67, 'yes', 'Great! Please provide your name, number of guests, and NIC (e.g., \'My name is John, 2 guests, NIC 123456789V\').', '2025-05-16 04:35:30', '{\"entities\": {\"date\": \"today\", \"hotel\": \"hotel 2\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 2\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"yes\", \"booking_pending\": {\"date\": \"2025-05-16\", \"hotel\": \"Hotel 2\", \"listing_id\": 2}}'),
(111, 67, 'My name lagu, 1 guests, NIC 200210900471', 'Please provide your name, number of guests, and NIC in the format: \'My name is John, 2 guests, NIC 123456789V\'', '2025-05-16 04:35:59', '{\"booking_pending\": {\"date\": \"2025-05-16\", \"hotel\": \"Hotel 2\", \"listing_id\": 2}, \"entities\": {\"date\": \"today\", \"hotel\": \"hotel 2\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 2\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"My name lagu, 1 guests, NIC 200210900471\"}'),
(112, 67, 'My name is Lagu, 1 guests, NIC 200210900471', 'Thank you, Lagu! Your booking for 1 guest(s) at Hotel 2 on 2025-05-16 is confirmed. Your NIC: 200210900471.', '2025-05-16 04:36:41', '{\"entities\": {\"date\": \"today\", \"hotel\": \"hotel 2\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 2\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"My name is Lagu, 1 guests, NIC 200210900471\"}'),
(113, 67, 'parking facility available in hotel 4?', 'Yes, hotel 4 offers parking facility.', '2025-05-16 04:37:25', '{\"entities\": {\"date\": \"today\", \"hotel\": \"hotel 2\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 2\", \"last_intent\": \"availability\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"parking facility available in hotel 4?\"}'),
(114, 67, 'can i park in hotel 4?', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-16 04:38:01', '{\"entities\": {\"hotel\": \"hotel 4\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 4\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"can i park in hotel 4?\", \"learning_pending\": true, \"last_unknown_question\": \"can i park in hotel 4?\"}'),
(115, 67, 'can i park car in hotel 4?', 'Thank you! I\'ve learned something new.', '2025-05-16 04:38:20', '{\"entities\": {\"hotel\": \"hotel 4\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 4\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"can i park car in hotel 4?\"}'),
(116, 67, 'can i park car in hotel 4?', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-16 04:38:27', '{\"entities\": {\"hotel\": \"hotel 4\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"hotel 4\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"can i park car in hotel 4?\", \"learning_pending\": true, \"last_unknown_question\": \"can i park car in hotel 4?\"}'),
(117, 67, 'how many rooms in lodge 4', 'Thank you! I\'ve learned something new.', '2025-05-16 04:41:49', '{\"entities\": {\"hotel\": \"in  lodge\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"in  lodge\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"how many rooms in lodge 4\"}'),
(118, 67, 'how many rooms in lodge 4', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-16 04:41:58', '{\"entities\": {\"hotel\": \"in  lodge\"}, \"last_Greeting_response\": \"Hey! Need help with a booking?\", \"last_date\": \"today\", \"last_hotel\": \"in  lodge\", \"last_intent\": \"unknown\", \"last_queried_listing\": \"Hotel 2\", \"last_query_date\": \"2025-05-16\", \"last_query_type\": \"availability\", \"last_user_message\": \"how many rooms in lodge 4\", \"learning_pending\": true, \"last_unknown_question\": \"how many rooms in lodge 4\"}'),
(119, 68, 'how many rooms in lodge 4', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-16 04:42:37', '{\"last_user_message\": \"how many rooms in lodge 4\", \"last_intent\": \"unknown\", \"entities\": {\"hotel\": \"in  lodge\"}, \"last_hotel\": \"in  lodge\", \"learning_pending\": true, \"last_unknown_question\": \"how many rooms in lodge 4\"}'),
(120, 68, '5', 'Thank you! I\'ve learned something new.', '2025-05-16 04:42:57', '{\"entities\": {}, \"last_hotel\": \"in  lodge\", \"last_intent\": \"unknown\", \"last_user_message\": \"5\"}'),
(121, 68, 'how many rooms in lodge 4', '5', '2025-05-16 04:43:03', '{\"entities\": {\"hotel\": \"in  lodge\"}, \"last_hotel\": \"in  lodge\", \"last_intent\": \"unknown\", \"last_user_message\": \"how many rooms in lodge 4\"}');
INSERT INTO `interaction_log` (`interaction_id`, `user_id`, `query`, `response`, `interaction_date`, `context_data`) VALUES
(122, 69, 'who is the father of ai', 'I\'m not sure how to help with that. Would you like to teach me the answer? If yes, please reply with the correct answer.', '2025-05-16 04:53:21', '{\"last_user_message\": \"who is the father of ai\", \"last_intent\": \"unknown\", \"entities\": {}, \"learning_pending\": true, \"last_unknown_question\": \"who is the father of ai\"}');

-- --------------------------------------------------------

--
-- Table structure for table `learned_answers`
--

CREATE TABLE `learned_answers` (
  `id` int(11) NOT NULL,
  `question` text NOT NULL,
  `answer` text NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `learned_answers`
--

INSERT INTO `learned_answers` (`id`, `question`, `answer`, `user_id`, `created_at`) VALUES
(1, 'can u say my friend name', 'my fried name is vk', 51, '2025-05-15 14:57:25'),
(2, 'what is my fridend name ?', 'can u say my father name', 51, '2025-05-15 14:58:40'),
(3, 'what is my car name ?', 'car name is jarvis', 52, '2025-05-15 15:04:15'),
(4, 'parking is in Hotel 1?', 'no', 58, '2025-05-15 19:30:16'),
(5, 'tomorrow ?', 'iam sanjeeth', 58, '2025-05-15 19:37:11'),
(6, 'yes', 'is there swimming fool in hotle 8?', 60, '2025-05-16 01:06:32'),
(7, 'can i park in hotel 4?', 'can i park car in hotel 4?', 67, '2025-05-16 04:38:20'),
(8, 'can i park car in hotel 4?', 'how many rooms in lodge 4', 67, '2025-05-16 04:41:48'),
(9, 'how many rooms in lodge 4', '5', 68, '2025-05-16 04:42:57');

-- --------------------------------------------------------

--
-- Table structure for table `listings`
--

CREATE TABLE `listings` (
  `listing_id` int(11) NOT NULL,
  `listing_name` varchar(100) NOT NULL,
  `listing_type` varchar(100) DEFAULT NULL,
  `price_per_night` decimal(10,2) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `thumbnail_url` varchar(255) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `review_count` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `listings`
--

INSERT INTO `listings` (`listing_id`, `listing_name`, `listing_type`, `price_per_night`, `location`, `description`, `thumbnail_url`, `rating`, `review_count`) VALUES
(1, 'Hotel 1', 'Hotel', 102.00, 'Jaffna', 'Sample hotel description 1', NULL, 3.5, 11),
(2, 'Hotel 2', 'Hotel', 104.00, 'City 2, Country', 'Sample hotel description 2', NULL, 4.0, 12),
(3, 'Hotel 3', 'Hotel', 106.00, 'City 3, Country', 'Sample hotel description 3', NULL, 3.0, 13),
(4, 'Hotel 4', 'Hotel', 108.00, 'City 4, Country', 'Sample hotel description 4', NULL, 3.5, 14),
(5, 'Hotel 5', 'Hotel', 110.00, 'City 5, Country', 'Sample hotel description 5', NULL, 4.0, 15),
(6, 'Hotel 6', 'Hotel', 112.00, 'City 6, Country', 'Sample hotel description 6', NULL, 3.0, 16),
(7, 'Hotel 7', 'Hotel', 114.00, 'City 7, Country', 'Sample hotel description 7', NULL, 3.5, 17),
(8, 'Hotel 8', 'Hotel', 116.00, 'City 8, Country', 'Sample hotel description 8', NULL, 4.0, 18),
(9, 'Hotel 9', 'Hotel', 118.00, 'City 9, Country', 'Sample hotel description 9', NULL, 3.0, 19),
(10, 'Hotel 10', 'Hotel', 120.00, 'City 10, Country', 'Sample hotel description 10', NULL, 3.5, 20),
(11, 'Hotel 11', 'Hotel', 122.00, 'City 11, Country', 'Sample hotel description 11', NULL, 4.0, 21),
(12, 'Hotel 12', 'Hotel', 124.00, 'City 12, Country', 'Sample hotel description 12', NULL, 3.0, 22),
(13, 'Hotel 13', 'Hotel', 126.00, 'City 13, Country', 'Sample hotel description 13', NULL, 3.5, 23),
(14, 'Hotel 14', 'Hotel', 128.00, 'City 14, Country', 'Sample hotel description 14', NULL, 4.0, 24),
(15, 'Hotel 15', 'Hotel', 130.00, 'City 15, Country', 'Sample hotel description 15', NULL, 3.0, 25),
(16, 'Hotel 16', 'Hotel', 132.00, 'City 16, Country', 'Sample hotel description 16', NULL, 3.5, 26),
(17, 'Hotel 17', 'Hotel', 134.00, 'City 17, Country', 'Sample hotel description 17', NULL, 4.0, 27),
(18, 'Hotel 18', 'Hotel', 136.00, 'City 18, Country', 'Sample hotel description 18', NULL, 3.0, 28),
(19, 'Hotel 19', 'Hotel', 138.00, 'City 19, Country', 'Sample hotel description 19', NULL, 3.5, 29),
(20, 'Hotel 20', 'Hotel', 140.00, 'City 20, Country', 'Sample hotel description 20', NULL, 4.0, 30),
(21, 'Hotel 21', 'Hotel', 142.00, 'City 21, Country', 'Sample hotel description 21', NULL, 3.0, 31),
(22, 'Hotel 22', 'Hotel', 144.00, 'City 22, Country', 'Sample hotel description 22', NULL, 3.5, 32),
(23, 'Hotel 23', 'Hotel', 146.00, 'City 23, Country', 'Sample hotel description 23', NULL, 4.0, 33),
(24, 'Hotel 24', 'Hotel', 148.00, 'City 24, Country', 'Sample hotel description 24', NULL, 3.0, 34),
(25, 'Hotel 25', 'Hotel', 150.00, 'City 25, Country', 'Sample hotel description 25', NULL, 3.5, 35),
(26, 'Hotel 26', 'Hotel', 152.00, 'City 26, Country', 'Sample hotel description 26', NULL, 4.0, 36),
(27, 'Hotel 27', 'Hotel', 154.00, 'City 27, Country', 'Sample hotel description 27', NULL, 3.0, 37),
(28, 'Hotel 28', 'Hotel', 156.00, 'City 28, Country', 'Sample hotel description 28', NULL, 3.5, 38),
(29, 'Hotel 29', 'Hotel', 158.00, 'City 29, Country', 'Sample hotel description 29', NULL, 4.0, 39),
(30, 'Hotel 30', 'Hotel', 160.00, 'City 30, Country', 'Sample hotel description 30', NULL, 3.0, 40),
(31, 'Hotel 31', 'Hotel', 162.00, 'City 31, Country', 'Sample hotel description 31', NULL, 3.5, 41),
(32, 'Hotel 32', 'Hotel', 164.00, 'City 32, Country', 'Sample hotel description 32', NULL, 4.0, 42),
(33, 'Hotel 33', 'Hotel', 166.00, 'City 33, Country', 'Sample hotel description 33', NULL, 3.0, 43),
(34, 'Hotel 34', 'Hotel', 168.00, 'City 34, Country', 'Sample hotel description 34', NULL, 3.5, 44),
(35, 'Hotel 35', 'Hotel', 170.00, 'City 35, Country', 'Sample hotel description 35', NULL, 4.0, 45),
(36, 'Hotel 36', 'Hotel', 172.00, 'City 36, Country', 'Sample hotel description 36', NULL, 3.0, 46),
(37, 'Hotel 37', 'Hotel', 174.00, 'City 37, Country', 'Sample hotel description 37', NULL, 3.5, 47),
(38, 'Hotel 38', 'Hotel', 176.00, 'City 38, Country', 'Sample hotel description 38', NULL, 4.0, 48),
(39, 'Hotel 39', 'Hotel', 178.00, 'City 39, Country', 'Sample hotel description 39', NULL, 3.0, 49),
(40, 'Hotel 40', 'Hotel', 180.00, 'City 40, Country', 'Sample hotel description 40', NULL, 3.5, 50),
(41, 'Hotel 41', 'Hotel', 182.00, 'City 41, Country', 'Sample hotel description 41', NULL, 4.0, 51),
(42, 'Hotel 42', 'Hotel', 184.00, 'City 42, Country', 'Sample hotel description 42', NULL, 3.0, 52),
(43, 'Hotel 43', 'Hotel', 186.00, 'City 43, Country', 'Sample hotel description 43', NULL, 3.5, 53),
(44, 'Hotel 44', 'Hotel', 188.00, 'City 44, Country', 'Sample hotel description 44', NULL, 4.0, 54),
(45, 'Hotel 45', 'Hotel', 190.00, 'City 45, Country', 'Sample hotel description 45', NULL, 3.0, 55),
(46, 'Hotel 46', 'Hotel', 192.00, 'City 46, Country', 'Sample hotel description 46', NULL, 3.5, 56),
(47, 'Hotel 47', 'Hotel', 194.00, 'City 47, Country', 'Sample hotel description 47', NULL, 4.0, 57),
(48, 'Hotel 48', 'Hotel', 196.00, 'City 48, Country', 'Sample hotel description 48', NULL, 3.0, 58),
(49, 'Hotel 49', 'Hotel', 198.00, 'City 49, Country', 'Sample hotel description 49', NULL, 3.5, 59),
(50, 'Hotel 50', 'Hotel', 200.00, 'City 50, Country', 'Sample hotel description 50', NULL, 4.0, 60);

-- --------------------------------------------------------

--
-- Table structure for table `listing_facilities`
--

CREATE TABLE `listing_facilities` (
  `listing_id` int(11) DEFAULT NULL,
  `facility_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `listing_facilities`
--

INSERT INTO `listing_facilities` (`listing_id`, `facility_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(2, 1),
(2, 2),
(2, 5),
(2, 6),
(3, 1),
(3, 7),
(3, 8),
(4, 2),
(4, 3),
(4, 9),
(5, 1),
(5, 4),
(5, 10),
(6, 2),
(6, 3),
(6, 5),
(7, 1),
(7, 6),
(7, 7),
(8, 3),
(8, 8),
(8, 9),
(9, 1),
(9, 2),
(9, 10),
(10, 4),
(10, 5),
(10, 6);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `session_id` varchar(100) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `registered_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `session_id`, `user_name`, `email`, `phone_number`, `registered_date`) VALUES
(1, 'session_1', 'User 1', 'user1@example.com', '1234567891', '2025-05-15 14:55:28'),
(2, 'session_2', 'User 2', 'user2@example.com', '1234567892', '2025-05-15 14:55:28'),
(3, 'session_3', 'User 3', 'user3@example.com', '1234567893', '2025-05-15 14:55:28'),
(4, 'session_4', 'User 4', 'user4@example.com', '1234567894', '2025-05-15 14:55:28'),
(5, 'session_5', 'User 5', 'user5@example.com', '1234567895', '2025-05-15 14:55:28'),
(6, 'session_6', 'User 6', 'user6@example.com', '1234567896', '2025-05-15 14:55:28'),
(7, 'session_7', 'User 7', 'user7@example.com', '1234567897', '2025-05-15 14:55:28'),
(8, 'session_8', 'User 8', 'user8@example.com', '1234567898', '2025-05-15 14:55:28'),
(9, 'session_9', 'User 9', 'user9@example.com', '1234567899', '2025-05-15 14:55:28'),
(10, 'session_10', 'User 10', 'user10@example.com', '1234567890', '2025-05-15 14:55:28'),
(11, 'session_11', 'User 11', 'user11@example.com', '1234567891', '2025-05-15 14:55:28'),
(12, 'session_12', 'User 12', 'user12@example.com', '1234567892', '2025-05-15 14:55:28'),
(13, 'session_13', 'User 13', 'user13@example.com', '1234567893', '2025-05-15 14:55:28'),
(14, 'session_14', 'User 14', 'user14@example.com', '1234567894', '2025-05-15 14:55:28'),
(15, 'session_15', 'User 15', 'user15@example.com', '1234567895', '2025-05-15 14:55:28'),
(16, 'session_16', 'User 16', 'user16@example.com', '1234567896', '2025-05-15 14:55:28'),
(17, 'session_17', 'User 17', 'user17@example.com', '1234567897', '2025-05-15 14:55:28'),
(18, 'session_18', 'User 18', 'user18@example.com', '1234567898', '2025-05-15 14:55:28'),
(19, 'session_19', 'User 19', 'user19@example.com', '1234567899', '2025-05-15 14:55:28'),
(20, 'session_20', 'User 20', 'user20@example.com', '1234567890', '2025-05-15 14:55:28'),
(21, 'session_21', 'User 21', 'user21@example.com', '1234567891', '2025-05-15 14:55:28'),
(22, 'session_22', 'User 22', 'user22@example.com', '1234567892', '2025-05-15 14:55:28'),
(23, 'session_23', 'User 23', 'user23@example.com', '1234567893', '2025-05-15 14:55:28'),
(24, 'session_24', 'User 24', 'user24@example.com', '1234567894', '2025-05-15 14:55:28'),
(25, 'session_25', 'User 25', 'user25@example.com', '1234567895', '2025-05-15 14:55:28'),
(26, 'session_26', 'User 26', 'user26@example.com', '1234567896', '2025-05-15 14:55:28'),
(27, 'session_27', 'User 27', 'user27@example.com', '1234567897', '2025-05-15 14:55:28'),
(28, 'session_28', 'User 28', 'user28@example.com', '1234567898', '2025-05-15 14:55:28'),
(29, 'session_29', 'User 29', 'user29@example.com', '1234567899', '2025-05-15 14:55:28'),
(30, 'session_30', 'User 30', 'user30@example.com', '1234567890', '2025-05-15 14:55:28'),
(31, 'session_31', 'User 31', 'user31@example.com', '1234567891', '2025-05-15 14:55:28'),
(32, 'session_32', 'User 32', 'user32@example.com', '1234567892', '2025-05-15 14:55:28'),
(33, 'session_33', 'User 33', 'user33@example.com', '1234567893', '2025-05-15 14:55:28'),
(34, 'session_34', 'User 34', 'user34@example.com', '1234567894', '2025-05-15 14:55:28'),
(35, 'session_35', 'User 35', 'user35@example.com', '1234567895', '2025-05-15 14:55:28'),
(36, 'session_36', 'User 36', 'user36@example.com', '1234567896', '2025-05-15 14:55:28'),
(37, 'session_37', 'User 37', 'user37@example.com', '1234567897', '2025-05-15 14:55:28'),
(38, 'session_38', 'User 38', 'user38@example.com', '1234567898', '2025-05-15 14:55:28'),
(39, 'session_39', 'User 39', 'user39@example.com', '1234567899', '2025-05-15 14:55:28'),
(40, 'session_40', 'User 40', 'user40@example.com', '1234567890', '2025-05-15 14:55:28'),
(41, 'session_41', 'User 41', 'user41@example.com', '1234567891', '2025-05-15 14:55:28'),
(42, 'session_42', 'User 42', 'user42@example.com', '1234567892', '2025-05-15 14:55:28'),
(43, 'session_43', 'User 43', 'user43@example.com', '1234567893', '2025-05-15 14:55:28'),
(44, 'session_44', 'User 44', 'user44@example.com', '1234567894', '2025-05-15 14:55:28'),
(45, 'session_45', 'User 45', 'user45@example.com', '1234567895', '2025-05-15 14:55:28'),
(46, 'session_46', 'User 46', 'user46@example.com', '1234567896', '2025-05-15 14:55:28'),
(47, 'session_47', 'User 47', 'user47@example.com', '1234567897', '2025-05-15 14:55:28'),
(48, 'session_48', 'User 48', 'user48@example.com', '1234567898', '2025-05-15 14:55:28'),
(49, 'session_49', 'User 49', 'user49@example.com', '1234567899', '2025-05-15 14:55:28'),
(50, 'session_50', 'User 50', 'user50@example.com', '1234567890', '2025-05-15 14:55:28'),
(51, '700887e4-ffc1-4bbe-9f53-684f3de4c0b1', NULL, NULL, NULL, '2025-05-15 14:57:09'),
(52, '9ab783b3-6093-462e-be2c-3f2bee602311', 'Sanjee', NULL, NULL, '2025-05-15 15:01:12'),
(53, 'anonymous', NULL, NULL, NULL, '2025-05-15 15:09:53'),
(54, '8a20efbc-a79c-4056-9b3c-270013ac2bbb', NULL, NULL, NULL, '2025-05-15 15:12:26'),
(55, 'ce7611c8-f738-4a89-9d87-b64cc7f863ec', NULL, NULL, NULL, '2025-05-15 15:15:11'),
(56, 'fb90c026-8924-4d39-8592-4d7b572ffc36', NULL, NULL, NULL, '2025-05-15 15:16:54'),
(57, '905233c6-1e7a-4489-b3ae-f1392687a1f5', NULL, NULL, NULL, '2025-05-15 15:35:30'),
(58, '94923377-2139-4098-9be1-67021b87e64d', 'Sanjeeth', NULL, NULL, '2025-05-15 19:28:57'),
(59, 'e459c87a-ad90-454f-9793-53dea2753633', NULL, NULL, NULL, '2025-05-15 19:44:50'),
(60, 'c7cb8597-4144-40af-ad0f-66dd318df537', NULL, NULL, NULL, '2025-05-16 01:03:57'),
(61, 'ecd99944-7d14-49d0-bf60-febf7cf97f0c', NULL, NULL, NULL, '2025-05-16 01:07:06'),
(62, '85b07a56-4e15-4789-9721-684c9c89394e', NULL, NULL, NULL, '2025-05-16 02:20:20'),
(63, '5e1a0419-87d3-4cc1-a996-bef7aadda5c5', NULL, NULL, NULL, '2025-05-16 02:21:28'),
(64, 'e9ac9f59-ca43-4fb4-89c2-ef27c772158d', NULL, NULL, NULL, '2025-05-16 03:49:04'),
(65, '1385d34e-3093-42a0-935a-1e488d587236', NULL, NULL, NULL, '2025-05-16 03:58:25'),
(66, 'b22b8091-fc14-4b20-905b-6f9b21004a63', NULL, NULL, NULL, '2025-05-16 04:00:19'),
(67, '43a774bc-62fa-43fc-a763-ae2f1df230fb', NULL, NULL, NULL, '2025-05-16 04:34:59'),
(68, '97ca5a56-7a27-4438-9bd5-f896a982a8fd', NULL, NULL, NULL, '2025-05-16 04:42:37'),
(69, '3b71466c-6733-427f-b53c-6ba91a2421dd', NULL, NULL, NULL, '2025-05-16 04:53:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `availability`
--
ALTER TABLE `availability`
  ADD PRIMARY KEY (`availability_id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `dynamic_responses`
--
ALTER TABLE `dynamic_responses`
  ADD PRIMARY KEY (`response_id`);

--
-- Indexes for table `facilities`
--
ALTER TABLE `facilities`
  ADD PRIMARY KEY (`facility_id`);

--
-- Indexes for table `interaction_log`
--
ALTER TABLE `interaction_log`
  ADD PRIMARY KEY (`interaction_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `learned_answers`
--
ALTER TABLE `learned_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `listings`
--
ALTER TABLE `listings`
  ADD PRIMARY KEY (`listing_id`);

--
-- Indexes for table `listing_facilities`
--
ALTER TABLE `listing_facilities`
  ADD KEY `listing_id` (`listing_id`),
  ADD KEY `facility_id` (`facility_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `session_id` (`session_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `availability`
--
ALTER TABLE `availability`
  MODIFY `availability_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `dynamic_responses`
--
ALTER TABLE `dynamic_responses`
  MODIFY `response_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `facilities`
--
ALTER TABLE `facilities`
  MODIFY `facility_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `interaction_log`
--
ALTER TABLE `interaction_log`
  MODIFY `interaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `learned_answers`
--
ALTER TABLE `learned_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `listings`
--
ALTER TABLE `listings`
  MODIFY `listing_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `availability`
--
ALTER TABLE `availability`
  ADD CONSTRAINT `availability_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`listing_id`);

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`listing_id`);

--
-- Constraints for table `interaction_log`
--
ALTER TABLE `interaction_log`
  ADD CONSTRAINT `interaction_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `learned_answers`
--
ALTER TABLE `learned_answers`
  ADD CONSTRAINT `learned_answers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `listing_facilities`
--
ALTER TABLE `listing_facilities`
  ADD CONSTRAINT `listing_facilities_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`listing_id`),
  ADD CONSTRAINT `listing_facilities_ibfk_2` FOREIGN KEY (`facility_id`) REFERENCES `facilities` (`facility_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
