// Χάρτης της αρχικής σελίδας με τη βιβλιοθήκη Leaflet.
// Δείχνει πού βρίσκεται η βιβλιοθήκη με ένα σημάδι (marker).

// Ο κώδικας τρέχει μόνο αν η σελίδα έχει στοιχείο με id="map".
if (document.getElementById("map") !== null) {
  // Οι συντεταγμένες της βιβλιοθήκης.
  const lat = 37.9840;
  const lng = 23.7280;

  // Φτιάχνουμε τον χάρτη στο div#map, με κέντρο τη βιβλιοθήκη και ζουμ 16.
  const map = L.map("map").setView([lat, lng], 16);

  // Τα κομμάτια του χάρτη έρχονται από το OpenStreetMap.
  // Η αναφορά (attribution) στο OpenStreetMap είναι υποχρεωτική.
  L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {
    maxZoom: 19,
    attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',
  }).addTo(map);

  // Βάζουμε το σημάδι στη θέση της βιβλιοθήκης, με ένα μικρό παράθυρο (popup) που ανοίγει αμέσως.
  L.marker([lat, lng])
    .addTo(map)
    .bindPopup("<b>Δημοτική Βιβλιοθήκη</b><br>Οδός Βιβλίων 12, Αθήνα")
    .openPopup();
}
