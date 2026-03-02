# MakerBot Z18 Setup (Cura + MakerBot)

Οδηγός για Linux (Ubuntu/Debian) ώστε να έχεις το καλύτερο δυνατό workflow με MakerBot Z18.

## 1) Σύνδεση εκτυπωτή

1. Σύνδεσε τον Z18 στο ίδιο δίκτυο με τον υπολογιστή σου (Ethernet προτιμότερο).
2. Από την οθόνη του Z18 βρες τη διεύθυνση IP του εκτυπωτή.
3. Κράτησε firmware ενημερωμένο (MakerBot Print/Cloud).

## 2) Εγκατάσταση Cura

Τρέξε το script:

```bash
bash scripts/setup_makerbot_z18.sh
```

Το script εγκαθιστά dependencies και κατεβάζει την τελευταία Linux AppImage του UltiMaker Cura.

## 3) MakerBot λογισμικό σε Linux

Η επίσημη desktop εφαρμογή MakerBot Print συνήθως υποστηρίζει Windows/macOS.

Για Linux προτείνονται:

- **MakerBot CloudPrint** από browser: https://cloudprint.makerbot.com/
- Προετοιμασία μοντέλου σε **Cura**, export σε `.stl` ή format που ζητά το MakerBot workflow σου.
- Import στο CloudPrint για slicing/queue προς Z18.

## 4) Προτεινόμενες ρυθμίσεις για Z18

- Nozzle: σύμφωνα με το installed nozzle profile.
- Layer height: 0.2 mm (καλή ισορροπία ποιότητας/χρόνου).
- Infill: 15–20% για γενική χρήση.
- Print speed: ξεκίνα συντηρητικά (40–60 mm/s) και αύξησε μετά από δοκιμές.
- Bed adhesion: brim για μεγάλα κομμάτια.

## 5) Διάγνωση προβλημάτων

- Αν δεν φαίνεται ο εκτυπωτής στο δίκτυο, έλεγξε subnet/firewall.
- Αν αποτυγχάνει upload, δοκίμασε ενσύρματο Ethernet και μικρότερα αρχεία.
- Κάνε ένα calibration print πριν παραγωγή.

## 6) Γρήγορος έλεγχος μετά την εγκατάσταση

```bash
cura --version || true
xdg-open https://cloudprint.makerbot.com/
```

> Σημείωση: Αν έχεις Windows/macOS διαθέσιμο, εγκατάστησε εκεί το MakerBot Print για firmware updates και advanced printer management.
