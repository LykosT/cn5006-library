// Έλεγχος των φορμών εγγραφής και σύνδεσης στον browser.
// Δείχνει τα λάθη κάτω από κάθε πεδίο πριν σταλεί η φόρμα.
// Η PHP ξανακάνει όλους τους ελέγχους, γιατί η JavaScript μπορεί να απενεργοποιηθεί.

// ---------- Βοηθητικές συναρτήσεις ----------

// Δείχνει ένα μήνυμα λάθους κάτω από το πεδίο. Αν το μήνυμα είναι κενό, σβήνει το λάθος.
function showError(input, message) {
  // Το μήνυμα έχει id σαν "email-error", για να το βρίσκουμε ξανά.
  let errorSpan = document.getElementById(input.id + "-error");

  // Την πρώτη φορά δεν υπάρχει, οπότε το φτιάχνουμε.
  if (errorSpan === null) {
    errorSpan = document.createElement("span");
    errorSpan.id = input.id + "-error";
    errorSpan.className = "field-error";
    // Το βάζουμε στο τέλος της παραγράφου του πεδίου.
    input.parentNode.appendChild(errorSpan);
  }

  // Γράφουμε το μήνυμα.
  errorSpan.textContent = message;

  // Κόκκινο περίγραμμα αν υπάρχει λάθος, κανονικό αν δεν υπάρχει.
  if (message === "") {
    input.classList.remove("is-invalid");
  } else {
    input.classList.add("is-invalid");
  }
}

// Ελέγχει αν ένα email έχει τη μορφή κάτι@κάτι.κάτι
function isValidEmail(email) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
}

// Προσθέτει κουμπί «Εμφάνιση» κάτω από ένα πεδίο κωδικού.
function addShowButton(input) {
  // Φτιάχνουμε το κουμπί.
  const button = document.createElement("button");
  // Το type="button" εμποδίζει το κουμπί να στείλει τη φόρμα.
  button.type = "button";
  button.className = "toggle-password";
  button.textContent = "Εμφάνιση";

  // Με κάθε κλικ ο κωδικός φαίνεται ή κρύβεται.
  button.addEventListener("click", function () {
    if (input.type === "password") {
      input.type = "text";
      button.textContent = "Απόκρυψη";
    } else {
      input.type = "password";
      button.textContent = "Εμφάνιση";
    }
  });

  // Βάζουμε το κουμπί ακριβώς μετά το πεδίο.
  input.parentNode.insertBefore(button, input.nextSibling);
}

// ---------- Φόρμα εγγραφής ----------

const registerForm = document.getElementById("register-form");

// Ο κώδικας τρέχει μόνο αν η σελίδα έχει τη φόρμα εγγραφής.
if (registerForm !== null) {
  // Τα πεδία της φόρμας.
  const usernameInput = document.getElementById("username");
  const emailInput = document.getElementById("email");
  const passwordInput = document.getElementById("password");
  const confirmInput = document.getElementById("confirm");
  const roleSelect = document.getElementById("role");
  const codeInput = document.getElementById("code");

  // Κλείνουμε τα έτοιμα μηνύματα του browser, για να φαίνονται τα δικά μας.
  registerForm.noValidate = true;

  // Όνομα χρήστη: 3 έως 50 χαρακτήρες.
  function checkUsername() {
    const length = usernameInput.value.trim().length;
    if (length < 3 || length > 50) {
      showError(usernameInput, "Το όνομα χρήστη πρέπει να έχει 3 έως 50 χαρακτήρες.");
      return false;
    }
    showError(usernameInput, "");
    return true;
  }

  // Email: σωστή μορφή και έως 100 χαρακτήρες.
  function checkEmail() {
    const email = emailInput.value.trim();
    if (!isValidEmail(email) || email.length > 100) {
      showError(emailInput, "Γράψε ένα έγκυρο email.");
      return false;
    }
    showError(emailInput, "");
    return true;
  }

  // Κωδικός: τουλάχιστον 8 χαρακτήρες.
  function checkPassword() {
    if (passwordInput.value.length < 8) {
      showError(passwordInput, "Ο κωδικός πρόσβασης πρέπει να έχει τουλάχιστον 8 χαρακτήρες.");
      return false;
    }
    showError(passwordInput, "");
    return true;
  }

  // Επιβεβαίωση: δεν είναι κενή και είναι ίδια με τον κωδικό.
  function checkConfirm() {
    if (confirmInput.value === "") {
      showError(confirmInput, "Γράψε ξανά τον κωδικό πρόσβασης.");
      return false;
    }
    if (confirmInput.value !== passwordInput.value) {
      showError(confirmInput, "Οι κωδικοί πρόσβασης δεν ταιριάζουν.");
      return false;
    }
    showError(confirmInput, "");
    return true;
  }

  // Ρόλος: πρέπει να έχει επιλεγεί.
  function checkRole() {
    if (roleSelect.value === "") {
      showError(roleSelect, "Επίλεξε ρόλο.");
      return false;
    }
    showError(roleSelect, "");
    return true;
  }

  // Κωδικός εγγραφής: δεν είναι κενός. Αν είναι σωστός, το ελέγχει μόνο ο server.
  function checkCode() {
    if (codeInput.value.trim() === "") {
      showError(codeInput, "Γράψε τον κωδικό εγγραφής.");
      return false;
    }
    showError(codeInput, "");
    return true;
  }

  // Κάθε πεδίο ελέγχεται όταν ο χρήστης φεύγει από αυτό (blur).
  usernameInput.addEventListener("blur", checkUsername);
  emailInput.addEventListener("blur", checkEmail);
  passwordInput.addEventListener("blur", checkPassword);
  confirmInput.addEventListener("blur", checkConfirm);
  roleSelect.addEventListener("change", checkRole);
  codeInput.addEventListener("blur", checkCode);

  // Όταν πατηθεί «Εγγραφή», ελέγχουμε όλα τα πεδία.
  registerForm.addEventListener("submit", function (event) {
    let valid = true;

    // Καλούμε κάθε έλεγχο, ώστε να φανούν όλα τα λάθη μαζί.
    if (!checkUsername()) { valid = false; }
    if (!checkEmail()) { valid = false; }
    if (!checkPassword()) { valid = false; }
    if (!checkConfirm()) { valid = false; }
    if (!checkRole()) { valid = false; }
    if (!checkCode()) { valid = false; }

    // Αν υπάρχει λάθος, η φόρμα δεν στέλνεται.
    if (!valid) {
      event.preventDefault();
    }
  });

  // ----- Ένδειξη ισχύος κωδικού -----

  // Το κείμενο της ένδειξης, κάτω από τον κωδικό.
  const strengthSpan = document.createElement("span");
  strengthSpan.className = "password-strength";
  passwordInput.parentNode.appendChild(strengthSpan);

  // Σε κάθε πλήκτρο υπολογίζουμε πόσο δυνατός είναι ο κωδικός.
  passwordInput.addEventListener("input", function () {
    const password = passwordInput.value;

    // Αν το πεδίο είναι άδειο, δεν δείχνουμε τίποτα.
    if (password === "") {
      strengthSpan.textContent = "";
      return;
    }

    // Ένας πόντος για κάθε καλό χαρακτηριστικό.
    let points = 0;
    if (password.length >= 8) { points++; } // αρκετά μεγάλος
    if (/[0-9]/.test(password)) { points++; } // έχει αριθμό
    if (/[A-ZΑ-Ω]/.test(password)) { points++; } // έχει κεφαλαίο
    if (/[!@#$%^&*?_.-]/.test(password)) { points++; } // έχει σύμβολο

    // Λίγοι πόντοι: αδύναμος. Μεσαίοι: μέτριος. Όλοι: ισχυρός.
    if (points <= 1) {
      strengthSpan.textContent = "Ισχύς κωδικού: Αδύναμος";
      strengthSpan.className = "password-strength strength-weak";
    } else if (points <= 3) {
      strengthSpan.textContent = "Ισχύς κωδικού: Μέτριος";
      strengthSpan.className = "password-strength strength-medium";
    } else {
      strengthSpan.textContent = "Ισχύς κωδικού: Ισχυρός";
      strengthSpan.className = "password-strength strength-strong";
    }
  });

  // ----- Κουμπιά εμφάνισης κωδικού -----
  addShowButton(passwordInput);
  addShowButton(confirmInput);

  // ----- Υπόδειξη για τον κωδικό εγγραφής -----

  // Το κείμενο της υπόδειξης, κάτω από τον ρόλο.
  const hintSpan = document.createElement("span");
  hintSpan.className = "field-hint";
  roleSelect.parentNode.appendChild(hintSpan);

  // Δείχνει την υπόδειξη του ρόλου που επιλέχθηκε.
  // Το κείμενο βρίσκεται στο data-hint κάθε επιλογής, μέσα στο register.php.
  function updateHint() {
    const selectedOption = roleSelect.options[roleSelect.selectedIndex];
    hintSpan.textContent = selectedOption.getAttribute("data-hint") || "";
  }

  // Αλλάζει κάθε φορά που αλλάζει ο ρόλος.
  roleSelect.addEventListener("change", updateHint);
  // Και μία φορά στην αρχή, αν η σελίδα ξαναφόρτωσε με ρόλο επιλεγμένο.
  updateHint();
}

// ---------- Φόρμα σύνδεσης ----------

const loginForm = document.getElementById("login-form");

// Ο κώδικας τρέχει μόνο αν η σελίδα έχει τη φόρμα σύνδεσης.
if (loginForm !== null) {
  const loginEmail = document.getElementById("email");
  const loginPassword = document.getElementById("password");

  // Κλείνουμε τα έτοιμα μηνύματα του browser.
  loginForm.noValidate = true;

  // Email: σωστή μορφή.
  function checkLoginEmail() {
    if (!isValidEmail(loginEmail.value.trim())) {
      showError(loginEmail, "Γράψε ένα έγκυρο email.");
      return false;
    }
    showError(loginEmail, "");
    return true;
  }

  // Κωδικός: δεν είναι κενός.
  function checkLoginPassword() {
    if (loginPassword.value === "") {
      showError(loginPassword, "Γράψε τον κωδικό πρόσβασης.");
      return false;
    }
    showError(loginPassword, "");
    return true;
  }

  // Έλεγχος όταν ο χρήστης φεύγει από κάθε πεδίο.
  loginEmail.addEventListener("blur", checkLoginEmail);
  loginPassword.addEventListener("blur", checkLoginPassword);

  // Όταν πατηθεί «Σύνδεση», ελέγχουμε και τα δύο πεδία.
  loginForm.addEventListener("submit", function (event) {
    let valid = true;
    if (!checkLoginEmail()) { valid = false; }
    if (!checkLoginPassword()) { valid = false; }

    // Αν υπάρχει λάθος, η φόρμα δεν στέλνεται.
    if (!valid) {
      event.preventDefault();
    }
  });

  // Κουμπί εμφάνισης του κωδικού.
  addShowButton(loginPassword);
}
