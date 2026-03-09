-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 09, 2026 at 04:54 AM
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
-- Database: `creative_portfolio`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `summary` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp(),
  `category_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `image_id` int(11) DEFAULT NULL,
  `published` tinyint(1) DEFAULT 1,
  `updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id`, `title`, `summary`, `content`, `created`, `category_id`, `member_id`, `image_id`, `published`, `updated`) VALUES
(1, 'Urban Coffee Branding', 'Branding for modern coffee shop', 'Complete visual identity including packaging, cups, and signage designed with earthy tones and bold typography.', '2026-03-09 02:30:46', 1, 1, 1, 1, '2026-03-09 03:32:40'),
(2, 'Green Earth Poster Campaign', 'Climate awareness posters', 'Minimalist environmental posters using powerful imagery to highlight global warming.', '2026-03-09 02:30:46', 1, 1, 2, 1, '2026-03-09 03:32:40'),
(3, 'Artisan Bakery Menu', 'Elegant bakery menu design', 'Soft pastel menu printed on textured paper to reflect handmade bakery products.', '2026-03-09 02:30:46', 1, 1, 3, 1, '2026-03-09 03:32:40'),
(4, 'Music Festival Ticket', 'Creative ticket layout', 'Vibrant holographic ticket and wristband design for annual music festival.', '2026-03-09 02:30:46', 1, 1, 4, 1, '2026-03-09 03:32:40'),
(5, 'Childrens Storybook Layout', 'Layout for kids storybook', 'Bright and readable layout designed for young readers with playful typography.', '2026-03-09 02:30:46', 1, 1, 5, 1, '2026-03-09 03:32:40'),
(6, 'Corporate Annual Report', 'Professional report design', 'Clean structured layout combining charts and photography for company report.', '2026-03-09 02:30:46', 1, 1, 6, 1, '2026-03-09 03:32:40'),
(7, 'Fitness Tracker App', 'Workout tracking app', 'Mobile app allowing users to track fitness progress with simple navigation.', '2026-03-09 02:30:46', 2, 1, 7, 1, '2026-03-09 03:32:40'),
(8, 'Online Learning Platform', 'Educational website design', 'Interactive learning system with student dashboard and video lessons.', '2026-03-09 02:30:46', 2, 1, 8, 1, '2026-03-09 03:32:40'),
(9, 'Travel Booking Website', 'Flight and hotel booking', 'Modern website allowing easy comparison of travel options.', '2026-03-09 02:30:46', 2, 1, 9, 1, '2026-03-09 03:32:40'),
(10, 'Restaurant Ordering App', 'Mobile food ordering', 'App interface with large food images and smooth checkout system.', '2026-03-09 02:30:46', 2, 1, 10, 1, '2026-03-09 03:32:40'),
(11, 'Music Streaming Interface', 'Digital music platform', 'Dark mode streaming interface with playlist creation features.', '2026-03-09 02:30:46', 2, 1, 11, 1, '2026-03-09 03:32:40'),
(12, 'Portfolio Website', 'Designer personal website', 'Minimal grid-based layout showcasing creative projects.', '2026-03-09 02:30:46', 2, 1, 12, 1, '2026-03-09 03:32:40'),
(13, 'Jungle Adventure Series', 'Children jungle illustrations', 'Colorful illustrated jungle animals for adventure book series.', '2026-03-09 02:30:46', 3, 1, 13, 1, '2026-03-09 03:32:40'),
(14, 'Space Explorer Posters', 'Sci-fi themed posters', 'Futuristic astronaut illustrations with neon gradients.', '2026-03-09 02:30:46', 3, 1, 14, 1, '2026-03-09 03:32:40'),
(15, 'Healthy Eating Infographic', 'Nutrition guide illustration', 'Friendly fruit characters explaining healthy eating habits.', '2026-03-09 02:30:46', 3, 1, 15, 1, '2026-03-09 03:32:40'),
(16, 'Fantasy Book Cover Art', 'Magical forest artwork', 'Glowing trees and mystical creatures in dramatic lighting.', '2026-03-09 02:30:46', 3, 1, 16, 1, '2026-03-09 03:32:40'),
(17, 'City Life Sketch Series', 'Urban hand-drawn sketches', 'Ink and watercolor sketches capturing daily city life.', '2026-03-09 02:30:46', 3, 1, 17, 1, '2026-03-09 03:32:40'),
(18, 'Seasonal Greeting Cards', 'Holiday card collection', 'Hand-drawn festive greeting card designs.', '2026-03-09 02:30:46', 3, 1, 18, 1, '2026-03-09 03:32:40'),
(19, 'Mountain Sunrise', 'Landscape photography', 'Dawn mountain photography capturing dramatic natural light.', '2026-03-09 02:30:46', 4, 1, 19, 1, '2026-03-09 03:32:40'),
(20, 'Street Market Stories', 'Market documentary photos', 'Vibrant street market scenes with close-up portraits.', '2026-03-09 02:30:46', 4, 1, 20, 1, '2026-03-09 03:32:40'),
(21, 'Urban Architecture', 'Modern building photography', 'Symmetrical architecture shots in black and white.', '2026-03-09 02:30:46', 4, 1, 21, 1, '2026-03-09 03:32:40'),
(22, 'Ocean Waves Collection', 'Seascape photography', 'Long exposure images of calming ocean waves.', '2026-03-09 02:30:46', 4, 1, 22, 1, '2026-03-09 03:32:40'),
(23, 'Wildlife in Motion', 'Action wildlife photos', 'Fast shutter photography capturing animals in motion.', '2026-03-09 02:30:46', 4, 1, 23, 1, '2026-03-09 03:32:40'),
(24, 'Night City Lights', 'Night urban photography', 'Neon city lights reflected on rainy streets.', '2026-03-09 02:30:46', 4, 1, 24, 1, '2026-03-09 03:32:40');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  `navigation` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `description`, `navigation`) VALUES
(1, 'Print', 'Inspiring graphic design', 1),
(2, 'Digital', 'Powerful pixels', 1),
(3, 'Illustration', 'Hand-drawn visual storytelling', 1),
(4, 'Photography', 'Capturing the moment', 1);

-- --------------------------------------------------------

--
-- Table structure for table `image`
--

CREATE TABLE `image` (
  `id` int(11) NOT NULL,
  `file` varchar(255) NOT NULL,
  `alt` varchar(255) NOT NULL,
  `author` varchar(255) DEFAULT NULL,
  `source` varchar(500) DEFAULT NULL,
  `real_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `image`
--

INSERT INTO `image` (`id`, `file`, `alt`, `author`, `source`, `real_date`) VALUES
(1, 'urban-coffee.jpg', 'Coffee branding design', 'Austin Distel', 'https://unsplash.com/photos/mEZ3PoFGs_k', '2020-05-12'),
(2, 'green-earth.jpg', 'Environmental poster', 'Markus Spiske', 'https://unsplash.com/photos/pHANr-CpbYM', '2019-04-22'),
(3, 'bakery-menu.jpg', 'Bakery menu design', 'Heather Ford', 'https://unsplash.com/photos/7okkFhxrxNw', '2018-07-10'),
(4, 'festival-ticket.jpg', 'Music festival ticket', 'Jamakassi', 'https://unsplash.com/photos/6rDsD8sCjKY', '2019-08-18'),
(5, 'storybook-layout.jpg', 'Children book layout', 'Kelly Sikkema', 'https://unsplash.com/photos/9dmycbFEruo', '2021-02-14'),
(6, 'annual-report.jpg', 'Corporate annual report', 'Carlos Muza', 'https://unsplash.com/photos/_dH-oQF9w-Y', '2020-03-09'),
(7, 'fitness-app.jpg', 'Fitness app screen', 'Cristian Dina', 'https://unsplash.com/photos/Y8riNmDq0pE', '2021-01-05'),
(8, 'learning-platform.jpg', 'Online learning website', 'Christina @ wocintechchat.com', 'https://unsplash.com/photos/o0Qqw21-0NI', '2020-11-22'),
(9, 'travel-booking.jpg', 'Travel booking site', 'Christoph Schulz', 'https://unsplash.com/photos/qDkso9nvCg0', '2019-06-30'),
(10, 'restaurant-app.jpg', 'Food ordering app', 'Jason Briscoe', 'https://unsplash.com/photos/_TPTXZd9mOo', '2018-09-12'),
(11, 'music-stream.jpg', 'Music streaming interface', 'Chris Montgomery', 'https://unsplash.com/photos/6HzUCXGbv0I', '2021-04-01'),
(12, 'portfolio-site.jpg', 'Portfolio website', 'Andrew Neel', 'https://unsplash.com/photos/iDCtsz-INHI', '2019-10-17'),
(13, 'jungle-adventure.jpg', 'Jungle illustration', 'AJ', 'https://unsplash.com/photos/9UUoGZrC5gM', '2020-06-11'),
(14, 'space-explorer.jpg', 'Space poster', 'NASA', 'https://unsplash.com/photos/3-McfL0lr9U', '2017-01-20'),
(15, 'healthy-infographic.jpg', 'Nutrition infographic', 'Dan Gold', 'https://unsplash.com/photos/IGfIGP5ONV0', '2018-03-25'),
(16, 'fantasy-cover.jpg', 'Fantasy cover art', 'Joshua Earle', 'https://unsplash.com/photos/nkPrFv3D8Gk', '2019-09-15'),
(17, 'city-sketch.jpg', 'City life sketch', 'John Tekeridis', 'https://unsplash.com/photos/Hcfwew744z4', '2020-12-05'),
(18, 'greeting-cards.jpg', 'Seasonal greeting cards', 'Kelly Sikkema', 'https://unsplash.com/photos/5QgIuuBxKwM', '2021-05-09'),
(19, 'mountain-sunrise.jpg', 'Mountain sunrise', 'Simon Migaj', 'https://unsplash.com/photos/5QgIuuBxKwM', '2018-04-14'),
(20, 'street-market.jpg', 'Street market photography', 'Artem Beliaikin', 'https://unsplash.com/photos/R-LK3sqLiBw', '2019-02-21'),
(21, 'urban-architecture.jpg', 'Modern building', 'Iwan Bamberg', 'https://unsplash.com/photos/SYTO3xs06fU', '2020-08-30'),
(22, 'ocean-waves.jpg', 'Ocean waves', 'Bruno van der Kraan', 'https://unsplash.com/photos/s3TfN_w2eLI', '2021-06-18'),
(23, 'wildlife-motion.jpg', 'Wildlife action', 'Pixabay', 'https://unsplash.com/photos/KE0nC8-58MQ', '2019-11-03'),
(24, 'night-city.jpg', 'City at night', 'Ryan Moreno', 'https://unsplash.com/photos/_RBcxo9AU-U', '2020-10-27');

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id` int(11) NOT NULL,
  `forename` varchar(100) NOT NULL,
  `surname` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `joined` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`id`, `forename`, `surname`, `email`, `password`, `joined`) VALUES
(1, 'Admin', 'User', 'admin@email.com', 'admin123', '2026-03-09 02:29:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `title` (`title`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `member_id` (`member_id`),
  ADD KEY `image_id` (`image_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `image`
--
ALTER TABLE `image`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `image`
--
ALTER TABLE `image`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `member`
--
ALTER TABLE `member`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `article`
--
ALTER TABLE `article`
  ADD CONSTRAINT `article_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  ADD CONSTRAINT `article_ibfk_2` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  ADD CONSTRAINT `article_ibfk_3` FOREIGN KEY (`image_id`) REFERENCES `image` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
