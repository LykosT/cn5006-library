<?php
// Κλάση σύνδεσης με τη βάση μέσω PDO (PHP Data Objects), του εργαλείου της PHP για βάσεις δεδομένων.
// Γράφουμε τη σύνδεση μία φορά εδώ, αντί να την επαναλαμβάνουμε σε κάθε σελίδα.

// Φορτώνει μία φορά το config.php, γιατί από εκεί παίρνουμε τα στοιχεία της βάσης (DB_HOST, DB_NAME κ.λπ.).
require_once __DIR__ . '/config.php';

// Η κλάση συγκεντρώνει ό,τι αφορά τη σύνδεση με τη βάση.
class Database
{
    // Κρατά την κοινή σύνδεση, ή null αν δεν υπάρχει ακόμα. Είναι private, ώστε να μην την αλλάζει άλλος κώδικας.
    private static ?PDO $connection = null;

    // Επιστρέφει τη σύνδεση. Είναι static, άρα καλείται ως Database::getConnection() χωρίς να φτιάξουμε αντικείμενο.
    public static function getConnection(): PDO
    {
        // Ελέγχει αν δεν υπάρχει ήδη σύνδεση, ώστε να μην ανοίγουμε νέα σε κάθε κλήση και επιβαρύνουμε τη βάση.
        if (self::$connection === null) {
            // Το DSN είναι η «διεύθυνση» της βάσης: server, όνομα και κωδικοποίηση. Το utf8mb4 εμφανίζει σωστά τα ελληνικά.
            $dsn = 'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4';

            // Ανοίγει τη σύνδεση με τα στοιχεία του config.php και την αποθηκεύει για να ξαναχρησιμοποιηθεί.
            self::$connection = new PDO($dsn, DB_USER, DB_PASS, [
                // Σε σφάλμα της βάσης προκαλεί PDOException, ώστε τα λάθη να μην περνούν απαρατήρητα.
                PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
                // Επιστρέφει κάθε γραμμή με τα ονόματα των στηλών, ώστε να γράφουμε $user['email'] αντί για $user[1].
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                // Χρησιμοποιεί τα πραγματικά prepared statements της βάσης, που στέλνουν χωριστά την εντολή SQL από τα δεδομένα.
                PDO::ATTR_EMULATE_PREPARES   => false,
            ]);
        }

        // Επιστρέφει τη σύνδεση, είτε μόλις δημιουργήθηκε είτε υπήρχε ήδη.
        return self::$connection;
    }
}
