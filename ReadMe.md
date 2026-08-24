# FoodFusion

Fresh, Healthy & Sustainable Meals Delivered to Your Door

FoodFusion is a web-based culinary platform that brings chef-crafted, sustainable meals directly to your table. Our mission is to make healthy, delicious food accessible to everyone while promoting eco-friendly practices and community engagement.



## Features

### Recipe Exploration
- Browse a curated selection of chef-crafted meals from around the world
- Filter recipes by cuisine, dietary preference, or difficulty level
- Discover 10+ healthy meal ideas including salads, main courses, and desserts

### Community Cookbook
- Share your favorite recipes with the FoodFusion community
- Upload recipe photos and cooking tips
- Connect with fellow food lovers and culinary enthusiasts

### Culinary Resources
- Downloadable recipe cards for offline access
- Step-by-step cooking tutorials
- Instructional videos to sharpen your culinary skills

### Educational Resources
- Learn about sustainable cooking practices
- Explore topics on renewable energy and eco-friendly food preparation
- Access infographics and educational materials

### User Authentication
- Secure user registration and login system
- Account lockout protection after 3 failed login attempts
- Password recovery via email
- Session management for personalized experience



## Technology Stack

 Technology and Purpose 

 HTML5-Semantic page structure and accessibility |
 CSS3-Responsive design, animations, and modern styling |
 JavaScript-Client-side interactivity and API communication |
PHP-Server-side logic and API endpoints |
MySQL-Database management (foodfusion_db) |
Font Awesome-Icon library for UI elements |
Google Fonts-Typography (Bebas Neue, Inter, Playfair Display) |


## Project Structure

FoodFusion/
├── index.html                  # Landing page with hero slideshow
├── foodfusion_db.sql           # Database schema and seed data
├── ReadMe.md                   # Project documentation
│
├── Html/                       # Page templates
│   ├── about.html              # About FoodFusion
│   ├── community.html          # Community cookbook
│   ├── contact.html            # Contact form
│   ├── educational.html        # Educational resources
│   ├── forgot_password.html    # Password recovery
│   ├── login.html              # User login
│   ├── privacy-policy.html     # Privacy policy
│   ├── recipe.html             # Individual recipe view
│   ├── recipes.html            # Recipe browsing & filtering
│   ├── register.html           # User registration
│   ├── resources.html          # Culinary resources
│   └── terms-of-service.html   # Terms of service
│
├── Css/
│   └── style.css               # Global stylesheet
│
├── Javascript/
│   ├── auth.js                 # Authentication logic (login/register/lockout)
│   └── main.js                 # UI interactions and page functionality
│
├── api/                        # PHP backend
│   ├── config.php              # Database configuration
│   ├── foodfusion.php          # Main API endpoint
│   ├── login.php               # Login handler
│   ├── register.php            # Registration handler
│   ├── forgot_password.php     # Password recovery
│   ├── recipes.php             # Recipe CRUD operations
│   ├── community.php           # Community features
│   ├── resources.php           # Resource management
│   ├── educational.php         # Educational content
│   └── download.php            # File download handler
│
└── asset/
   ├── photos/                 # Image assets (heroes, food photos)   └── recipes/                # Recipe images and media


## Getting Started

### Prerequisites
-Web Server: Apache with PHP supports with XAMPP
-Database: MySQL
-Browser: Chrome, Firefox, Edge, Safari

### Installation

1.Clone or download-the project files to your web server's document root `htdocs` for XAMPP:

C:\xampp\htdocs\214366_Su Myat Noe_BEWD_code\

2.Import the database:
- Open phpMyAdmin (`http://localhost/phpmyadmin`)
- Create a new database named `foodfusion_db`
- Import the `foodfusion_db.sql` file

3.Configure the database connection (if needed):
- Edit `api/config.php` and update the database credentials:
     php
     $servername = "127.0.0.1";
     $username = "root";
     $password = "";
     $dbname = "foodfusion_db";
     $port = 3306;
     

4.Start the server:
  - Launch Apache and MySQL from your XAMPP control panel
   - Open your browser and navigate to:
      http://localhost/214366_Su Myat Noe_BEWD_code/
     


## Pages Overview

Page Description 

Home-Hero slideshow, welcome section, featured recipe cards, and quick links 
Recipes-Filterable grid of recipes by cuisine, diet, and difficulty
Community-Share recipes, tips, and culinary experiences with other members
About Us-FoodFusion's story, mission, values, and team
Culinary Resources-Downloadable recipe cards, tutorials, and videos |
Educational-Resources on sustainable cooking and renewable energy |
Contact Us-Contact form for questions, feedback, and inquiries |
Login / Register-Secure authentication with account lockout protection 


## Security Features

Password Hashing: All passwords are securely hashed using `password_hash()` with `PASSWORD_DEFAULT`
Account Lockout: Accounts are temporarily locked after 3 failed login attempts (3-minute cooldown)
Input Validation: Server-side validation for all form submissions
Prepared Statements: SQL injection prevention using MySQLi prepared statements
Email Validation: Proper email format verification during registration



## Design Highlights

Responsive Design: Fully optimized for desktop, tablet, and mobile devices
Modern UI: Clean, professional design with smooth animations and transitions
Accessibility: Semantic HTML5 markup with ARIA labels for screen readers
Typography: Custom font pairing with Bebas Neue (headings), Inter (body), and Playfair Display (accents)
Hero Slideshow: Dynamic image carousel with smooth transitions



## Author

Su Myat Noe
Student ID: 214366  
Module: BEWD (Back-End Web Development)

