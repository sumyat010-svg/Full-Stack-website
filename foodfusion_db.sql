-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 13, 2026 at 12:51 AM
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
-- Database: `foodfusion_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Main Course'),
(2, 'Dessert'),
(3, 'Appetizer'),
(4, 'Soup'),
(5, 'Salad'),
(6, 'Beverage'),
(7, 'Breakfast'),
(8, 'Snack');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `comment_id` int(11) NOT NULL,
  `recipe_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `comment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`comment_id`, `recipe_id`, `user_id`, `comment`, `comment_date`) VALUES
(1, 1, 1, 'This recipe is delicious and easy to follow!', '2026-07-30 17:04:01'),
(2, 5, 1, 'tasty', '2026-07-30 19:15:07'),
(3, 8, 1, 'Gorgeous', '2026-07-30 19:21:41'),
(4, 91, 1, 'Tasty', '2026-07-30 19:40:41'),
(5, 101, 1, 'So gorgeous', '2026-08-01 17:58:23');

-- --------------------------------------------------------

--
-- Table structure for table `community_comments`
--

CREATE TABLE `community_comments` (
  `communitycomment_id` int(11) NOT NULL,
  `recipe_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `comment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `community_cookbook`
--

CREATE TABLE `community_cookbook` (
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `recipe_id` int(11) DEFAULT NULL,
  `cooking_tip` text DEFAULT NULL,
  `experience` text DEFAULT NULL,
  `post_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `community_cookbook`
--

INSERT INTO `community_cookbook` (`post_id`, `user_id`, `photo`, `recipe_id`, `cooking_tip`, `experience`, `post_date`) VALUES
(1, 1, NULL, 101, NULL, NULL, '2026-08-01 16:42:27'),
(2, 1, NULL, 102, NULL, NULL, '2026-08-01 18:06:43');

-- --------------------------------------------------------

--
-- Table structure for table `community_view`
--

CREATE TABLE `community_view` (
  `view_id` int(11) NOT NULL,
  `recipe_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `view_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comunity_likes`
--

CREATE TABLE `comunity_likes` (
  `like_id` int(11) NOT NULL,
  `recipe_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `liked_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `message_id` int(11) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `subject` varchar(150) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`message_id`, `full_name`, `email`, `subject`, `message`, `submitted_at`) VALUES
(1, 'Su Myat Noe', 'nsumyat010@gmail.com', 'General Enquiry', 'fdafgv', '2026-07-29 17:57:34');

-- --------------------------------------------------------

--
-- Table structure for table `cooking_difficulty`
--

CREATE TABLE `cooking_difficulty` (
  `difficulty_id` int(11) NOT NULL,
  `difficulty_name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cooking_difficulty`
--

INSERT INTO `cooking_difficulty` (`difficulty_id`, `difficulty_name`) VALUES
(1, 'Easy'),
(2, 'Medium'),
(3, 'Hard');

-- --------------------------------------------------------

--
-- Table structure for table `cuisine_types`
--

CREATE TABLE `cuisine_types` (
  `cuisine_id` int(11) NOT NULL,
  `cuisine_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cuisine_types`
--

INSERT INTO `cuisine_types` (`cuisine_id`, `cuisine_name`) VALUES
(1, 'Myanmar'),
(2, 'Italian'),
(3, 'Japanese'),
(4, 'Mexican'),
(5, 'Indian'),
(6, 'Thai'),
(7, 'Mediterranean'),
(8, 'American'),
(9, 'French');

-- --------------------------------------------------------

--
-- Table structure for table `culinary_resources`
--

CREATE TABLE `culinary_resources` (
  `resource_id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `resource_type` enum('Recipe Card','Tutorial','Video') DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `culinary_resources`
--

INSERT INTO `culinary_resources` (`resource_id`, `title`, `resource_type`, `file_path`, `description`) VALUES
(1, 'Mohinga Recipe Card', 'Recipe Card', 'resources/recipe_cards/mohinga.pdf', 'Step-by-step printable recipe for Mohinga.'),
(2, 'Pizza Margherita Recipe Card', 'Recipe Card', 'resources/recipe_cards/pizza_margherita.pdf', 'Classic Italian pizza recipe in PDF format.'),
(3, 'Knife Skills for Beginners', 'Tutorial', 'resources/tutorials/knife_skills.pdf', 'Learn essential knife techniques for safe cooking.'),
(4, 'How to Cook Perfect Rice', 'Tutorial', 'resources/tutorials/perfect_rice.pdf', 'Simple guide to cooking perfect rice every time.'),
(5, 'Homemade Sushi Tutorial', 'Video', 'resources/videos/sushi_tutorial.mp4\r\n', 'Step-by-step video on making sushi rolls.'),
(6, 'Thai Curry Cooking', 'Video', 'resources/videos/thai_curry.mp4', 'Video tutorial for authentic Thai Green Curry.'),
(7, 'Baking Bread Basics', 'Tutorial', 'resources/tutorials/bread_baking.pdf', 'Learn how to bake homemade bread from scratch.'),
(8, 'Cake Decoration Ideas', 'Video', 'resources/videos/cake_decoration.mp4', 'Creative cake decorating techniques for beginners.'),
(9, 'Healthy Meal Planning', 'Recipe Card', 'resources/recipe_cards/healthy_meals.pdf', 'Healthy weekly meal planning guide.'),
(10, 'Food Safety Guide', 'Tutorial', 'resources/tutorials/food_safety.pdf', 'Kitchen hygiene and food safety best practices.');

-- --------------------------------------------------------

--
-- Table structure for table `dietary_preferences`
--

CREATE TABLE `dietary_preferences` (
  `diet_id` int(11) NOT NULL,
  `diet_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dietary_preferences`
--

INSERT INTO `dietary_preferences` (`diet_id`, `diet_name`) VALUES
(1, 'Vegan'),
(2, 'Vegetarian'),
(3, 'Dairy-Free'),
(4, 'Gluten-Free');

-- --------------------------------------------------------

--
-- Table structure for table `educational_resources`
--

CREATE TABLE `educational_resources` (
  `resource_id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `resource_type` enum('PDF','Infographic','Video') DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `educational_resources`
--

INSERT INTO `educational_resources` (`resource_id`, `title`, `resource_type`, `file_path`, `description`) VALUES
(1, 'Introduction to Renewable Energy', 'PDF', 'resources/introduction_to_renewable_energy.pdf', 'A beginner guide explaining renewable energy sources, benefits, and applications.'),
(2, 'Solar Energy Basics', 'PDF', 'resources/solar_energy_basics.pdf', 'Downloadable guide covering how solar panels work and their advantages.'),
(3, 'Wind Energy Handbook', 'PDF', 'resources/wind_energy_handbook.pdf', 'Learn about wind turbines, electricity generation, and wind farms.'),
(4, 'Hydropower Guide', 'PDF', 'resources/hydropower_guide.pdf', 'Comprehensive guide to hydroelectric power plants and renewable water energy.'),
(5, 'Biomass Energy', 'PDF', 'resources/biomass_energy.pdf', 'Introduction to biomass fuels and sustainable energy production.'),
(6, 'Renewable Energy Comparison', 'Infographic', 'resources/renewable_energy_comparison.png', 'Visual comparison of solar, wind, hydro, geothermal, and biomass energy.'),
(7, 'Solar Panel Installation Steps', 'Infographic', 'resources/solar_installation_steps.png', 'Illustrated guide showing the installation process of residential solar panels.'),
(8, 'Wind Turbine Components', 'Infographic', 'resources/wind_turbine_components.png', 'Diagram explaining the major parts of a wind turbine.'),
(9, 'Benefits of Renewable Energy', 'Infographic', 'resources/renewable_benefits.png', 'Infographic highlighting environmental and economic benefits.'),
(10, 'Renewable Energy Statistics 2026', 'Infographic', 'resources/renewable_statistics_2026.png', 'Charts showing renewable energy production and global usage.'),
(11, 'Renewable Energy Explained', 'Video', 'resources/renewable_energy_explained.mp4', 'Educational video introducing renewable energy concepts.'),
(12, 'How Solar Panels Work', 'Video', 'resources/how_solar_panels_work.mp4', 'Animated tutorial explaining solar panel technology.'),
(13, 'Wind Power Animation', 'Video', 'resources/wind_power_animation.mp4', 'Video demonstrating how wind turbines generate electricity.'),
(14, 'Hydroelectric Power Plant Tour', 'Video', 'resources/hydropower_tour.mp4', 'Virtual tour of a hydroelectric power station.'),
(15, 'Future of Renewable Energy', 'Video', 'resources/future_of_renewable_energy.mp4', 'Documentary discussing innovations and the future of clean energy.');

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `recipe_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `cuisine_id` int(11) DEFAULT NULL,
  `diet_id` int(11) DEFAULT NULL,
  `difficulty_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `recipe_title` varchar(150) NOT NULL,
  `ingredients` text DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`recipe_id`, `user_id`, `cuisine_id`, `diet_id`, `difficulty_id`, `category_id`, `recipe_title`, `ingredients`, `instructions`, `image`, `created_at`) VALUES
(1, 1, 1, 3, 2, 1, 'Mohinga', 'Rice noodles, catfish, onion, garlic, ginger, lemongrass, chickpea flour, fish sauce, cilantro, boiled eggs', 'Cook the fish with onion, garlic and ginger. Prepare the broth using chickpea flour. Boil the rice noodles. Pour the broth over the noodles. Garnish with cilantro and boiled eggs.', 'mohinga.jpg', '2026-07-30 16:10:30'),
(2, 1, 1, 1, 1, 7, 'Tea Leaf Salad', 'Fermented tea leaves, cabbage, tomatoes, roasted peanuts, sesame seeds, fried garlic, lime juice', 'Wash and prepare the vegetables. Mix the tea leaves with cabbage and tomatoes. Add peanuts, sesame seeds and fried garlic. Drizzle with lime juice and toss well before serving.', 'tea_leaf_salad.jpg', '2026-07-30 16:10:30'),
(3, 1, 1, 3, 2, 2, 'Shan Noodles', 'Rice noodles, chicken, tomato sauce, garlic, soy sauce, peanuts, spring onions', 'Cook the rice noodles until tender. Stir-fry garlic and chicken. Add tomato sauce and soy sauce. Mix with noodles and garnish with peanuts and spring onions.', 'shan_noodles.jpg', '2026-07-30 16:10:30'),
(4, 1, 1, 3, 3, 3, 'Ohn No Khao Swe', 'Egg noodles, chicken, coconut milk, onion, garlic, turmeric, paprika, fish sauce', 'Cook chicken with onion and garlic. Add coconut milk and seasonings. Simmer until thick. Cook egg noodles separately and pour the curry over the noodles before serving.', 'ohn_no_khao_swe.jpg', '2026-07-30 16:10:30'),
(5, 1, 1, 4, 1, 2, 'Burmese Fried Rice', 'Cooked rice, eggs, carrots, peas, onion, garlic, soy sauce, spring onions', 'Heat oil in a pan. Fry garlic and onion. Add vegetables and eggs. Stir in cooked rice and soy sauce. Mix well and garnish with spring onions.', 'burmese_fried_rice.jpg', '2026-07-30 16:10:30'),
(6, 1, 1, 3, 2, 3, 'Kyay Oh', 'Rice vermicelli, chicken, fish balls, garlic, pepper, coriander, chicken broth', 'Prepare the chicken broth. Add chicken and fish balls. Cook the rice vermicelli separately. Combine with the broth and garnish with coriander and pepper.', 'kyay_oh.jpg', '2026-07-30 16:10:30'),
(7, 1, 1, 3, 2, 2, 'Nan Gyi Thoke', 'Thick rice noodles, chicken curry, boiled eggs, onion, chickpea powder, fish sauce', 'Cook the chicken curry. Boil the thick rice noodles. Mix noodles with curry, chickpea powder and seasonings. Top with sliced boiled eggs before serving.', 'nan_gyi_thoke.jpg', '2026-07-30 16:10:30'),
(8, 1, 1, 2, 3, 5, 'Mont Lin Ma Yar', 'Rice flour, coconut milk, spring onions, peas, sesame seeds', 'Mix rice flour with coconut milk to make a batter. Pour into a snack pan, add peas and spring onions, then cook until golden brown on both sides.', 'mont_lin_ma_yar.jpg', '2026-07-30 16:10:30'),
(9, 1, 1, 1, 1, 1, 'Tofu Nway', 'Chickpea flour, water, turmeric, garlic oil, soy sauce, coriander', 'Mix chickpea flour with water and cook while stirring continuously until smooth. Pour into bowls and top with garlic oil, soy sauce and coriander.', 'tofu_nway.jpg', '2026-07-30 16:10:30'),
(10, 1, 1, 4, 1, 2, 'Coconut Rice', 'Rice, coconut milk, pandan leaves, salt', 'Wash the rice. Cook it with coconut milk, pandan leaves and salt until tender. Fluff with a fork and serve warm.', 'coconut_rice.jpg', '2026-07-30 16:10:30'),
(11, 1, 2, 2, 2, 1, 'Pizza Margherita', 'Pizza dough, tomato sauce, mozzarella cheese, fresh basil, olive oil', 'Spread tomato sauce over the dough. Add mozzarella cheese and bake until golden. Garnish with fresh basil and drizzle with olive oil.', 'pizza_margherita.jpg', '2026-07-30 16:13:02'),
(12, 1, 2, 3, 2, 1, 'Spaghetti Carbonara', 'Spaghetti, eggs, beef bacon, black pepper, garlic, olive oil', 'Cook the spaghetti. Fry the beef bacon with garlic. Mix eggs with black pepper. Toss everything together while the pasta is hot.', 'spaghetti_carbonara.jpg', '2026-07-30 16:13:02'),
(13, 1, 2, 3, 3, 1, 'Lasagna', 'Lasagna sheets, ground beef, tomato sauce, mozzarella cheese, onion, garlic', 'Cook the meat sauce. Layer lasagna sheets with meat sauce and cheese. Repeat layers and bake until golden brown.', 'lasagna.jpg', '2026-07-30 16:13:02'),
(14, 1, 2, 4, 2, 1, 'Risotto', 'Arborio rice, mushrooms, onion, garlic, vegetable broth, parmesan cheese', 'Cook onion and garlic. Add rice and gradually stir in vegetable broth until creamy. Finish with parmesan cheese.', 'risotto.jpg', '2026-07-30 16:13:02'),
(15, 1, 2, 2, 3, 1, 'Gnocchi', 'Potatoes, flour, egg, butter, parmesan cheese', 'Prepare potato dough. Shape into gnocchi pieces. Boil until they float. Toss with butter and parmesan cheese.', 'gnocchi.jpg', '2026-07-30 16:13:02'),
(16, 1, 2, 1, 1, 3, 'Bruschetta', 'French bread, tomatoes, garlic, basil, olive oil', 'Toast the bread. Mix tomatoes with garlic, basil and olive oil. Spoon the mixture onto the toasted bread.', 'bruschetta.jpg', '2026-07-30 16:13:02'),
(17, 1, 2, 2, 1, 1, 'Pesto Pasta', 'Pasta, basil, parmesan cheese, garlic, pine nuts, olive oil', 'Cook the pasta. Blend basil, garlic, parmesan, pine nuts and olive oil into pesto. Toss with cooked pasta.', 'pesto_pasta.jpg', '2026-07-30 16:13:02'),
(18, 1, 2, 1, 1, 4, 'Minestrone Soup', 'Vegetable broth, carrots, celery, beans, tomatoes, pasta, onion', 'Cook all vegetables in the broth. Add beans and pasta. Simmer until vegetables and pasta are tender.', 'minestrone_soup.jpg', '2026-07-30 16:13:02'),
(19, 1, 2, 1, 2, 1, 'Focaccia Bread', 'Flour, yeast, olive oil, rosemary, salt', 'Prepare the dough and let it rise. Press into a baking tray, drizzle with olive oil, sprinkle rosemary and bake until golden.', 'focaccia_bread.jpg', '2026-07-30 16:13:02'),
(20, 1, 2, 2, 3, 2, 'Tiramisu', 'Ladyfinger biscuits, mascarpone cheese, coffee, cocoa powder, sugar', 'Dip the biscuits in coffee. Layer with mascarpone mixture. Chill for several hours and dust with cocoa powder before serving.', 'tiramisu.jpg', '2026-07-30 16:13:02'),
(21, 1, 3, 3, 3, 1, 'Sushi Rolls', 'Sushi rice, nori sheets, cucumber, avocado, crab sticks, soy sauce, wasabi', 'Cook the sushi rice. Spread rice over the nori sheet. Add fillings, roll tightly, slice into pieces and serve with soy sauce and wasabi.', 'sushi_rolls.jpg', '2026-07-30 16:14:21'),
(22, 1, 3, 1, 1, 4, 'Miso Soup', 'Miso paste, tofu, seaweed, green onions, dashi stock', 'Heat the dashi stock. Add miso paste and stir until dissolved. Add tofu and seaweed. Simmer briefly and garnish with green onions.', 'miso_soup.jpg', '2026-07-30 16:14:21'),
(23, 1, 3, 3, 2, 1, 'Ramen', 'Ramen noodles, chicken broth, sliced chicken, boiled egg, mushrooms, soy sauce, spring onions', 'Prepare the broth with soy sauce. Cook the ramen noodles. Add chicken, mushrooms and boiled egg. Serve hot with spring onions.', 'ramen.jpg', '2026-07-30 16:14:21'),
(24, 1, 3, 3, 2, 3, 'Tempura', 'Shrimp, sweet potato, pumpkin, flour, egg, cold water, vegetable oil', 'Prepare the tempura batter. Dip shrimp and vegetables into the batter. Deep fry until golden and crispy. Serve with dipping sauce.', 'tempura.jpg', '2026-07-30 16:14:21'),
(25, 1, 3, 3, 1, 1, 'Yakisoba', 'Yakisoba noodles, cabbage, carrots, onion, chicken, yakisoba sauce', 'Cook the noodles. Stir-fry vegetables and chicken. Add noodles and yakisoba sauce. Toss until evenly coated and serve hot.', 'yakisoba.jpg', '2026-07-30 16:14:21'),
(26, 1, 3, 3, 2, 1, 'Okonomiyaki', 'Flour, cabbage, eggs, spring onions, bonito flakes, okonomiyaki sauce', 'Mix flour, eggs and cabbage into a batter. Cook on a hot pan until both sides are golden. Top with okonomiyaki sauce and bonito flakes.', 'okonomiyaki.jpg', '2026-07-30 16:14:21'),
(27, 1, 3, 4, 1, 8, 'Onigiri', 'Cooked rice, seaweed, salt, tuna filling', 'Season the rice lightly. Place tuna in the center, shape into triangles and wrap with seaweed before serving.', 'onigiri.jpg', '2026-07-30 16:14:21'),
(28, 1, 3, 3, 2, 1, 'Teriyaki Chicken', 'Chicken thighs, soy sauce, mirin, sugar, garlic, ginger', 'Cook the chicken until browned. Add the teriyaki sauce and simmer until glazed. Slice and serve with steamed rice.', 'teriyaki_chicken.jpg', '2026-07-30 16:14:21'),
(29, 1, 3, 2, 2, 1, 'Udon Noodles', 'Udon noodles, vegetable broth, mushrooms, soy sauce, spring onions', 'Cook the udon noodles. Heat the broth with soy sauce. Add mushrooms and noodles. Garnish with spring onions before serving.', 'udon_noodles.jpg', '2026-07-30 16:14:21'),
(30, 1, 3, 4, 3, 2, 'Matcha Mochi', 'Glutinous rice flour, matcha powder, sugar, water, cornstarch', 'Mix all ingredients into a smooth batter. Steam until cooked. Cool slightly, dust with cornstarch, cut into pieces and serve.', 'matcha_mochi.jpg', '2026-07-30 16:14:21'),
(41, 1, 4, 3, 1, 1, 'Beef Tacos', 'Ground beef, taco shells, lettuce, tomatoes, onion, cheddar cheese, taco seasoning', 'Cook the ground beef with taco seasoning until browned. Fill taco shells with beef, lettuce, tomatoes, onions and cheese. Serve immediately.', 'beef_tacos.jpg', '2026-07-30 16:17:59'),
(42, 1, 4, 1, 1, 3, 'Guacamole', 'Avocados, onion, tomatoes, lime juice, cilantro, salt', 'Mash the avocados until smooth. Mix with chopped onion, tomatoes, cilantro, lime juice and salt. Serve with tortilla chips.', 'guacamole.jpg', '2026-07-30 16:17:59'),
(43, 1, 4, 3, 2, 1, 'Burritos', 'Flour tortillas, chicken, rice, beans, cheese, salsa, lettuce', 'Cook the chicken and rice. Fill tortillas with chicken, rice, beans, cheese, salsa and lettuce. Roll tightly and serve warm.', 'burritos.jpg', '2026-07-30 16:17:59'),
(44, 1, 4, 3, 2, 1, 'Enchiladas', 'Tortillas, shredded chicken, enchilada sauce, cheese, onions', 'Fill tortillas with chicken. Roll and place in a baking dish. Cover with enchilada sauce and cheese, then bake until bubbly.', 'enchiladas.jpg', '2026-07-30 16:17:59'),
(45, 1, 4, 2, 1, 1, 'Quesadillas', 'Flour tortillas, mozzarella cheese, bell peppers, onions, butter', 'Place cheese and vegetables between two tortillas. Cook in a skillet until golden and the cheese has melted. Cut into wedges and serve.', 'quesadillas.jpg', '2026-07-30 16:17:59'),
(46, 1, 4, 2, 1, 8, 'Nachos', 'Tortilla chips, cheddar cheese, jalapeños, tomatoes, sour cream', 'Arrange tortilla chips on a baking tray. Sprinkle with cheese and jalapeños. Bake until cheese melts and serve with tomatoes and sour cream.', 'nachos.jpg', '2026-07-30 16:17:59'),
(47, 1, 4, 4, 3, 4, 'Pozole', 'Pork, hominy, onion, garlic, chili peppers, oregano', 'Cook the pork until tender. Add hominy and seasonings. Simmer until flavors combine. Serve with shredded cabbage, radish and lime.', 'pozole.jpg', '2026-07-30 16:17:59'),
(48, 1, 4, 2, 2, 2, 'Churros', 'Flour, butter, sugar, cinnamon, eggs, vegetable oil', 'Prepare the dough. Pipe into hot oil and fry until golden brown. Coat with cinnamon sugar before serving.', 'churros.jpg', '2026-07-30 16:17:59'),
(49, 1, 4, 4, 3, 1, 'Tamales', 'Corn masa, chicken, chili sauce, corn husks', 'Spread masa onto soaked corn husks. Add chicken filling, fold and steam until fully cooked.', 'tamales.jpg', '2026-07-30 16:17:59'),
(50, 1, 4, 1, 1, 1, 'Mexican Rice', 'Rice, tomatoes, onion, garlic, vegetable broth, peas, carrots', 'Sauté onion and garlic. Add rice and cook until lightly toasted. Add tomatoes and broth. Simmer until rice is tender, then stir in peas and carrots.', 'mexican_rice.jpg', '2026-07-30 16:17:59'),
(51, 1, 5, 4, 2, 1, 'Butter Chicken', 'Chicken, butter, tomato puree, cream, garlic, ginger, garam masala, cumin, coriander', 'Marinate the chicken with spices. Cook until browned. Prepare the tomato butter sauce, add the chicken and simmer until tender. Serve with rice or naan.', 'butter_chicken.jpg', '2026-07-30 16:19:27'),
(52, 1, 5, 1, 1, 1, 'Chana Masala', 'Chickpeas, onion, tomatoes, garlic, ginger, cumin, coriander, turmeric, garam masala', 'Sauté onions, garlic and ginger. Add tomatoes and spices. Stir in the chickpeas and simmer for 20 minutes before serving.', 'chana_masala.jpg', '2026-07-30 16:19:27'),
(53, 1, 5, 3, 3, 1, 'Biryani', 'Basmati rice, chicken, onion, yogurt, garlic, ginger, biryani spices, saffron', 'Cook the chicken with spices. Layer partially cooked rice over the chicken. Steam until the rice is fully cooked and aromatic.', 'biryani.jpg', '2026-07-30 16:19:27'),
(54, 1, 5, 2, 2, 3, 'Paneer Tikka', 'Paneer, yogurt, garlic, ginger, chili powder, turmeric, bell peppers, onions', 'Marinate the paneer and vegetables in the yogurt mixture. Grill or bake until lightly charred. Serve with mint chutney.', 'paneer_tikka.jpg', '2026-07-30 16:19:27'),
(55, 1, 5, 1, 1, 1, 'Dal Tadka', 'Yellow lentils, onion, tomatoes, garlic, ginger, cumin seeds, turmeric, coriander', 'Cook the lentils until soft. Prepare a tempering with garlic, cumin and onions. Mix into the lentils and simmer for a few minutes.', 'dal_tadka.jpg', '2026-07-30 16:19:27'),
(56, 1, 5, 1, 2, 8, 'Samosa', 'Flour, potatoes, peas, cumin, coriander, garam masala, vegetable oil', 'Prepare the potato filling with spices. Fill the pastry, fold into triangles and deep fry until golden brown.', 'samosa.jpg', '2026-07-30 16:19:27'),
(57, 1, 5, 2, 2, 1, 'Palak Paneer', 'Paneer, spinach, onion, garlic, ginger, cream, cumin, garam masala', 'Cook the spinach and blend into a puree. Prepare the spiced onion mixture, add the spinach puree and paneer, then simmer until heated through.', 'palak_paneer.jpg', '2026-07-30 16:19:27'),
(58, 1, 5, 4, 3, 7, 'Masala Dosa', 'Rice batter, lentil batter, potatoes, mustard seeds, curry leaves, turmeric', 'Cook a thin dosa on a hot griddle until crispy. Fill with the spiced potato mixture, fold and serve with chutney and sambar.', 'masala_dosa.jpg', '2026-07-30 16:19:27'),
(59, 1, 5, 1, 1, 1, 'Aloo Gobi', 'Potatoes, cauliflower, onion, garlic, ginger, turmeric, cumin, coriander', 'Sauté onions and spices. Add potatoes and cauliflower. Cook until the vegetables are tender and well coated with spices.', 'aloo_gobi.jpg', '2026-07-30 16:19:27'),
(60, 1, 5, 2, 2, 2, 'Gulab Jamun', 'Milk powder, flour, butter, sugar, cardamom, rose water', 'Prepare the dough and roll into small balls. Deep fry until golden. Soak in warm sugar syrup flavored with cardamom and rose water before serving.', 'gulab_jamun.jpg', '2026-07-30 16:19:27'),
(61, 1, 6, 4, 2, 1, 'Pad Thai', 'Rice noodles, shrimp, eggs, bean sprouts, tofu, peanuts, tamarind sauce, garlic', 'Cook the rice noodles until tender. Stir-fry garlic, shrimp and tofu. Add eggs, noodles and tamarind sauce. Toss well, add bean sprouts and garnish with crushed peanuts.', 'pad_thai.jpg', '2026-07-30 16:29:33'),
(62, 1, 6, 3, 2, 1, 'Green Curry', 'Chicken, green curry paste, coconut milk, eggplant, bamboo shoots, basil leaves', 'Cook the green curry paste in coconut milk. Add chicken and vegetables. Simmer until cooked, then stir in fresh basil before serving.', 'green_curry.jpg', '2026-07-30 16:29:33'),
(63, 1, 6, 4, 2, 4, 'Tom Yum Soup', 'Shrimp, lemongrass, kaffir lime leaves, mushrooms, chili paste, lime juice, fish sauce', 'Boil the broth with lemongrass and kaffir lime leaves. Add mushrooms and shrimp. Season with fish sauce, chili paste and lime juice before serving.', 'tom_yum_soup.jpg', '2026-07-30 16:29:33'),
(64, 1, 6, 1, 1, 5, 'Som Tam', 'Green papaya, tomatoes, carrots, peanuts, lime juice, chili, garlic', 'Shred the green papaya. Pound garlic and chili together. Mix with tomatoes, carrots, peanuts and lime juice. Toss well before serving.', 'som_tam.jpg', '2026-07-30 16:29:33'),
(65, 1, 6, 4, 1, 2, 'Mango Sticky Rice', 'Sticky rice, coconut milk, ripe mango, sugar, salt', 'Cook the sticky rice until tender. Mix with sweetened coconut milk. Serve with sliced ripe mango and drizzle with extra coconut sauce.', 'mango_sticky_rice.jpg', '2026-07-30 16:29:33'),
(66, 1, 6, 3, 2, 1, 'Pad See Ew', 'Wide rice noodles, chicken, broccoli, eggs, garlic, soy sauce', 'Cook garlic and chicken until browned. Add broccoli and eggs. Stir in the noodles and soy sauce, then cook until well combined.', 'pad_see_ew.jpg', '2026-07-30 16:29:33'),
(67, 1, 6, 3, 2, 1, 'Red Curry', 'Chicken, red curry paste, coconut milk, bamboo shoots, bell peppers, basil', 'Cook the red curry paste with coconut milk. Add chicken and vegetables. Simmer until cooked and finish with fresh basil.', 'red_curry.jpg', '2026-07-30 16:29:33'),
(68, 1, 6, 3, 1, 1, 'Thai Basil Chicken', 'Chicken, garlic, chili, Thai basil, soy sauce, oyster sauce', 'Stir-fry garlic and chili. Add the chicken and cook until browned. Stir in sauces and Thai basil leaves before serving with steamed rice.', 'thai_basil_chicken.jpg', '2026-07-30 16:29:33'),
(69, 1, 6, 4, 2, 4, 'Coconut Soup', 'Chicken, coconut milk, mushrooms, galangal, lemongrass, kaffir lime leaves', 'Boil coconut milk with galangal and lemongrass. Add chicken and mushrooms. Simmer until cooked and season with lime juice before serving.', 'coconut_soup.jpg', '2026-07-30 16:29:33'),
(70, 1, 6, 2, 1, 1, 'Pineapple Fried Rice', 'Cooked rice, pineapple, carrots, peas, cashew nuts, eggs, soy sauce', 'Stir-fry vegetables and eggs. Add cooked rice, pineapple and soy sauce. Toss well and garnish with roasted cashew nuts before serving.', 'pineapple_fried_rice.jpg', '2026-07-30 16:29:33'),
(71, 1, 7, 2, 1, 5, 'Greek Salad', 'Cucumber, tomatoes, feta cheese, olives, red onion, olive oil, oregano', 'Chop all vegetables. Combine with olives and feta cheese. Drizzle with olive oil and sprinkle oregano before serving.', 'greek_salad.jpg', '2026-07-30 16:34:44'),
(72, 1, 7, 1, 2, 3, 'Falafel', 'Chickpeas, parsley, garlic, onion, cumin, coriander, flour', 'Blend all ingredients into a mixture. Form into balls and deep fry until golden brown.', 'falafel.jpg', '2026-07-30 16:34:44'),
(73, 1, 7, 1, 1, 3, 'Hummus', 'Chickpeas, tahini, garlic, lemon juice, olive oil', 'Blend chickpeas, tahini, garlic and lemon juice until smooth. Drizzle with olive oil before serving.', 'hummus.jpg', '2026-07-30 16:34:44'),
(74, 1, 7, 1, 2, 3, 'Stuffed Grape Leaves', 'Grape leaves, rice, onion, parsley, dill, olive oil', 'Fill grape leaves with seasoned rice mixture. Roll tightly and simmer until tender.', 'stuffed_grape_leaves.jpg', '2026-07-30 16:34:44'),
(75, 1, 7, 2, 2, 7, 'Shakshuka', 'Eggs, tomatoes, onions, garlic, bell peppers, paprika', 'Cook vegetables in tomato sauce. Crack eggs into the pan and cook until set.', 'shakshuka.jpg', '2026-07-30 16:34:44'),
(76, 1, 7, 4, 2, 1, 'Grilled Sea Bass', 'Sea bass, lemon, garlic, olive oil, parsley', 'Season the fish and grill until cooked through. Serve with lemon and parsley.', 'grilled_sea_bass.jpg', '2026-07-30 16:34:44'),
(77, 1, 7, 1, 1, 5, 'Couscous Salad', 'Couscous, cucumber, tomatoes, parsley, mint, olive oil, lemon juice', 'Cook the couscous. Mix with chopped vegetables and herbs. Dress with olive oil and lemon juice.', 'couscous_salad.jpg', '2026-07-30 16:34:44'),
(78, 1, 7, 1, 1, 4, 'Lentil Soup', 'Lentils, onion, carrots, celery, garlic, vegetable broth', 'Cook vegetables until soft. Add lentils and broth. Simmer until the lentils are tender.', 'lentil_soup.jpg', '2026-07-30 16:34:44'),
(79, 1, 7, 4, 2, 1, 'Chicken Souvlaki', 'Chicken breast, garlic, oregano, lemon juice, olive oil', 'Marinate the chicken. Thread onto skewers and grill until fully cooked.', 'chicken_souvlaki.jpg', '2026-07-30 16:34:44'),
(80, 1, 7, 1, 1, 3, 'Baba Ganoush', 'Eggplant, tahini, garlic, lemon juice, olive oil', 'Roast the eggplant. Blend with tahini, garlic and lemon juice until smooth.', 'baba_ganoush.jpg', '2026-07-30 16:34:44'),
(81, 1, 8, 3, 1, 1, 'Cheeseburger', 'Ground beef, burger buns, cheddar cheese, lettuce, tomato, onion', 'Cook the beef patties. Add cheese until melted. Assemble the burger with vegetables.', 'cheeseburger.jpg', '2026-07-30 16:34:44'),
(82, 1, 8, 4, 2, 1, 'BBQ Ribs', 'Pork ribs, BBQ sauce, garlic powder, paprika', 'Season the ribs and bake until tender. Brush with BBQ sauce and grill until caramelized.', 'bbq_ribs.jpg', '2026-07-30 16:34:44'),
(83, 1, 8, 3, 2, 1, 'Fried Chicken', 'Chicken pieces, flour, eggs, breadcrumbs, spices, oil', 'Coat chicken in seasoned flour and breadcrumbs. Deep fry until golden and fully cooked.', 'fried_chicken.jpg', '2026-07-30 16:34:44'),
(84, 1, 8, 2, 1, 1, 'Mac and Cheese', 'Macaroni, cheddar cheese, butter, milk', 'Cook macaroni. Prepare cheese sauce and mix with pasta until creamy.', 'mac_and_cheese.jpg', '2026-07-30 16:34:44'),
(85, 1, 8, 3, 2, 3, 'Buffalo Wings', 'Chicken wings, buffalo sauce, butter', 'Bake or fry wings until crispy. Toss with buffalo sauce before serving.', 'buffalo_wings.jpg', '2026-07-30 16:34:44'),
(86, 1, 8, 3, 1, 1, 'Hot Dog', 'Hot dog sausages, buns, ketchup, mustard, onions', 'Cook the sausages. Place in buns and top with ketchup, mustard and onions.', 'hot_dog.jpg', '2026-07-30 16:34:44'),
(87, 1, 8, 2, 1, 7, 'Pancakes', 'Flour, eggs, milk, baking powder, butter', 'Mix the batter. Pour onto a hot pan and cook both sides until golden.', 'pancakes.jpg', '2026-07-30 16:34:44'),
(88, 1, 8, 2, 2, 2, 'Apple Pie', 'Apples, pie crust, sugar, cinnamon, butter', 'Fill the pie crust with apples and spices. Bake until golden brown.', 'apple_pie.jpg', '2026-07-30 16:34:44'),
(89, 1, 8, 2, 1, 5, 'Caesar Salad', 'Romaine lettuce, croutons, parmesan cheese, Caesar dressing', 'Toss lettuce with dressing. Add croutons and parmesan before serving.', 'caesar_salad.jpg', '2026-07-30 16:34:44'),
(90, 1, 8, 4, 3, 1, 'Grilled Steak', 'Beef steak, salt, black pepper, garlic butter', 'Season the steak and grill to your preferred doneness. Top with garlic butter.', 'grilled_steak.jpg', '2026-07-30 16:34:44'),
(91, 1, 9, 1, 2, 1, 'Ratatouille', 'Eggplant, zucchini, tomatoes, bell peppers, onion, garlic', 'Slice vegetables and bake with herbs until tender.', 'ratatouille.jpg', '2026-07-30 16:34:44'),
(92, 1, 9, 3, 3, 1, 'Beef Bourguignon', 'Beef, red wine, mushrooms, carrots, onions, garlic', 'Brown the beef. Simmer slowly with vegetables and wine until tender.', 'beef_bourguignon.jpg', '2026-07-30 16:34:44'),
(93, 1, 9, 2, 2, 4, 'French Onion Soup', 'Onions, butter, beef broth, baguette, Gruyere cheese', 'Caramelize onions. Add broth and simmer. Top with bread and melted cheese.', 'french_onion_soup.jpg', '2026-07-30 16:34:44'),
(94, 1, 9, 3, 3, 1, 'Coq au Vin', 'Chicken, red wine, mushrooms, onions, garlic', 'Brown the chicken. Simmer with vegetables and wine until tender.', 'coq_au_vin.jpg', '2026-07-30 16:34:44'),
(95, 1, 9, 2, 2, 1, 'Quiche Lorraine', 'Pie crust, eggs, cream, bacon, cheese', 'Fill the crust with egg mixture and bacon. Bake until set.', 'quiche_lorraine.jpg', '2026-07-30 16:34:44'),
(96, 1, 9, 2, 1, 2, 'Crepes', 'Flour, eggs, milk, butter', 'Prepare a thin batter. Cook each crepe in a hot pan until lightly golden.', 'crepes.jpg', '2026-07-30 16:34:44'),
(97, 1, 9, 2, 3, 2, 'Croissants', 'Flour, butter, yeast, milk, sugar', 'Prepare laminated dough. Fold repeatedly, shape into croissants and bake until golden.', 'croissants.jpg', '2026-07-30 16:34:44'),
(98, 1, 9, 4, 2, 5, 'Nicoise Salad', 'Tuna, green beans, potatoes, olives, eggs, tomatoes', 'Arrange all ingredients on a plate and drizzle with olive oil dressing.', 'nicoise_salad.jpg', '2026-07-30 16:34:44'),
(99, 1, 9, 3, 3, 4, 'Bouillabaisse', 'White fish, shrimp, mussels, tomatoes, garlic, saffron', 'Cook seafood in seasoned tomato broth until tender. Serve hot.', 'bouillabaisse.jpg', '2026-07-30 16:34:44'),
(100, 1, 9, 2, 2, 2, 'Creme Brulee', 'Heavy cream, egg yolks, sugar, vanilla', 'Bake the custard until set. Chill, sprinkle with sugar and caramelize the top before serving.', 'creme_brulee.jpg', '2026-07-30 16:34:44'),
(101, 1, NULL, NULL, NULL, 7, 'Fried Rice', 'Rice, Oil', 'Pour the oil into the pot and rice', NULL, '2026-08-01 16:42:27'),
(102, 1, NULL, NULL, NULL, 8, 'Fried Rice', 'Burger', 'Burger', 'community_1785607603_f19d8489.jpg', '2026-08-01 18:06:43');

-- --------------------------------------------------------

--
-- Table structure for table `recipe_likes`
--

CREATE TABLE `recipe_likes` (
  `like_id` int(11) NOT NULL,
  `recipe_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `liked_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipe_likes`
--

INSERT INTO `recipe_likes` (`like_id`, `recipe_id`, `user_id`, `liked_at`) VALUES
(1, 1, 1, '2026-07-30 16:48:19'),
(2, 3, 1, '2026-07-30 19:13:53'),
(3, 1, 1, '2026-07-30 19:14:12'),
(4, 5, 1, '2026-07-30 19:14:48'),
(5, 8, 1, '2026-07-30 19:21:25'),
(6, 91, 1, '2026-07-30 19:40:26'),
(7, 71, 1, '2026-07-31 14:03:58'),
(8, 81, 1, '2026-08-01 16:41:16'),
(9, 81, 1, '2026-08-01 16:41:16'),
(10, 101, 1, '2026-08-01 18:04:40');

-- --------------------------------------------------------

--
-- Table structure for table `recipe_views`
--

CREATE TABLE `recipe_views` (
  `view_id` int(11) NOT NULL,
  `recipe_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipe_views`
--

INSERT INTO `recipe_views` (`view_id`, `recipe_id`, `user_id`, `viewed_at`) VALUES
(1, 1, 1, '2026-07-30 17:00:32'),
(2, 1, 1, '2026-07-30 17:00:56'),
(3, 3, 1, '2026-07-30 19:13:43'),
(4, 3, 1, '2026-07-30 19:13:50'),
(5, 1, 1, '2026-07-30 19:14:02'),
(6, 5, 1, '2026-07-30 19:14:44'),
(7, 5, 1, '2026-07-30 19:15:31'),
(8, 5, 1, '2026-07-30 19:15:39'),
(9, 8, 1, '2026-07-30 19:21:07'),
(10, 71, 1, '2026-07-30 19:23:41'),
(11, 71, 1, '2026-07-30 19:23:54'),
(12, 71, 1, '2026-07-30 19:31:08'),
(13, 71, 1, '2026-07-30 19:32:14'),
(14, 71, 1, '2026-07-30 19:32:19'),
(15, 81, 1, '2026-07-30 19:34:42'),
(16, 81, 1, '2026-07-30 19:34:52'),
(17, 81, 1, '2026-07-30 19:35:03'),
(18, 71, 1, '2026-07-30 19:35:14'),
(19, 71, 1, '2026-07-30 19:37:36'),
(20, 71, 1, '2026-07-30 19:38:11'),
(21, 91, 1, '2026-07-30 19:40:22'),
(22, 91, 1, '2026-07-30 19:43:39'),
(23, 91, 1, '2026-07-30 19:43:40'),
(24, 91, 1, '2026-07-30 19:43:41'),
(25, 91, 1, '2026-07-30 19:43:51'),
(26, 91, 1, '2026-07-30 19:43:51'),
(27, 91, 1, '2026-07-30 19:44:15'),
(28, 91, 1, '2026-07-30 19:44:38'),
(29, 91, 1, '2026-07-30 19:44:39'),
(30, 71, 1, '2026-07-30 19:44:54'),
(31, 71, 1, '2026-07-30 19:44:55'),
(32, 71, 1, '2026-07-30 19:44:56'),
(33, 71, 1, '2026-07-30 19:44:57'),
(34, 71, 1, '2026-07-30 19:47:33'),
(35, 71, 1, '2026-07-30 19:48:36'),
(36, 71, 1, '2026-07-30 19:48:45'),
(37, 71, 1, '2026-07-30 19:50:13'),
(38, 71, 1, '2026-07-30 19:51:41'),
(39, 51, 1, '2026-07-30 19:52:10'),
(40, 51, 1, '2026-07-30 19:52:18'),
(41, 51, 1, '2026-07-30 19:52:18'),
(42, 51, 1, '2026-07-30 19:52:19'),
(43, 51, 1, '2026-07-30 19:52:19'),
(44, 51, 1, '2026-07-30 19:52:29'),
(45, 51, 1, '2026-07-30 19:52:39'),
(46, 73, 1, '2026-07-30 19:53:40'),
(47, 73, 1, '2026-07-30 19:53:49'),
(48, 71, 1, '2026-07-31 14:03:50'),
(49, 81, 1, '2026-08-01 16:41:13'),
(50, 101, 1, '2026-08-01 16:50:09'),
(51, 10, 1, '2026-08-01 17:12:19'),
(52, 76, 1, '2026-08-01 17:17:20'),
(53, 71, 1, '2026-08-01 17:21:18'),
(54, 71, 1, '2026-08-01 17:21:58'),
(55, 76, 1, '2026-08-01 17:25:03'),
(56, 76, 1, '2026-08-01 17:25:07'),
(57, 76, 1, '2026-08-01 17:25:08'),
(58, 71, 1, '2026-08-01 17:25:29'),
(59, 71, 1, '2026-08-01 17:25:33'),
(60, 71, 1, '2026-08-01 17:25:53');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `failed_attempts` int(11) DEFAULT 0,
  `account_locked_until` datetime DEFAULT NULL,
  `accept_privacy` tinyint(1) NOT NULL DEFAULT 0,
  `accept_terms` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `first_name`, `last_name`, `email`, `password`, `failed_attempts`, `account_locked_until`, `created_at`) VALUES
(1, 'Su', 'Noe', 'nsumyat010@gmail.com', '$2y$10$KFS/EH08phMSaN2pz4Ftye8Ku/588dAWPOT.cSsvXCb.UJZGjhvp2', 0, NULL, '2026-07-29 17:51:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `recipe_id` (`recipe_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `community_comments`
--
ALTER TABLE `community_comments`
  ADD PRIMARY KEY (`communitycomment_id`),
  ADD KEY `idx_recipe_id` (`recipe_id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `community_cookbook`
--
ALTER TABLE `community_cookbook`
  ADD PRIMARY KEY (`post_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `recipe_id` (`recipe_id`);

--
-- Indexes for table `community_view`
--
ALTER TABLE `community_view`
  ADD PRIMARY KEY (`view_id`),
  ADD KEY `recipe_id` (`recipe_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `comunity_likes`
--
ALTER TABLE `comunity_likes`
  ADD PRIMARY KEY (`like_id`),
  ADD KEY `recipe_id` (`recipe_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`message_id`);

--
-- Indexes for table `cooking_difficulty`
--
ALTER TABLE `cooking_difficulty`
  ADD PRIMARY KEY (`difficulty_id`);

--
-- Indexes for table `cuisine_types`
--
ALTER TABLE `cuisine_types`
  ADD PRIMARY KEY (`cuisine_id`);

--
-- Indexes for table `culinary_resources`
--
ALTER TABLE `culinary_resources`
  ADD PRIMARY KEY (`resource_id`);

--
-- Indexes for table `dietary_preferences`
--
ALTER TABLE `dietary_preferences`
  ADD PRIMARY KEY (`diet_id`);

--
-- Indexes for table `educational_resources`
--
ALTER TABLE `educational_resources`
  ADD PRIMARY KEY (`resource_id`);

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`recipe_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `cuisine_id` (`cuisine_id`),
  ADD KEY `diet_id` (`diet_id`),
  ADD KEY `difficulty_id` (`difficulty_id`),
  ADD KEY `fk_recipe_category` (`category_id`);

--
-- Indexes for table `recipe_likes`
--
ALTER TABLE `recipe_likes`
  ADD PRIMARY KEY (`like_id`),
  ADD KEY `recipe_id` (`recipe_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `recipe_views`
--
ALTER TABLE `recipe_views`
  ADD PRIMARY KEY (`view_id`),
  ADD KEY `recipe_id` (`recipe_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `community_comments`
--
ALTER TABLE `community_comments`
  MODIFY `communitycomment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `community_cookbook`
--
ALTER TABLE `community_cookbook`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `community_view`
--
ALTER TABLE `community_view`
  MODIFY `view_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `comunity_likes`
--
ALTER TABLE `comunity_likes`
  MODIFY `like_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cooking_difficulty`
--
ALTER TABLE `cooking_difficulty`
  MODIFY `difficulty_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `cuisine_types`
--
ALTER TABLE `cuisine_types`
  MODIFY `cuisine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `culinary_resources`
--
ALTER TABLE `culinary_resources`
  MODIFY `resource_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `dietary_preferences`
--
ALTER TABLE `dietary_preferences`
  MODIFY `diet_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `educational_resources`
--
ALTER TABLE `educational_resources`
  MODIFY `resource_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `recipe_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table `recipe_likes`
--
ALTER TABLE `recipe_likes`
  MODIFY `like_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `recipe_views`
--
ALTER TABLE `recipe_views`
  MODIFY `view_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`),
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `community_comments`
--
ALTER TABLE `community_comments`
  ADD CONSTRAINT `fk_comments_recipe` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `community_cookbook`
--
ALTER TABLE `community_cookbook`
  ADD CONSTRAINT `community_cookbook_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `community_cookbook_ibfk_2` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`);

--
-- Constraints for table `community_view`
--
ALTER TABLE `community_view`
  ADD CONSTRAINT `community_view_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `community_view` (`view_id`),
  ADD CONSTRAINT `community_view_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `community_view` (`view_id`);

--
-- Constraints for table `comunity_likes`
--
ALTER TABLE `comunity_likes`
  ADD CONSTRAINT `comunity_likes_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `comunity_likes` (`like_id`),
  ADD CONSTRAINT `comunity_likes_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `comunity_likes` (`like_id`);

--
-- Constraints for table `recipes`
--
ALTER TABLE `recipes`
  ADD CONSTRAINT `fk_recipe_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recipes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `recipes_ibfk_2` FOREIGN KEY (`cuisine_id`) REFERENCES `cuisine_types` (`cuisine_id`),
  ADD CONSTRAINT `recipes_ibfk_3` FOREIGN KEY (`diet_id`) REFERENCES `dietary_preferences` (`diet_id`),
  ADD CONSTRAINT `recipes_ibfk_4` FOREIGN KEY (`difficulty_id`) REFERENCES `cooking_difficulty` (`difficulty_id`);

--
-- Constraints for table `recipe_likes`
--
ALTER TABLE `recipe_likes`
  ADD CONSTRAINT `recipe_likes_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`),
  ADD CONSTRAINT `recipe_likes_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `recipe_views`
--
ALTER TABLE `recipe_views`
  ADD CONSTRAINT `recipe_views_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`),
  ADD CONSTRAINT `recipe_views_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
