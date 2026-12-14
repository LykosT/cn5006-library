-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Εξυπηρετητής: 127.0.0.1
-- Χρόνος δημιουργίας: 14 Δεκ 2026 στις 18:21:50
-- Έκδοση διακομιστή: 10.11.19-MariaDB
-- Έκδοση PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Βάση δεδομένων: `library_db`
--

-- --------------------------------------------------------

--
-- Δομή πίνακα για τον πίνακα `books`
--

CREATE TABLE `books` (
  `book_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `year` smallint(5) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Άδειασμα δεδομένων του πίνακα `books`
--

INSERT INTO `books` (`book_id`, `title`, `author`, `isbn`, `year`, `description`, `created_at`) VALUES
(1, 'Ο θείος Τάκης', 'Γιάννης Ξανθούλης', '960-442-076-3', 2005, 'Κατηγορία: Νεότερη ελληνική λογοτεχνία.', '2026-12-12 17:46:23'),
(2, 'Η μαριονέτα', 'Daniel Cole', '978-618-03-1075-7', 2017, 'Κατηγορία: Αγγλική πεζογραφία.', '2026-12-12 17:46:23'),
(3, 'Ο μαύρος πύργος ΙV', 'Stephen King', '978-960-620-469-2', 2017, 'Ο μάγος και η γυάλινη σφαίρα. Κατηγορία: Πεζογραφία.', '2026-12-12 17:46:23'),
(4, 'Πορφυρά ποτάμια', 'Ζαν-Κριστόφ Γκρανζέ', '978-960-594-015-7', 2017, 'Μυθιστόρημα. Κατηγορία: Γαλλική πεζογραφία.', '2026-12-12 17:46:23'),
(5, 'Ανακάλυψε τον τρόπο που σχετίζεσαι', 'Γιώργος Πιντέρης', '960-349-007-5', 1995, 'Διαλέγοντας σύντροφο. Κατηγορία: Εφαρμοσμένη ψυχολογία.', '2026-12-12 17:46:23'),
(6, 'Οι κατσαρίδες', 'Jo Nesbo', '978-960-566-6156', 2014, 'Κατηγορία: Άλλες γερμανικές λογοτεχνίες.', '2026-12-12 17:46:23'),
(7, 'Ο τρόφιμος', 'Sebastian Fitzek', '978-960-653-030-2', 2020, 'Κατηγορία: Γερμανική πεζογραφία.', '2026-12-12 17:46:23'),
(8, 'Θεωρία και πρακτική στο χρώμα', 'Χοσέ Μ. Παρραμόν', '960-7026-92-6', 1997, 'Κατηγορία: Τεχνικές, εξοπλισμός, υλικά, μορφές.', '2026-12-12 17:46:23'),
(9, 'Η ετυμηγορία του Καραβάτζο', 'Μάρκο ντε Φράνκι', '978-618-07-0634-5', 2023, 'Αστυνομικό μυθιστόρημα. Κατηγορία: Ιταλική πεζογραφία.', '2026-12-12 17:46:23'),
(10, 'Χουρέμ', 'Ντεμίτ Αλτινγελεκλίογλου', '978-960-14-2575-7', 2012, 'Κατηγορία: Αλταϊκές, ουραλικές, υπερβόρειες.', '2026-12-12 17:46:23'),
(11, 'Ιησούς, ο μεγάλος άγνωστος', 'Χουάν Άριας', '960-14-0649-2', 2001, 'Κατηγορία: Ο Ιησούς Χριστός και η οικογένειά του.', '2026-12-12 17:46:23'),
(12, 'Η κρυφή γοητεία του εντέρου', 'Giulia Enders', '978-960-16-6515-3', 2017, 'Στα άδυτα του πιο παρεξηγημένου οργάνου του ανθρώπινου σώματος. Κατηγορία: Νόσοι.', '2026-12-12 17:46:23'),
(13, 'Δίκαιοι και άδικοι πόλεμοι', 'Michael Walzer', '978-960-426-457-5', 2008, 'Σκοποί, κανόνες, μέσα, εγκλήματα και θεωρία πολέμου 428 π.Χ.-2003 μ.Χ. Κατηγορία: Στρατιωτικές επιστήμες.', '2026-12-12 17:46:23'),
(14, 'Το ξύπνημα της τίγρης', 'Peter A. Levine', '978-960-635-891-3', 2024, 'Θεραπεύοντας το τραύμα. Κατηγορία: Ανθρώπινη φυσιολογία.', '2026-12-12 17:46:23'),
(15, 'Τα πρόσωπα της απιστίας', 'Esther Perel', '978-618-84065-1-3', 2018, 'Κατηγορία: Κουλτούρα και θεσμοί.', '2026-12-12 17:46:23'),
(16, 'Με το τάνγκο στην καρδιά', 'Έλια Μπαρθελό', '978-960-16-3416-6', 2010, 'Κατηγορία: Ισπανική πεζογραφία.', '2026-12-12 17:46:23'),
(17, 'Κατανοώντας το βρέφος σας', 'Λίζα Μίλερ', '978-960-03-4326-7', 1995, 'Κατηγορία: Διαφορική και εξελικτική ψυχολογία.', '2026-12-12 17:46:23'),
(18, 'Που είμαστε και που πάμε;', 'Στάθης Καλύβας', '978-618-03-0780-1', 2016, 'Διατρέχοντας την κρίση (2009-2016) και ατενίζοντας το μέλλον. Κατηγορία: Παραγωγή.', '2026-12-12 17:46:23'),
(19, 'Ρωγμές του σύγχρονου κόσμου', 'Στιγκ Λάρσον', '978-960-496-498-7', 2011, 'Σκέψεις του διάσημου συγγραφέα σχετικά με τις ρωγμές στην πρόσοψη του σύγχρονου κόσμου. Κατηγορία: Πολιτικές Επιστήμες.', '2026-12-12 17:46:23'),
(20, 'Frida', 'Chiara Pasqualetti Johnson', '978-618-5766-73-3', 2024, 'Γυναίκα, καλλιτέχνιδα, είδωλο. Κατηγορία: Θεώρηση ιστορική, γεωγραφική, προσώπων.', '2026-12-12 17:46:23'),
(21, 'Μυστικές οργανώσεις', 'Philip Gardiner', '978-960-535-346-9', 2008, 'Αποκαλύψεις για τους Μασόνους, τους Ναΐτες, τους Πεφωτισμένους, τους Ναζί και τους Οφιολάτρες. Κατηγορία: Ενώσεις.', '2026-12-12 17:46:23'),
(22, 'Αφανής ιστορία', 'Brian Haughton', '978-960-535-621-7', 2009, 'Χαμένοι πολιτισμοί, μυστήρια της αρχαιότητας. Κατηγορία: Ιστορία του αρχαίου κόσμου έως το 499 μ.Χ.', '2026-12-12 17:46:23'),
(23, 'Ταξιδεύοντας', 'Νίκος Καζαντζάκης', '978-618-5357-02-3', 2018, 'Ιαπωνία-Κίνα. Κατηγορία: Στην Ασία.', '2026-12-12 17:46:23'),
(24, 'Η τελευταία λέξη', 'Μαρίνα Πετροπούλου', '978-960-14-1916-9', 2009, 'Κατηγορία: Νεότερη ελληνική λογοτεχνία.', '2026-12-12 17:46:23'),
(25, 'Οι μεσημβρινοί της ζωής', 'Μαίρη Κόντζογλου', '978-960-14-2473-6', 2011, 'Στη γη της αγάπης (3ος τόμος). Κατηγορία: Νεότερη ελληνική λογοτεχνία.', '2026-12-12 17:46:23');

-- --------------------------------------------------------

--
-- Δομή πίνακα για τον πίνακα `loans`
--

CREATE TABLE `loans` (
  `loan_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `reservation_id` int(11) DEFAULT NULL,
  `loan_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `due_date` datetime NOT NULL,
  `returned_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Δομή πίνακα για τον πίνακα `reservations`
--

CREATE TABLE `reservations` (
  `reservation_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `reserved_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('active','cancelled','fulfilled') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Δομή πίνακα για τον πίνακα `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Άδειασμα δεδομένων του πίνακα `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`) VALUES
(2, 'librarian'),
(1, 'member');

-- --------------------------------------------------------

--
-- Δομή πίνακα για τον πίνακα `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Άδειασμα δεδομένων του πίνακα `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password_hash`, `role_id`, `created_at`) VALUES
(2, 'test', 'test@test.test', '$2y$12$rPH6./B3ClqlUovsemjYLem1jJO1qlXRfwbB/sI6Olg.Q7T2rIWYe', 1, '2026-12-11 12:30:21'),
(15, 'memb', 'memb@memb.example', '$2y$12$B1ndwD5w908qWSWRktgVn.kC53IUjzp8QMi9qhU.ecERJYoB5E/gW', 1, '2026-12-14 17:08:52'),
(16, 'libr2026', 'libr@libr.example', '$2y$12$HmUpFoFOtcnG1TW5rIy1cu8.F.sHKBlPLN2hEWYd2gf8G455gAN/i', 2, '2026-12-14 17:10:23');

--
-- Ευρετήρια για άχρηστους πίνακες
--

--
-- Ευρετήρια για πίνακα `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`book_id`);

--
-- Ευρετήρια για πίνακα `loans`
--
ALTER TABLE `loans`
  ADD PRIMARY KEY (`loan_id`),
  ADD KEY `fk_loans_user` (`user_id`),
  ADD KEY `fk_loans_book` (`book_id`),
  ADD KEY `fk_loans_reservation` (`reservation_id`);

--
-- Ευρετήρια για πίνακα `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`reservation_id`),
  ADD KEY `fk_reservations_user` (`user_id`),
  ADD KEY `fk_reservations_book` (`book_id`);

--
-- Ευρετήρια για πίνακα `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Ευρετήρια για πίνακα `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_role` (`role_id`);

--
-- AUTO_INCREMENT για άχρηστους πίνακες
--

--
-- AUTO_INCREMENT για πίνακα `books`
--
ALTER TABLE `books`
  MODIFY `book_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT για πίνακα `loans`
--
ALTER TABLE `loans`
  MODIFY `loan_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT για πίνακα `reservations`
--
ALTER TABLE `reservations`
  MODIFY `reservation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT για πίνακα `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT για πίνακα `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Περιορισμοί για άχρηστους πίνακες
--

--
-- Περιορισμοί για πίνακα `loans`
--
ALTER TABLE `loans`
  ADD CONSTRAINT `fk_loans_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loans_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loans_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Περιορισμοί για πίνακα `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `fk_reservations_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_reservations_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Περιορισμοί για πίνακα `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
