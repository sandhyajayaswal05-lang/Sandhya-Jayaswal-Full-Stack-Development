<?php
require 'session_config.php';
require_once 'functions.php';
require_once 'functions.php';

$featuredCourses = [

    [
        "title" => "Webdevelopment",
        "description" => "Learn the basics of HTML and CSS.",
        "image" => "https://images.unsplash.com/photo-1505238680356-667803448bb6?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
        "alt" => "Computer and Laptop",
        "category" => [
            "Level" => "Beginner",
            "Length" => "6 weeks"
        ]
    ],

    [
        "title" => "Programming",
        "description" => "Learn programming and problem solving.",
        "image" => "https://images.unsplash.com/photo-1518773553398-650c184e0bb3?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
        "alt" => "Programming on a computer",
        "category" => [
            "Level" => "Intermediate",
            "Length" => "8 weeks"
        ]
    ],

    [
        "title" => "Computer Skills",
        "description" => "Improve your basic computer skills.",
        "image" => "https://images.unsplash.com/photo-1584697964328-b1e7f63dca95?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
        "alt" => "Laptop on a desk",
        "category" => [
            "Level" => "Beginner",
            "Length" => "5 weeks"
        ]
    ]

];

$beginnerCourses = getCoursesByLevel($featuredCourses, "Beginner");
$courseSummaries = getCourseSummaries($featuredCourses);
$totalWeeks = getTotalWeeks($featuredCourses);

?>

<!DOCTYPE HTML>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Learning Resources</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <header>
        <h1>Student Learning Resources</h1>
        <p>Useful materials to help students learn</p>
    </header>

    <nav>
        <a href="#home">Home</a>
        <a href="#courses">Courses</a>
        <a href="#resources">Resources</a>
        <a href="#media">Media</a>
    </nav>

    <main>
        <section id="home">
            <h2>Welcome</h2>
            <figure>
                <img src="https://images.unsplash.com/photo-1588580000645-4562a6d2c839?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D"
                     alt="Books and study materials">
            </figure>

            <p>Welcome to our website. Here students can find useful learning materials and improve their knowledge.</p>
        </section>

        <section id="courses">
            <h2>Our Courses</h2>

            <div class="course-container">

                <?php foreach ($featuredCourses as $course): ?>

                    <article>
                        <img src="<?php echo htmlspecialchars($course["image"]); ?>"
                             alt="<?php echo htmlspecialchars($course["alt"]); ?>">

                        <h3><?php echo htmlspecialchars($course["title"]); ?></h3>

                        <p><?php echo htmlspecialchars($course["description"]); ?></p>
                    </article>

                <?php endforeach; ?>

            </div>

            <h3>Beginner Courses</h3>

            <ul>
                <?php foreach ($beginnerCourses as $course): ?>
                    <li><?php echo htmlspecialchars($course["title"]); ?></li>
                <?php endforeach; ?>
            </ul>

            <h3>Course at a Glance</h3>

            <ul>
                <?php foreach ($courseSummaries as $summary): ?>
                    <li><?php echo htmlspecialchars($summary); ?></li>
                <?php endforeach; ?>
            </ul>

            <p>Total study time: <?php echo formatDuration($totalWeeks); ?></p>

        </section>

        <section id="resources">
            <h2>Learning Resources</h2>

            <div class="resource-container">

                <article>
                    <h3>HTML Learning</h3>
                    <p>Learn about HTML tags and webpage structure.</p>
                    <a href="https://www.w3schools.com/html/">Learn HTML</a>
                </article>

                <article>
                    <h3>CSS Learning</h3>
                    <p>Learn how to style your webpages.</p>
                    <a href="https://www.w3schools.com/css/">Learn CSS</a>
                </article>

                <aside>
                    <h3>Study Tips</h3>
                    <ul>
                        <li>Make a study timetable.</li>
                        <li>Practise every day.</li>
                        <li>Take regular breaks.</li>
                    </ul>
                </aside>

            </div>
        </section>

        <section id="media">
            <h2>Learning Media</h2>

            <h3>Learning Video</h3>

            <video width="300" controls>
                <source src="video/learning.mp4" type="video/mp4">
                Your browser does not support video.
            </video>

            <h3>Learning Audio</h3>

            <audio controls>
                <source src="audio/learning.mp3" type="audio/mpeg">
                Your browser does not support audio.
            </audio>
        </section>

    </main>

    <footer>
        <p>&copy; 2026 Student Learning Resources</p>
    </footer>

</body>
</html>
