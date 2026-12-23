// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class LocalizationEl extends Localization {
  LocalizationEl([String locale = 'el']) : super(locale);

  @override
  String get about_screen_app_version => 'Έκδοση Εφαρμογής';

  @override
  String get about_screen_email_us => 'Στείλτε μας email';

  @override
  String get about_screen_platform => 'Πλατφόρμα';

  @override
  String get appear => 'Εμφανίσεις';

  @override
  String get appear_help =>
      'Μετρά άτομα ή οχήματα των οποίων η πρώτη ανιχνευμένη θέση ήταν μέσα σε αυτή την περιοχή.\\n\\nΧρήσιμο για την κατανόηση του σημείου όπου ξεκινά η παρακολούθηση.\\n\\n(Κυρίως για προχωρημένους χρήστες)';

  @override
  String get business_periods_screen_add => 'Προσθήκη περιόδου';

  @override
  String get business_periods_screen_delete_confirm =>
      'Να διαγραφεί αυτή η επιχειρηματική περίοδος;';

  @override
  String get business_periods_screen_empty =>
      'Δεν υπάρχουν ακόμη επιχειρηματικές περίοδοι';

  @override
  String get business_periods_screen_end_time => 'Ώρα λήξης';

  @override
  String get business_periods_screen_invalid_range =>
      'Η ώρα λήξης πρέπει να είναι μετά την ώρα έναρξης';

  @override
  String get business_periods_screen_name => 'Όνομα';

  @override
  String get business_periods_screen_start_time => 'Ώρα έναρξης';

  @override
  String get business_periods_screen_title => 'Επιχειρηματικές περίοδοι';

  @override
  String get camera_test_screen_help =>
      'Το Piyuo Counter χρησιμοποιεί την κάμερα και AI στη συσκευή για να μετρά ανθρώπους. Αρχικά, ας βεβαιωθούμε ότι η συσκευή σας είναι συμβατή.';

  @override
  String get camera_test_screen_instruction =>
      'Στρέψτε την κάμερα προς ανθρώπους. Η εφαρμογή θα σχεδιάσει πλαίσια γύρω από όσους εντοπίσει.';

  @override
  String get camera_test_screen_next => 'Πατήστε Επόμενο για συνέχεια.';

  @override
  String get camera_test_screen_start =>
      'Πατήστε Έναρξη. Αν σας ζητηθεί, επιτρέψτε την πρόσβαση στην κάμερα.';

  @override
  String get camera_test_screen_test_failed => 'Η δοκιμή απέτυχε!';

  @override
  String get camera_test_screen_test_passed =>
      'Η δοκιμή ολοκληρώθηκε με επιτυχία!';

  @override
  String get camera_test_screen_title => 'Δοκιμή κάμερας AI';

  @override
  String get camera_test_screen_wait =>
      'Αναμονή για ανίχνευση ατόμων από το AI…';

  @override
  String get cta_screen_custom => 'Χρήση του δικού σας διακομιστή';

  @override
  String get cta_screen_custom_destination => 'Ο δικός σας διακομιστής';

  @override
  String get cta_screen_custom_destination_help =>
      'Στείλτε δεδομένα στον δικό σας διακομιστή.';

  @override
  String get cta_screen_custom_help =>
      'Στείλτε δεδομένα κίνησης απευθείας στο δικό σας backend ή βάση δεδομένων.';

  @override
  String get cta_screen_destination_intro =>
      'Επιλέξτε πού θα αποθηκεύονται τα δεδομένα επισκεψιμότητάς σας.';

  @override
  String get cta_screen_footer =>
      'Συνεχίζοντας, συμφωνείτε με τους Όρους Χρήσης, την Πολιτική Απορρήτου και τη Συμφωνία Επεξεργασίας Δεδομένων.';

  @override
  String get cta_screen_invitation => 'Χρήση κωδικού πρόσκλησης';

  @override
  String get cta_screen_invitation_help =>
      'Συμμετάσχετε σε έναν υπάρχοντα οργανισμό χρησιμοποιώντας πρόσκληση από τον διαχειριστή σας.';

  @override
  String get cta_screen_local => 'Μόνο σε αυτή τη συσκευή';

  @override
  String get cta_screen_local_destination_help =>
      'Διατηρήστε όλα τα δεδομένα επισκεψιμότητας σε αυτήν τη συσκευή.';

  @override
  String get cta_screen_local_help =>
      'Αποθηκεύστε τα δεδομένα κίνησης μόνο σε αυτή τη συσκευή. Δεν μεταφορτώνεται τίποτα.';

  @override
  String get cta_screen_piyuo => 'Χρήση του Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Αποθηκεύστε δεδομένα κίνησης στο Piyuo Cloud με πίνακες ελέγχου και επιχειρηματικές αναλύσεις.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Μπορείτε να το αλλάξετε ανά πάσα στιγμή στις Ρυθμίσεις.';

  @override
  String get cta_screen_title =>
      'Το Piyuo Counter δημιουργεί ανώνυμα στατιστικά κίνησης κάθε 5 λεπτά.\\nΕπιλέξτε πώς θέλετε να αποθηκεύετε και να έχετε πρόσβαση στα δεδομένα σας.';

  @override
  String get current_occupancy => 'Τρέχων αριθμός';

  @override
  String get current_occupancy_help =>
      'Εμφανίζει τον τρέχοντα αριθμό ατόμων ή οχημάτων σε αυτή την περιοχή.\\n\\nΟ αριθμός ενημερώνεται σε πραγματικό χρόνο και βοηθά να επιβεβαιώσετε ότι η ανίχνευση AI ταιριάζει με αυτό που βλέπετε στην οθόνη. Δεν περιλαμβάνεται στα δεδομένα τηλεμετρίας που αποστέλλονται.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Αποθήκευση...';

  @override
  String get custom_server_screen_server_url_label => 'Διεύθυνση διακομιστή';

  @override
  String get detection_screen_confidence => 'Όριο εμπιστοσύνης';

  @override
  String get detection_screen_confidence_dialog =>
      'Καθορίζει πόσο σίγουρη πρέπει να είναι η AI πριν μετρήσει ένα άτομο ή όχημα.\\nΧαμηλότερες τιμές\\n• Εντοπίζουν περισσότερα αντικείμενα\\n• Καλύτερες για μακρινά ή μερικώς κρυμμένα αντικείμενα\\n• Μπορεί να αυξήσουν τις λανθασμένες ανιχνεύσεις\\nΥψηλότερες τιμές\\n• Μετρούν μόνο ανιχνεύσεις υψηλής βεβαιότητας\\n• Μειώνουν τις λανθασμένες ανιχνεύσεις\\n• Μπορεί να χάσουν μικρά ή δύσκολα αντικείμενα\\nΧρησιμοποιήστε χαμηλότερη τιμή αν η εφαρμογή χάνει άτομα ή οχήματα.\\nΧρησιμοποιήστε υψηλότερη τιμή αν η εφαρμογή μετρά σκιές, αντανακλάσεις ή άλλα ψευδή αντικείμενα.';

  @override
  String get detection_screen_confidence_help =>
      'Ελάχιστη βεβαιότητα που απαιτείται για την ανίχνευση ενός αντικειμένου.';

  @override
  String get detection_screen_confidence_max_label => 'Αυστηρό';

  @override
  String get detection_screen_confidence_min_label => 'Χαλαρό';

  @override
  String get detection_screen_disappear => 'Χρονικό όριο εξαφάνισης';

  @override
  String get detection_screen_disappear_dialog =>
      'Καθορίζει πόσο περιμένει η AI πριν σημειώσει ένα αντικείμενο ως εξαφανισμένο αφού δεν εντοπίζεται πλέον.\\nΣυντομότερες τιμές\\n• Σημειώνουν αντικείμενα ως εξαφανισμένα γρηγορότερα\\n• Καλύτερες για γρήγορη κίνηση\\n• Μπορεί να σημειώσουν προσωρινά κρυμμένα αντικείμενα ως εξαφανισμένα\\nΜεγαλύτερες τιμές\\n• Περιμένουν περισσότερο πριν σημειώσουν αντικείμενα ως εξαφανισμένα\\n• Καλύτερες όταν αντικείμενα μπλοκάρονται ή χάνονται σύντομα\\n• Καθυστερούν τα συμβάντα εξαφάνισης';

  @override
  String get detection_screen_disappear_help =>
      'Πόσο περιμένει η AI πριν θεωρήσει ότι ένα αντικείμενο έχει εξαφανιστεί αφού δεν μπορεί πλέον να το ανιχνεύσει.';

  @override
  String get detection_screen_disappear_max_label => 'Αργά';

  @override
  String get detection_screen_disappear_min_label => 'Γρήγορα';

  @override
  String get detection_screen_memory_dialog =>
      'Καθορίζει πόσο καιρό η AI θυμάται ένα αντικείμενο αφού εξαφανιστεί.\\nΑυξήστε αυτή την τιμή αν άτομα ή οχήματα κρύβονται συχνά πίσω από άλλα αντικείμενα.\\nΜειώστε αυτή την τιμή αν τα αντικείμενα συνδέονται λανθασμένα αφού φύγουν από τη σκηνή.';

  @override
  String get detection_screen_min_presence => 'Ελάχιστος χρόνος παρουσίας';

  @override
  String get detection_screen_min_presence_help =>
      'Ένα αντικείμενο πρέπει να παραμένει ορατό πριν καταμετρηθεί. Οι μεγαλύτερες τιμές βοηθούν στη μείωση σύντομων λανθασμένων ανιχνεύσεων.';

  @override
  String get detection_screen_min_presence_max_label => 'Πιο ασφαλές';

  @override
  String get detection_screen_min_presence_min_label => 'Ταχύτερα';

  @override
  String get detection_screen_minimum_visible =>
      'Τα αντικείμενα πρέπει να παραμείνουν ορατά για αυτό το χρονικό διάστημα πριν μετρηθούν.\\nΑυξήστε αυτή την τιμή για να αγνοήσετε σύντομες λανθασμένες ανιχνεύσεις.\\nΜειώστε αυτή την τιμή αν γρήγορα κινούμενα άτομα ή οχήματα δεν εντοπίζονται.';

  @override
  String get detection_screen_new_track => 'Όριο νέας παρακολούθησης';

  @override
  String get detection_screen_new_track_help =>
      'Ελάχιστη βεβαιότητα για την έναρξη παρακολούθησης νέου αντικειμένου. Οι χαμηλές τιμές μπορεί να δημιουργήσουν διπλές παρακολουθήσεις.';

  @override
  String get detection_screen_new_track_max_label => 'Συντηρητικό';

  @override
  String get detection_screen_new_track_min_label => 'Επιθετικό';

  @override
  String get detection_screen_reset => 'Επαναφορά';

  @override
  String get detection_screen_reset_content =>
      'Είστε βέβαιοι ότι θέλετε να επαναφέρετε τις ρυθμίσεις ανίχνευσης;';

  @override
  String get detection_screen_show_track_id => 'Εμφάνιση ID παρακολούθησης';

  @override
  String get detection_screen_show_track_id_help =>
      'Ενεργοποιήστε αυτήν την επιλογή για να εμfανίσετε μοναδικά ID παρακολούθησης για κάθε παρακολουθούμενο αντικείμενο.';

  @override
  String get detection_screen_stagnant => 'Όριο παραμονής';

  @override
  String get detection_screen_stagnant_help =>
      'Ο ελάχιστος χρόνος που πρέπει να παραμείνει ένα αντικείμενο στην περιοχή για να καταμετρηθεί ως παραμονή.';

  @override
  String get detection_screen_stagnant_max_label => 'Καθυστερημένο';

  @override
  String get detection_screen_stagnant_min_label => 'Άμεσο';

  @override
  String get detection_screen_stagnant_threshold =>
      'Καθορίζει πότε ένα αντικείμενο συμβάλλει στην καταμέτρηση παραμονής.\\nΣυντομότερες τιμές\\n• Μετρούν την παραμονή αμέσως\\n• Καλύτερες για γρήγορη ανάλυση\\nΜεγαλύτερες τιμές\\n• Αγνοούν τη σύντομη διερχόμενη κίνηση\\n• Καλύτερες για μέτρηση πληρότητας';

  @override
  String get detection_screen_subtitle =>
      'Ρυθμίστε τον τρόπο με τον οποίο η AI εντοπίζει και παρακολουθεί αντικείμενα';

  @override
  String get detection_screen_title => 'Παρακολούθηση & Καταμέτρηση';

  @override
  String get detection_screen_track_dialog =>
      'Καθορίζει πότε ένα νέο εντοπισμένο αντικείμενο γίνεται νέα διαδρομή παρακολούθησης.\\nΧαμηλότερες τιμές\\n• Η παρακολούθηση ξεκινά νωρίτερα\\n• Καλύτερες για γρήγορα κινούμενα αντικείμενα\\n• Μπορεί να δημιουργήσουν διπλές διαδρομές\\nΥψηλότερες τιμές\\n• Απαιτούν ισχυρότερα στοιχεία πριν τη δημιουργία νέας διαδρομής\\n• Μειώνουν τις διπλές διαδρομές\\n• Μπορεί να καθυστερήσουν την παρακολούθηση νέων αντικειμένων';

  @override
  String get detection_screen_track_memory => 'Μνήμη παρακολούθησης';

  @override
  String get detection_screen_track_memory_help =>
      'Πόσο καιρό συνεχίζεται η παρακολούθηση ενός αντικειμένου αφού χαθεί προσωρινά. Οι μεγαλύτερες τιμές βοηθούν στην ανάκτηση μετά από σύντομες αποκρύψεις.';

  @override
  String get detection_screen_track_memory_max_label => 'Μεγάλο';

  @override
  String get detection_screen_track_memory_min_label => 'Σύντομο';

  @override
  String get detection_type_people => 'Άτομα';

  @override
  String get detection_type_people_help => 'Μετρήστε άτομα με ανίχνευση πεζών';

  @override
  String get detection_type_screen_subtitle =>
      'Επιλέξτε τι θέλετε να μετρήσετε';

  @override
  String get detection_type_vehicle => 'Όχημα';

  @override
  String get detection_type_vehicle_help =>
      'Μετρήστε αυτοκίνητα και άλλα οχήματα';

  @override
  String get detection_type_vehicles => 'Οχήματα';

  @override
  String get device_not_supported_screen_body =>
      'Το Piyuo Counter χρησιμοποιεί την κάμερά σας για να εντοπίζει πεζούς και οχήματα σε πραγματικό χρόνο. Δεν υπάρχει διαθέσιμη κάμερα σε αυτήν τη συσκευή.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Δοκιμάστε να ανοίξετε αυτήν την εφαρμογή στο τηλέφωνό σας';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Ένα smartphone ή tablet με κάμερα';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Συνιστάται συσκευή iOS ή Android';

  @override
  String get device_not_supported_screen_requirements_title => 'Τι χρειάζεστε';

  @override
  String get device_not_supported_screen_title => 'Δεν βρέθηκε κάμερα';

  @override
  String get disappear => 'Εξαφανίσεις';

  @override
  String get disappear_help =>
      'Μετρά άτομα ή οχήματα των οποίων η τελευταία ανιχνευμένη θέση ήταν μέσα σε αυτή την περιοχή.\\n\\nΗ παρακολούθηση τερματίζεται μετά τον καθορισμένο χρόνο εξαφάνισης, εάν το άτομο ή το όχημα δεν ανιχνεύεται πλέον.\\n\\n(Κυρίως για προχωρημένους χρήστες)';

  @override
  String get dpa => 'Συμφωνία Επεξεργασίας Δεδομένων';

  @override
  String durationDaysShort(Object value) {
    return '$valueημ';
  }

  @override
  String durationHoursShort(Object value) {
    return '$valueώ';
  }

  @override
  String durationMinutesShort(Object value) {
    return '$valueλ';
  }

  @override
  String durationSecondsShort(Object value) {
    return '$valueδ';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Μεγαλύτερη διάρκεια ολοκληρωμένης παραμονής';

  @override
  String get dwell_time_max_help =>
      'Εμφανίζει τη μεγαλύτερη διάρκεια παραμονής ατόμου ή οχήματος σε αυτή την περιοχή κατά τη διάρκεια του τρέχοντος παραθύρου καταμέτρησης.\\n\\nΧρήσιμο για τον εντοπισμό ασυνήθιστα μεγάλων επισκέψεων ή στάσεων.\\n\\nΥπολογίζονται μόνο οι ολοκληρωμένες παραμονές· οι συνεχιζόμενες εξαιρούνται.';

  @override
  String get dwell_time_mean => 'Μέση διάρκεια ολοκληρωμένης παραμονής';

  @override
  String get dwell_time_mean_help =>
      'Εμφανίζει τον μέσο χρόνο παραμονής ατόμων ή οχημάτων σε αυτή την περιοχή.\\n\\nΜεγαλύτερη μέση διάρκεια παραμονής μπορεί να σημαίνει ότι οι πελάτες περνούν περισσότερο χρόνο σε αυτή την περιοχή.\\n\\nΥπολογίζονται μόνο οι ολοκληρωμένες παραμονές· οι συνεχιζόμενες εξαιρούνται.';

  @override
  String get entry => 'Είσοδοι';

  @override
  String get entry_help =>
      'Μετρά τα άτομα ή τα οχήματα που εισήλθαν σε αυτή την περιοχή κατά τη διάρκεια του τρέχοντος παραθύρου καταμέτρησης.\\n\\nΜια είσοδος καταγράφεται όταν ένα άτομο ή όχημα μετακινείται από έξω προς το εσωτερικό της περιοχής.';

  @override
  String get exit => 'Έξοδοι';

  @override
  String get exit_help =>
      'Μετρά τα άτομα ή τα οχήματα που εξήλθαν από αυτή την περιοχή κατά τη διάρκεια του τρέχοντος παραθύρου καταμέτρησης.\\n\\nΜια έξοδος καταγράφεται όταν ένα άτομο ή όχημα μετακινείται από το εσωτερικό προς το εξωτερικό της περιοχής.';

  @override
  String get export_observations_action => 'Εξαγωγή';

  @override
  String get export_observations_empty =>
      'Δεν βρέθηκαν παρατηρήσεις για αυτό το διάστημα.';

  @override
  String get export_observations_failed =>
      'Η εξαγωγή των παρατηρήσεων απέτυχε. Δοκιμάστε ξανά.';

  @override
  String get export_observations_format => 'Μορφή';

  @override
  String get export_observations_from => 'Από';

  @override
  String get export_observations_subtitle =>
      'Εξαγάγετε ακατέργαστα δεδομένα κίνησης για εξωτερική ανάλυση, προσαρμοσμένες αναφορές ή χρήση με εργαλεία τεχνητής νοημοσύνης.';

  @override
  String get export_observations_title => 'Εξαγωγή παρατηρήσεων';

  @override
  String get export_observations_to => 'Έως';

  @override
  String get insight_average_short => 'μ.ό.';

  @override
  String insight_based_on_min(Object min) {
    return 'Βάσει $min λεπτών · Μπορεί να μεταβληθεί';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'Βάσει $sec δευτ. · Μπορεί να μεταβληθεί';
  }

  @override
  String get insight_chart_dwell_unit => 'Μ.ό. διάρκειας ανά 5 λεπτά';

  @override
  String get insight_chart_event_unit => 'Συμβάντα ανά 5 λεπτά';

  @override
  String get insight_chart_hourly_breakdown => 'Ωριαία ανάλυση';

  @override
  String get insight_chart_hourly_info =>
      'Εμφανίζει τις καταγεγραμμένες τιμές για κάθε ολοκληρωμένη ώρα. Η τρέχουσα μη ολοκληρωμένη ώρα δεν εμφανίζεται.';

  @override
  String get insight_chart_info_description =>
      'Δείχνει πώς αλλάζει αυτή η μέτρηση μέσα στην ημέρα σε 24ωρη μορφή. Κάθε σημείο συνοψίζει την προηγούμενη ώρα με βάση τα διαθέσιμα δεδομένα της ίδιας ημέρας.';

  @override
  String get insight_chart_info_title => 'Σχετικά με το γράφημα';

  @override
  String get insight_chart_info_units =>
      'Στους ρυθμούς κυκλοφορίας το /hr σημαίνει ανά ώρα και το k σημαίνει χίλια. Για παράδειγμα 1.5k/hr σημαίνει 1500 ανά ώρα.';

  @override
  String get insight_chart_live_rate => 'Ζωντανά';

  @override
  String get insight_chart_occupancy_unit => 'Μ.ό. αντικειμένων ανά 5 λεπτά';

  @override
  String get insight_compare_with => 'Σύγκριση με';

  @override
  String insight_comparison_period(Object period) {
    return 'σε σύγκριση με $period';
  }

  @override
  String get insight_comparison_unavailable => 'Μη διαθέσιμη σύγκριση';

  @override
  String get insight_counting_paused => 'Η καταμέτρηση έχει διακοπεί προσωρινά';

  @override
  String get insight_counting_paused_last_recorded =>
      'Η καταμέτρηση διακόπηκε · Τελευταία καταγραφή';

  @override
  String get insight_dashboard_title => 'Ανάλυση κίνησης';

  @override
  String get insight_error => 'Δεν ήταν δυνατή η φόρτωση';

  @override
  String get insight_hourly_rate => 'Ωριαίος ρυθμός';

  @override
  String get insight_objects_unit => 'αντικείμενα';

  @override
  String get insight_past_hour_label => 'Τελευταία ώρα';

  @override
  String get insight_peak => 'Μέγιστο';

  @override
  String get insight_per_hour => '/ώρα';

  @override
  String get insight_period_breakfast => 'Πρωινό';

  @override
  String get insight_period_dinner => 'Βραδινό';

  @override
  String get insight_period_in_progress => 'Σε εξέλιξη';

  @override
  String get insight_period_lunch => 'Μεσημεριανό';

  @override
  String insight_today_chart(Object metric) {
    return 'Σήμερα: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Προσθήκη περιοχής';

  @override
  String get interest_areas_screen_add_area_tip => 'Προσθήκη νέας περιοχής';

  @override
  String get interest_areas_screen_add_point => 'Προσθήκη σημείου';

  @override
  String get interest_areas_screen_add_point_tip => 'Προσθήκη σημείου περιοχής';

  @override
  String get interest_areas_screen_help =>
      'Σχεδιάστε έως και 2 περιοχές ενδιαφέροντος για να παρακολουθείτε δραστηριότητες, όπως διελεύσεις, εισόδους και εξόδους.';

  @override
  String get interest_areas_screen_remove_area => 'Αφαίρεση περιοχής';

  @override
  String get interest_areas_screen_remove_area_tip =>
      'Αφαίρεση επιλεγμένης περιοχής';

  @override
  String get interest_areas_screen_remove_point => 'Αφαίρεση σημείου';

  @override
  String get interest_areas_screen_remove_point_tip =>
      'Αφαίρεση επιλεγμένου σημείου';

  @override
  String get interest_areas_screen_reset => 'Επαναφορά';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Είστε βέβαιοι ότι θέλετε να αφαιρέσετε όλες τις περιοχές ενδιαφέροντος;';

  @override
  String get interest_areas_screen_reset_tip =>
      'Αφαίρεση όλων των υπαρχόντων περιοχών ενδιαφέροντος';

  @override
  String get language_screen_language => 'Γλώσσα';

  @override
  String get language_screen_subtitle =>
      'Επιλέξτε τη γλώσσα που χρησιμοποιείται στην εφαρμογή.';

  @override
  String get local_only_screen_body =>
      'Η λειτουργία \'Μόνο τοπική συσκευή\' σάς επιτρέπει να δοκιμάσετε την ανίχνευση και παρακολούθηση κάμερας με τεχνητή νοημοσύνη χωρίς να μεταφορτώνετε δεδομένα. Όλα τα στατιστικά κίνησης πεζών επεξεργάζονται μόνο σε αυτή τη συσκευή, ιδανικό για δοκιμή πριν συνδεθείτε σε διακομιστή.';

  @override
  String get local_only_screen_use_action => 'Χρήση μόνο τοπικής συσκευής';

  @override
  String get local_screen_text =>
      'Το Piyuo Counter θα εκτελείται εξ ολοκλήρου σε αυτή τη συσκευή.\\nΤα στατιστικά κίνησης θα αποθηκεύονται μόνο σε αυτή τη συσκευή και δεν θα μεταφορτώνονται.\\nΜπορείτε αργότερα να συνδεθείτε στο Piyuo Cloud ή στον δικό σας διακομιστή από τις Ρυθμίσεις.';

  @override
  String get main_screen_about => 'Σχετικά';

  @override
  String get main_screen_interest_area_empty => 'Προσθήκη';

  @override
  String get main_screen_interest_areas => 'Περιοχές';

  @override
  String get main_screen_latest_upload => 'Τελευταία μεταφόρτωση';

  @override
  String get main_screen_server_none =>
      'Τα δεδομένα αποθηκεύονται μόνο σε αυτήν τη συσκευή';

  @override
  String get main_screen_server_personal =>
      'Τα δεδομένα μεταφορτώνονται κάθε ώρα στο';

  @override
  String get main_screen_settings => 'Ρυθμίσεις';

  @override
  String get main_screen_target => 'Αντικείμενο';

  @override
  String get main_screen_upload_logs => 'Μεταφόρτωση αρχείων καταγραφής';

  @override
  String get main_screen_video_sources => 'Πηγή βίντεο';

  @override
  String get metric_events => 'Συμβάντα';

  @override
  String get metric_live => 'Ζωντανά';

  @override
  String get metric_show_less => 'Εμφάνιση λιγότερων';

  @override
  String get metric_show_more => 'Εμφάνιση περισσότερων';

  @override
  String get metric_statistics => 'Στατιστικά';

  @override
  String get metrics_counting_all => 'Όλα';

  @override
  String get metrics_counting_done => 'Ολοκληρώθηκε';

  @override
  String get metrics_counting_in_progress => 'Σε εξέλιξη';

  @override
  String get metrics_counting_missing => 'Λείπει';

  @override
  String get metrics_counting_window => 'Στατιστικά για κάθε περίοδο 5 λεπτών';

  @override
  String get observation_screen_count => 'Αριθμός';

  @override
  String get observation_screen_no_data => 'Δεν υπάρχουν δεδομένα';

  @override
  String get observation_screen_no_observations => 'Δεν υπάρχουν παρατηρήσεις';

  @override
  String get observation_screen_observed => 'Παρατηρούμενο';

  @override
  String get observation_screen_observed_count => 'Καταγεγραμμένος αριθμός';

  @override
  String get observation_screen_observed_time => 'Χρόνος παρατήρησης';

  @override
  String get observation_screen_rate_calculation =>
      'Καταγεγραμμένος αριθμός ÷ δευτερόλεπτα παρατήρησης × δευτερόλεπτα ανά ώρα';

  @override
  String get observation_screen_subtotal => 'Μερικό σύνολο';

  @override
  String get observation_screen_time => 'Ώρα';

  @override
  String get observation_screen_total => 'Σύνολο';

  @override
  String get observation_status_interrupted => 'Προσωρινή διακοπή';

  @override
  String get observation_status_interrupted_description =>
      'Η ροή της κάμερας διακόπηκε. Η καταμέτρηση μπορεί να συνεχιστεί αυτόματα.';

  @override
  String get observation_status_live => 'Ενεργό';

  @override
  String get observation_status_live_description =>
      'Η κάμερα λειτουργεί και η καταμέτρηση είναι σε εξέλιξη.';

  @override
  String get observation_status_stopped => 'Σταμάτησε';

  @override
  String get observation_status_stopped_description =>
      'Η καταμέτρηση σταμάτησε.';

  @override
  String get occupancy => 'Τρέχων αριθμός';

  @override
  String get occupancy_max => 'Μέγιστος αριθμός';

  @override
  String get occupancy_max_help =>
      'Εμφανίζει τον μεγαλύτερο αριθμό ατόμων ή οχημάτων που βρέθηκαν ταυτόχρονα σε αυτή την περιοχή κατά τη διάρκεια του τρέχοντος παραθύρου καταμέτρησης.\\n\\nΧρήσιμο για τον εντοπισμό των περιόδων με τη μεγαλύτερη κίνηση ή συμφόρηση.';

  @override
  String get occupancy_mean => 'Μέσος αριθμός';

  @override
  String get occupancy_mean_help =>
      'Εμφανίζει τον μέσο αριθμό ατόμων ή οχημάτων σε αυτή την περιοχή κατά τη διάρκεια του τρέχοντος παραθύρου καταμέτρησης.\\n\\nΒοηθά να εκτιμήσετε πόσο πολυσύχναστη ήταν η περιοχή σε όλη τη διάρκεια του παραθύρου καταμέτρησης.';

  @override
  String get onboarding_back_action => 'Πίσω';

  @override
  String get onboarding_cta_no_server => 'Δεν θέλετε να ανεβάζετε δεδομένα;';

  @override
  String get onboarding_cta_title => 'Πού θα αποστέλλονται τα δεδομένα σας;';

  @override
  String get onboarding_free_no_account =>
      'Δωρεάν χρήση. Δεν απαιτείται λογαριασμός.';

  @override
  String get onboarding_intro_text1 =>
      'Κατανόησε με μια ματιά την κίνηση πεζών και οχημάτων.\\nΔες την κίνηση ανά ώρα, εντόπισε ώρες αιχμής και σύγκρινε μοτίβα με την πάροδο του χρόνου.';

  @override
  String get onboarding_intro_text2 =>
      'Μέτρησε ταυτόχρονα τη διερχόμενη κίνηση και την παραμονή, τις εισόδους και εξόδους, τον αριθμό των παρόντων και τη διάρκεια παραμονής τους.';

  @override
  String get onboarding_intro_text3 =>
      'Απλώς στρέψε την κάμερά σου και ξεκίνα την καταμέτρηση.\\nΗ AI εντοπίζει και παρακολουθεί αυτόματα ανθρώπους και οχήματα σε πραγματικό χρόνο απευθείας στη συσκευή σου.';

  @override
  String get onboarding_intro_text4 =>
      'Χρησιμοποίησε την Αποστολή δεδομένων για να κοινοποιείς αυτόματα στατιστικά κίνησης στο Piyuo Cloud ή στον δικό σου διακομιστή για βαθύτερη ανάλυση.\\nΚοινοποιούνται μόνο ανώνυμα στατιστικά. Τα βίντεο και οι εικόνες σου δεν φεύγουν ποτέ από τη συσκευή σου.';

  @override
  String get onboarding_intro_title1 =>
      'Πληροφορίες κίνησης σε πραγματικό χρόνο';

  @override
  String get onboarding_intro_title2 => 'Περισσότερα από απλή καταμέτρηση';

  @override
  String get onboarding_intro_title3 => 'Με τεχνητή νοημοσύνη στη συσκευή';

  @override
  String get onboarding_intro_title4 => 'Πέρα από τη συσκευή σου';

  @override
  String get onboarding_next_action => 'Επόμενο';

  @override
  String get onboarding_skip_action => 'Παράλειψη εισαγωγής';

  @override
  String get onboarding_start_action => 'Έναρξη';

  @override
  String get pass_by => 'Διερχόμενη κίνηση';

  @override
  String get pass_by_help =>
      'Μετρά τα άτομα ή τα οχήματα που πέρασαν από αυτήν την περιοχή κατά τη διάρκεια του τρέχοντος παραθύρου καταμέτρησης.\\n\\nΚάθε άτομο ή όχημα μετριέται μόνο μία φορά για κάθε διέλευση από την περιοχή.';

  @override
  String get payloads_screen_area => 'Περιοχή';

  @override
  String get payloads_screen_confidence => 'Εμπιστοσύνη';

  @override
  String get payloads_screen_coverage => 'Κάλυψη';

  @override
  String get payloads_screen_delivered => 'Παραδόθηκε';

  @override
  String get payloads_screen_dwell_time_group => 'Χρόνος παραμονής';

  @override
  String get payloads_screen_failed_load =>
      'Δεν ήταν δυνατή η φόρτωση των πρόσφατων παρατηρήσεων';

  @override
  String get payloads_screen_footer_period => 'Παρατήρηση 5 λεπτών';

  @override
  String get payloads_screen_frame_processed => 'Επεξεργασμένα καρέ';

  @override
  String get payloads_screen_hour_not_exists => 'Αυτή η ώρα δεν υπάρχει πλέον.';

  @override
  String get payloads_screen_missing_time => 'Χαμένος χρόνος';

  @override
  String get payloads_screen_no_payloads => 'Δεν υπάρχουν ακόμη παρατηρήσεις.';

  @override
  String get payloads_screen_observation_quality => 'Ποιότητα παρατήρησης';

  @override
  String get payloads_screen_occupancy_group => 'Πληρότητα χώρου';

  @override
  String get payloads_screen_payload_not_exists =>
      'Αυτή η παρατήρηση δεν υπάρχει πλέον.';

  @override
  String get payloads_screen_pending => 'Σε αναμονή μεταφόρτωσης';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count σε αναμονή μεταφόρτωσης';
  }

  @override
  String get payloads_screen_process_fps => 'FPS επεξεργασίας';

  @override
  String get payloads_screen_report_title => 'Παρατήρηση κυκλοφορίας';

  @override
  String get payloads_screen_resend => 'Επανάληψη αποστολής';

  @override
  String get payloads_screen_select_first =>
      'Επιλέξτε πρώτα τουλάχιστον μία παρατήρηση.';

  @override
  String get payloads_screen_traffic_group => 'Κυκλοφορία';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count μεταφορτώθηκαν';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Τεκμηρίωση API';

  @override
  String get personal_custom_screen_build_server =>
      'Χρειάζεστε βοήθεια για να ρυθμίσετε τον δικό σας διακομιστή;\\nΔείτε την τεκμηρίωση API και παραδείγματα διακομιστών.';

  @override
  String get personal_custom_screen_help_action => 'Άνοιγμα τεκμηρίωσης API';

  @override
  String get personal_custom_screen_reset_action => 'Ξεκινήστε από την αρχή';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Κανένα πρόβλημα. Το Piyuo Counter θα συνεχίσει να προσπαθεί να στείλει τα δεδομένα σας.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Δεν είναι ακόμη έτοιμος ο διακομιστής;';

  @override
  String get personal_custom_screen_url_description =>
      'Τα δεδομένα κίνησης θα σταλούν σε αυτό το URL.';

  @override
  String get personal_custom_success_screen_help =>
      'Πατήστε το Start παρακάτω για να ξεκινήσει η καταμέτρηση.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Τα στατιστικά κίνησης μεταφορτώνονται αυτόματα κάθε ώρα.\\nΜπορείτε επίσης να τα μεταφορτώσετε χειροκίνητα από την οθόνη Αρχείου Μεταφορτώσεων.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Ο διακομιστής σας δεν χρειάζεται να είναι ακόμη συνδεδεμένος.\\nΞεκινήστε την καταμέτρηση τώρα. Μπορείτε να ολοκληρώσετε την ανάπτυξη και τις δοκιμές του διακομιστή σας αργότερα. Τα στατιστικά κίνησης θα παραμείνουν σε αυτήν τη συσκευή μέχρι να μεταφορτωθούν με επιτυχία.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Τα στατιστικά κίνησης θα σταλούν στο';

  @override
  String get personal_custom_success_screen_title =>
      'Ο διακομιστής είναι έτοιμος';

  @override
  String get piyuo_server_screen_cloud_url_label =>
      'Το URL του Piyuo Cloud σας';

  @override
  String get piyuo_server_screen_copy_action => 'Αντιγραφή URL';

  @override
  String get piyuo_server_screen_copy_success => 'Το URL αντιγράφηκε';

  @override
  String get piyuo_server_screen_saving_action => 'Αποθήκευση...';

  @override
  String get piyuo_server_screen_start =>
      'Πατήστε «Start» παρακάτω για να ξεκινήσει η καταμέτρηση.';

  @override
  String get piyuo_server_screen_url_help =>
      'Ο προσωπικός σας πίνακας ελέγχου Piyuo Cloud είναι έτοιμος σε αυτό το URL.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Αποθηκεύστε αυτό το URL για να αποκτήσετε πρόσβαση στον πίνακα ελέγχου επισκεψιμότητας από άλλη συσκευή.';

  @override
  String get piyuo_server_screen_use_action => 'Χρήση του Piyuo Cloud';

  @override
  String get privacy => 'Πολιτική Απορρήτου';

  @override
  String get product_copyright => 'Πνευματικά δικαιώματα © 2026';

  @override
  String get product_desc =>
      'Καταμέτρηση ανθρώπων και οχημάτων με τεχνητή νοημοσύνη.';

  @override
  String get settings_screen_custom_subtitle =>
      'Στείλτε τα δεδομένα κίνησης απευθείας στο backend ή στη βάση δεδομένων σας.';

  @override
  String get settings_screen_custom_title => 'Χρήση προσαρμοσμένου διακομιστή';

  @override
  String get settings_screen_data_server_label => 'Διακομιστής δεδομένων';

  @override
  String get settings_screen_delete_upload_logs =>
      'Διαγραφή αρχείων καταγραφής μεταφόρτωσης';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Αυτό διαγράφει οριστικά μόνο το ιστορικό μεταφόρτωσης. Τα δεδομένα κίνησης στην ουρά θα διατηρηθούν.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Τα αρχεία καταγραφής μεταφόρτωσης διαγράφηκαν.';

  @override
  String get settings_screen_language_title => 'Γλώσσα';

  @override
  String get settings_screen_local_subtitle =>
      'Αποθηκεύστε τα δεδομένα κίνησης μόνο σε αυτή τη συσκευή. Δεν μεταφορτώνεται τίποτα.';

  @override
  String get settings_screen_local_title => 'Μόνο τοπική συσκευή';

  @override
  String get settings_screen_misc_label => 'Διάφορα';

  @override
  String get settings_screen_object_detection => 'Τι να μετρήσετε';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Αποθηκεύστε τα δεδομένα επισκεψιμότητας στο Piyuo Cloud με πίνακες ελέγχου και επιχειρηματικές πληροφορίες.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Αυτό θα διαγράψει όλα τα δεδομένα και θα ξεκινήσει από την αρχή. Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';

  @override
  String get settings_screen_reset_all_data_title =>
      'Επαναφορά όλων των δεδομένων;';

  @override
  String get settings_screen_subscription_body =>
      'Διαχειριστείτε τη συνδρομή και τα στοιχεία χρέωσής σας';

  @override
  String get settings_screen_subscription_title => 'Συνδρομή';

  @override
  String get stagnant => 'Παραμονή';

  @override
  String get stagnant_help =>
      'Μετρά άτομα ή οχήματα που παρέμειναν σε αυτή την περιοχή για τουλάχιστον τον καθορισμένο χρόνο παραμονής.\\n\\nΟ προεπιλεγμένος χρόνος παραμονής είναι 15 δευτερόλεπτα και μπορεί να αλλάξει από τις Ρυθμίσεις.';

  @override
  String get telemetry_error_connection_refused =>
      'Δεν ήταν δυνατή η σύνδεση με τον διακομιστή. Ελέγξτε τη διεύθυνσή του και βεβαιωθείτε ότι είναι σε λειτουργία. Δοκιμάστε ξανά.';

  @override
  String get telemetry_error_connection_reset =>
      'Η σύνδεση επαναφέρθηκε. Ελέγξτε τη σύνδεσή σας στο διαδίκτυο και δοκιμάστε ξανά.';

  @override
  String get telemetry_error_connection_timeout =>
      'Η σύνδεση καθυστέρησε πολύ να ανταποκριθεί. Ελέγξτε τη σύνδεσή σας στο διαδίκτυο και δοκιμάστε ξανά.';

  @override
  String get telemetry_error_database_error =>
      'Η εγγραφή στη βάση δεδομένων απέτυχε.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Δεν βρέθηκε η διεύθυνση του διακομιστή. Ελέγξτε τη σύνδεσή σας στο διαδίκτυο ή τη διεύθυνση URL.';

  @override
  String get telemetry_error_http_error_status =>
      'Ο διακομιστής απέρριψε το αίτημα. Δοκιμάστε ξανά αργότερα.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Παρουσιάστηκε ένα απρόσμενο σφάλμα κατά την επικοινωνία με τον διακομιστή.';

  @override
  String get telemetry_error_invalid_url =>
      'Η διεύθυνση του διακομιστή δεν είναι έγκυρη. Ελέγξτε τις ρυθμίσεις σας.';

  @override
  String get telemetry_error_network_error =>
      'Παρουσιάστηκε σφάλμα δικτύου. Ελέγξτε τη σύνδεσή σας στο διαδίκτυο και δοκιμάστε ξανά.';

  @override
  String get telemetry_error_socket_error =>
      'Παρουσιάστηκε πρόβλημα σύνδεσης δικτύου. Ελέγξτε τη σύνδεσή σας στο διαδίκτυο.';

  @override
  String get telemetry_error_transport_exception =>
      'Δεν ήταν δυνατή η αποστολή των δεδομένων. Ελέγξτε τη σύνδεσή σας και τις ρυθμίσεις του διακομιστή δεδομένων και δοκιμάστε ξανά.';

  @override
  String get telemetry_error_unknown_error =>
      'Παρουσιάστηκε ένα απρόσμενο σφάλμα.';

  @override
  String get terms => 'Όροι Παροχής Υπηρεσιών';

  @override
  String get traffic_period_custom_day => 'Προσαρμοσμένη ημέρα';

  @override
  String get traffic_period_last_month => 'Μέσος όρος προηγούμενου μήνα';

  @override
  String get traffic_period_last_week => 'Ίδια μέρα την περασμένη εβδομάδα';

  @override
  String get traffic_period_last_year => 'Μέσος όρος προηγούμενου έτους';

  @override
  String get traffic_period_live_today => 'Σήμερα ζωντανά';

  @override
  String get traffic_period_today => 'Σήμερα';

  @override
  String get traffic_period_yesterday => 'Χθες';

  @override
  String get upload_screen_attempt_time => 'Ώρα προσπάθειας:';

  @override
  String get upload_screen_error => 'Σφάλμα:';

  @override
  String get upload_screen_failed => 'Απέτυχε';

  @override
  String get upload_screen_load_error =>
      'Αδυναμία φόρτωσης των αρχείων μεταφόρτωσης.';

  @override
  String get upload_screen_log_not_exists =>
      'Το αρχείο μεταφόρτωσης δεν είναι πλέον διαθέσιμο.';

  @override
  String get upload_screen_next => 'Επόμενη μεταφόρτωση στις ...';

  @override
  String get upload_screen_next_upload_prefix => 'Επόμενη μεταφόρτωση στις ';

  @override
  String get upload_screen_no_data_server =>
      'Ορίστε πρώτα τον διακομιστή δεδομένων.';

  @override
  String get upload_screen_no_logs => 'Δεν υπάρχουν ακόμη μεταφορτώσεις.';

  @override
  String get upload_screen_payload_count => 'Πλήθος παρατηρήσεων';

  @override
  String get upload_screen_payload_count_label => 'Πλήθος παρατηρήσεων:';

  @override
  String get upload_screen_payload_size => 'Μέγεθος δεδομένων:';

  @override
  String get upload_screen_result => 'Αποτέλεσμα:';

  @override
  String get upload_screen_retry => 'Αριθμός επαναλήψεων:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Επιτυχία';

  @override
  String get upload_screen_today => 'Σήμερα';

  @override
  String get upload_screen_upload_now => 'Μεταφόρτωση τώρα';

  @override
  String get upload_screen_upload_success => 'Η μεταφόρτωση ολοκληρώθηκε.';

  @override
  String get upload_screen_uploading => 'Μεταφόρτωση...';

  @override
  String get upload_screen_yesterday => 'Χθες';

  @override
  String get uploads_screen_subtitle =>
      'Οι παρατηρήσεις είναι διαθέσιμες για μεταφόρτωση και επανάληψη της προσπάθειας για 7 ημέρες.';

  @override
  String get uploads_screen_title => 'Μεταφορτώσεις';

  @override
  String get url_screen_invalid_rtsp_error =>
      'Τα URL RTSP πρέπει να περιλαμβάνουν όνομα κεντρικού υπολογιστή.';

  @override
  String get url_screen_invalid_url_error =>
      'Εισαγάγετε ένα έγκυρο URL με υποστηριζόμενο σχήμα.';

  @override
  String get url_screen_subtitle => 'Παρακαλώ εισάγετε το URL ζωντανής ροής';

  @override
  String get url_screen_title => 'URL ζωντανής ροής';

  @override
  String get url_screen_unsupported_scheme_error =>
      ' RTSP এবং RTSPS URL সমর্থিত।';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error =>
      'Εισαγάγετε μια διεύθυνση URL ζωντανής μετάδοσης.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream ή rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'Πίσω κάμερα';

  @override
  String get video_sources_camera => 'Κάμερα';

  @override
  String get video_sources_file => 'Αρχείο';

  @override
  String get video_sources_front_camera => 'Μπροστινή κάμερα';

  @override
  String get video_sources_live_stream => 'URL ζωντανής ροής';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Χρειάζεται να παραχωρήσετε άδεια κάμερας για τη χρήση της';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Η κάμερα δεν βρέθηκε';

  @override
  String get video_sources_screen_import_error =>
      'Δεν ήταν δυνατή η εισαγωγή του αρχείου βίντεο.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Μεταβείτε στις ρυθμίσεις και επιτρέψτε την πρόσβαση σε φωτογραφίες για αυτήν την εφαρμογή.';

  @override
  String get video_sources_screen_select_camera =>
      'Πατήστε για να επιλέξετε αυτήν την κάμερα';

  @override
  String get video_sources_screen_select_file =>
      'Πατήστε για να επιλέξετε ένα αρχείο';

  @override
  String get video_sources_screen_select_live =>
      'Πατήστε για να ορίσετε τη διεύθυνση URL ζωντανής μετάδοσης';

  @override
  String get video_sources_webcam => 'Κάμερα web';
}
