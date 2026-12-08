// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'fr';

  static String m0(customerName) =>
      "Félicitations ${customerName} ! Votre commande de avec KissableK9Care est confirmée. Les détails ont été envoyés à votre email et téléphone.";

  static String m1(phone) =>
      "Un code OTP a été envoyé à votre numéro de mobile enregistré ${phone}";

  static String m2(number) => "Détails de l’animal #${number}";

  static String m3(count) =>
      "Veuillez sélectionner exactement ${count} plage(s) horaire(s) — une pour chaque animal.";

  static String m4(number) =>
      "Veuillez sélectionner un type d’animal pour l’animal ${number}.";

  static String m5(selected, total) =>
      "Sélectionnez une plage horaire pour chaque animal (${selected}/${total} sélectionnée(s))";

  static String m6(count) =>
      "Vous ne pouvez sélectionner que ${count} plage(s) horaire(s) — une pour chaque animal. Désélectionnez-en une pour la modifier.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about_us": MessageLookupByLibrary.simpleMessage("À propos de nous"),
    "ac": MessageLookupByLibrary.simpleMessage("Climatisation"),
    "accept_terms": MessageLookupByLibrary.simpleMessage("Vous acceptez nos "),
    "add": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "add_items": MessageLookupByLibrary.simpleMessage("AJOUTER DES ARTICLES"),
    "add_pet": MessageLookupByLibrary.simpleMessage("Ajouter un animal"),
    "add_text_here": MessageLookupByLibrary.simpleMessage(
      "Ajoutez du texte ici",
    ),
    "add_tip_title": MessageLookupByLibrary.simpleMessage(
      "Ajouter un pourboire",
    ),
    "add_to_cart": MessageLookupByLibrary.simpleMessage("AJOUTER AU PANIER"),
    "add_your_feedback": MessageLookupByLibrary.simpleMessage(
      "Ajoutez vos commentaires",
    ),
    "additional_information": MessageLookupByLibrary.simpleMessage(
      "Informations supplémentaires",
    ),
    "address": MessageLookupByLibrary.simpleMessage("Adresse"),
    "after": MessageLookupByLibrary.simpleMessage("Après"),
    "afternoon_slots": MessageLookupByLibrary.simpleMessage(
      "Plages horaires de l\'après-midi",
    ),
    "age": MessageLookupByLibrary.simpleMessage("Âge"),
    "age_integer": MessageLookupByLibrary.simpleMessage(
      "L’âge doit être un entier.",
    ),
    "agree_boolean": MessageLookupByLibrary.simpleMessage(
      "Le champ d’accord doit être vrai ou faux.",
    ),
    "agree_marketing": MessageLookupByLibrary.simpleMessage(
      "J’accepte de recevoir des courriels et des messages marketing de KissableK9",
    ),
    "agree_required": MessageLookupByLibrary.simpleMessage(
      "Le champ d’accord est obligatoire.",
    ),
    "agreement_stored_successfully": MessageLookupByLibrary.simpleMessage(
      "Accord enregistré avec succès",
    ),
    "agreement_to_waiver": MessageLookupByLibrary.simpleMessage(
      "Accord de renonciation",
    ),
    "all": MessageLookupByLibrary.simpleMessage("Tous"),
    "already_have_account": MessageLookupByLibrary.simpleMessage(
      "Vous avez déjà un compte? ",
    ),
    "amount": MessageLookupByLibrary.simpleMessage("Montant"),
    "amount_minimum": MessageLookupByLibrary.simpleMessage(
      "Le montant doit être au moins 1.",
    ),
    "amount_number": MessageLookupByLibrary.simpleMessage(
      "Le montant doit être un nombre.",
    ),
    "amount_required": MessageLookupByLibrary.simpleMessage(
      "Le champ montant est obligatoire.",
    ),
    "and": MessageLookupByLibrary.simpleMessage(" et "),
    "any_health_issues": MessageLookupByLibrary.simpleMessage(
      "Tout problème de santé que votre chien a eu et qui a été traité ou diagnostiqué?",
    ),
    "apartment_optional": MessageLookupByLibrary.simpleMessage(
      "Appartement, suite, unité, etc. (Optionnel)",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("Kissable"),
    "apply": MessageLookupByLibrary.simpleMessage("Appliquer"),
    "apply_coupon": MessageLookupByLibrary.simpleMessage("Appliquer le coupon"),
    "apply_coupon_title": MessageLookupByLibrary.simpleMessage(
      "APPLIQUER LE CODE",
    ),
    "appointment_date_required": MessageLookupByLibrary.simpleMessage(
      "Le champ date de rendez-vous est obligatoire.",
    ),
    "at_least_1_special_char": MessageLookupByLibrary.simpleMessage(
      "Au moins un caractère spécial est requis.",
    ),
    "at_least_1_uppercase": MessageLookupByLibrary.simpleMessage(
      "Au moins une lettre majuscule est requise.",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("Disponibilité"),
    "before": MessageLookupByLibrary.simpleMessage("Avant"),
    "billing_address": MessageLookupByLibrary.simpleMessage(
      "Adresse de facturation",
    ),
    "billing_details": MessageLookupByLibrary.simpleMessage(
      "Détails de facturation",
    ),
    "billing_same_as_shipping": MessageLookupByLibrary.simpleMessage(
      "Les informations de facturation sont les mêmes que l’adresse de livraison",
    ),
    "book_appointment": MessageLookupByLibrary.simpleMessage(
      "Prendre un rendez-vous",
    ),
    "book_now": MessageLookupByLibrary.simpleMessage("Réserver maintenant"),
    "booking": MessageLookupByLibrary.simpleMessage("Réservation"),
    "booking_already_fully_paid": MessageLookupByLibrary.simpleMessage(
      "La réservation est déjà entièrement payée",
    ),
    "booking_id": MessageLookupByLibrary.simpleMessage("ID de réservation"),
    "booking_id_integer": MessageLookupByLibrary.simpleMessage(
      "L’ID de réservation doit être un entier.",
    ),
    "booking_id_required": MessageLookupByLibrary.simpleMessage(
      "Le champ ID de réservation est obligatoire.",
    ),
    "booking_not_found": MessageLookupByLibrary.simpleMessage(
      "Réservation introuvable",
    ),
    "booking_success": MessageLookupByLibrary.simpleMessage(
      "Réservation effectuée avec succès.",
    ),
    "booking_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "Réservation mise à jour avec succès",
    ),
    "breed": MessageLookupByLibrary.simpleMessage("Race"),
    "breed_max_length": MessageLookupByLibrary.simpleMessage(
      "La race ne peut pas dépasser 255 caractères.",
    ),
    "breed_string": MessageLookupByLibrary.simpleMessage(
      "La race doit être une chaîne de caractères.",
    ),
    "buy_now": MessageLookupByLibrary.simpleMessage("ACHETER MAINTENANT"),
    "by": MessageLookupByLibrary.simpleMessage("Par"),
    "cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "cancel_order": MessageLookupByLibrary.simpleMessage("ANNULER LA COMMANDE"),
    "cancel_order_1": MessageLookupByLibrary.simpleMessage(
      "Annuler la commande",
    ),
    "change_password": MessageLookupByLibrary.simpleMessage(
      "Changer le mot de passe",
    ),
    "check_email_login_details": MessageLookupByLibrary.simpleMessage(
      "Veuillez vérifier votre e-mail pour vos informations de connexion",
    ),
    "checkout": MessageLookupByLibrary.simpleMessage("Paiement"),
    "choose_preferred_city": MessageLookupByLibrary.simpleMessage(
      "Choisissez votre ville préférée",
    ),
    "city": MessageLookupByLibrary.simpleMessage("Ville"),
    "city_integer": MessageLookupByLibrary.simpleMessage(
      "La ville doit être un entier.",
    ),
    "city_required": MessageLookupByLibrary.simpleMessage(
      "Le champ ville est obligatoire.",
    ),
    "city_town": MessageLookupByLibrary.simpleMessage("Ville de résidence"),
    "clear": MessageLookupByLibrary.simpleMessage("Effacer"),
    "clear_cart": MessageLookupByLibrary.simpleMessage("Vider le panier"),
    "completed_pets": MessageLookupByLibrary.simpleMessage("Animaux terminés"),
    "confirm_and_save": MessageLookupByLibrary.simpleMessage(
      "Confirmer et enregistrer",
    ),
    "confirm_delete": MessageLookupByLibrary.simpleMessage(
      "Confirmer la Suppression",
    ),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "Confirmer le mot de passe",
    ),
    "confirm_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Le mot de passe et la confirmation doivent correspondre.",
    ),
    "confirm_password_required": MessageLookupByLibrary.simpleMessage(
      "La confirmation du mot de passe est requise",
    ),
    "confirm_password_required_message": MessageLookupByLibrary.simpleMessage(
      "Le champ confirmer le mot de passe est obligatoire.",
    ),
    "confirmation": MessageLookupByLibrary.simpleMessage("Confirmation"),
    "contact_message_success": MessageLookupByLibrary.simpleMessage(
      "Merci, votre message a bien été reçu et nous vous contacterons.",
    ),
    "contact_us": MessageLookupByLibrary.simpleMessage("Contactez-nous"),
    "continue_as_guest": MessageLookupByLibrary.simpleMessage(
      "Continuer en tant qu’invité",
    ),
    "continue_shopping": MessageLookupByLibrary.simpleMessage(
      "CONTINUER VOS ACHATS",
    ),
    "continue_title": MessageLookupByLibrary.simpleMessage("Continuer"),
    "create_new_password": MessageLookupByLibrary.simpleMessage(
      "Créer un nouveau mot de passe",
    ),
    "current_password": MessageLookupByLibrary.simpleMessage(
      "Mot de passe actuel",
    ),
    "customer_name": MessageLookupByLibrary.simpleMessage("Nom du client"),
    "date": MessageLookupByLibrary.simpleMessage("Date"),
    "date_required": MessageLookupByLibrary.simpleMessage(
      "Le champ date est obligatoire.",
    ),
    "date_time": MessageLookupByLibrary.simpleMessage("Date et heure"),
    "delete": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "delete_account_button": MessageLookupByLibrary.simpleMessage(
      "Supprimer le compte",
    ),
    "delete_account_warning": MessageLookupByLibrary.simpleMessage(
      "Êtes-vous sûr de vouloir supprimer votre compte ? Cette action ne peut pas être annulée et toutes vos données seront définitivement supprimées.",
    ),
    "delivery_charge": MessageLookupByLibrary.simpleMessage(
      "Frais de livraison",
    ),
    "delivery_charges": MessageLookupByLibrary.simpleMessage(
      "Frais de livraison",
    ),
    "delivery_date_time": MessageLookupByLibrary.simpleMessage(
      "Date et heure de livraison",
    ),
    "description": MessageLookupByLibrary.simpleMessage("Description"),
    "details": MessageLookupByLibrary.simpleMessage("Détails"),
    "didnt_receive_code": MessageLookupByLibrary.simpleMessage(
      "Vous n\'avez pas reçu le code? ",
    ),
    "discount": MessageLookupByLibrary.simpleMessage("Remise"),
    "discount_amount": MessageLookupByLibrary.simpleMessage(
      "Montant de la remise",
    ),
    "dont_have_account": MessageLookupByLibrary.simpleMessage(
      "Vous n’avez pas de compte? ",
    ),
    "e_commerce": MessageLookupByLibrary.simpleMessage("Commerce électronique"),
    "edit": MessageLookupByLibrary.simpleMessage("Modifier"),
    "edit_profile": MessageLookupByLibrary.simpleMessage("Modifier le profil"),
    "editing_not_allowed_technician_assigned": MessageLookupByLibrary.simpleMessage(
      "Modification non autorisée : un technicien a déjà été assigné à cette réservation.",
    ),
    "email": MessageLookupByLibrary.simpleMessage("Courriel"),
    "email_address": MessageLookupByLibrary.simpleMessage("Adresse e-mail"),
    "email_already_taken": MessageLookupByLibrary.simpleMessage(
      "Cette adresse e-mail est déjà utilisée.",
    ),
    "email_invalid": MessageLookupByLibrary.simpleMessage(
      "L’adresse e-mail doit être valide.",
    ),
    "email_label": MessageLookupByLibrary.simpleMessage("E-mail"),
    "email_required": MessageLookupByLibrary.simpleMessage(
      "Le champ e-mail est obligatoire.",
    ),
    "email_required_simple": MessageLookupByLibrary.simpleMessage(
      "L’adresse e-mail est obligatoire",
    ),
    "email_valid_message": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer une adresse e-mail valide",
    ),
    "enter_age": MessageLookupByLibrary.simpleMessage("Entrez l\'âge"),
    "enter_breed": MessageLookupByLibrary.simpleMessage("Entrez la race"),
    "enter_city_town": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre ville de résidence",
    ),
    "enter_coupon_code": MessageLookupByLibrary.simpleMessage(
      "Entrez votre code promo si vous en avez un.",
    ),
    "enter_current_password": MessageLookupByLibrary.simpleMessage(
      "Entrez le mot de passe actuel",
    ),
    "enter_email": MessageLookupByLibrary.simpleMessage(
      "Entrez votre courriel",
    ),
    "enter_email_tile": MessageLookupByLibrary.simpleMessage("Entrez l’e-mail"),
    "enter_first_name": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer le prénom",
    ),
    "enter_full_name": MessageLookupByLibrary.simpleMessage(
      "Entrez le nom complet",
    ),
    "enter_here": MessageLookupByLibrary.simpleMessage("Entrez ici"),
    "enter_last_name": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer le nom de famille",
    ),
    "enter_message": MessageLookupByLibrary.simpleMessage(
      "Entrez votre message",
    ),
    "enter_mobile": MessageLookupByLibrary.simpleMessage("Entrez Mobile"),
    "enter_new_password": MessageLookupByLibrary.simpleMessage(
      "Entrez le nouveau mot de passe",
    ),
    "enter_otp_here": MessageLookupByLibrary.simpleMessage(
      "Entrez le code OTP ici",
    ),
    "enter_pet_name": MessageLookupByLibrary.simpleMessage(
      "Entrez le nom de l\'animal",
    ),
    "enter_phone_number": MessageLookupByLibrary.simpleMessage(
      "Entrez le numéro de téléphone",
    ),
    "enter_phone_number_1": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer le numéro de téléphone",
    ),
    "enter_retype_new_password": MessageLookupByLibrary.simpleMessage(
      "Entrez de nouveau le mot de passe",
    ),
    "enter_your_name": MessageLookupByLibrary.simpleMessage("Entrez votre nom"),
    "error": MessageLookupByLibrary.simpleMessage("Erreur"),
    "error_password_title": MessageLookupByLibrary.simpleMessage(
      "Exigences relatives au mot de passe:\n• Au moins 8 caractères\n• Une lettre majuscule\n• Une lettre minuscule\n• Un chiffre\n• Un caractère spécial",
    ),
    "evening_slots": MessageLookupByLibrary.simpleMessage(
      "Plages horaires du soir",
    ),
    "failedToInitializeMap": MessageLookupByLibrary.simpleMessage(
      "Échec de l\'initialisation de la carte",
    ),
    "failed_resend_otp": MessageLookupByLibrary.simpleMessage(
      "Échec du renvoi de l’OTP. Veuillez réessayer.",
    ),
    "failed_send_otp_email": MessageLookupByLibrary.simpleMessage(
      "Échec de l’envoi de l’e-mail OTP.",
    ),
    "failed_to_generate_signature_image": MessageLookupByLibrary.simpleMessage(
      "Impossible de générer l’image de la signature",
    ),
    "first_name": MessageLookupByLibrary.simpleMessage("Prénom"),
    "food": MessageLookupByLibrary.simpleMessage("Nourriture"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage(
      "Mot de passe oublié?",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "Mot de passe oublié?",
    ),
    "forgot_password_message": MessageLookupByLibrary.simpleMessage(
      "Ne vous inquiétez pas! Cela arrive. Veuillez entrer l\'adresse courriel associée à votre compte.",
    ),
    "free_delivery_qualify": MessageLookupByLibrary.simpleMessage(
      "Votre commande est éligible à la livraison gratuite !",
    ),
    "full_name": MessageLookupByLibrary.simpleMessage("Nom complet"),
    "give_rating": MessageLookupByLibrary.simpleMessage(
      "Donner une évaluation",
    ),
    "give_your_rating": MessageLookupByLibrary.simpleMessage(
      "Donnez votre évaluation",
    ),
    "go_to_my_bookings": MessageLookupByLibrary.simpleMessage(
      "Aller à mes réservations",
    ),
    "health_string": MessageLookupByLibrary.simpleMessage(
      "L’état de santé doit être une chaîne de caractères.",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Accueil"),
    "host_advance_amount": MessageLookupByLibrary.simpleMessage(
      "Montant de l\'avance",
    ),
    "host_id_integer": MessageLookupByLibrary.simpleMessage(
      "L’ID de l’hôte doit être un entier.",
    ),
    "host_id_required": MessageLookupByLibrary.simpleMessage(
      "Le champ ID de l’hôte est obligatoire.",
    ),
    "i_agree": MessageLookupByLibrary.simpleMessage("J\'accepte"),
    "incorrect_otp": MessageLookupByLibrary.simpleMessage("OTP incorrect"),
    "incorrect_password": MessageLookupByLibrary.simpleMessage(
      "Mot de passe incorrect",
    ),
    "invalid_booking_id": MessageLookupByLibrary.simpleMessage(
      "L’ID de réservation sélectionné n’est pas valide.",
    ),
    "invalid_city": MessageLookupByLibrary.simpleMessage(
      "La ville sélectionnée n’est pas valide.",
    ),
    "invalid_host_id": MessageLookupByLibrary.simpleMessage(
      "L’ID de l’hôte sélectionné n’est pas valide.",
    ),
    "invalid_pet_type": MessageLookupByLibrary.simpleMessage(
      "Le type d’animal sélectionné n’est pas valide.",
    ),
    "invalid_slot_id": MessageLookupByLibrary.simpleMessage(
      "L’ID du créneau sélectionné n’est pas valide.",
    ),
    "invalid_type": MessageLookupByLibrary.simpleMessage(
      "Le type sélectionné n’est pas valide.",
    ),
    "invalid_user_id": MessageLookupByLibrary.simpleMessage(
      "L’ID utilisateur sélectionné n’est pas valide.",
    ),
    "items_count": MessageLookupByLibrary.simpleMessage("articles"),
    "k9_news": MessageLookupByLibrary.simpleMessage("Nouvelles K9"),
    "km_away": MessageLookupByLibrary.simpleMessage("à km de distance"),
    "labelLocation": MessageLookupByLibrary.simpleMessage(
      "Autorisation de localisation définitivement refusée. Veuillez l\'activer dans les paramètres.",
    ),
    "last_name": MessageLookupByLibrary.simpleMessage("Nom de famille"),
    "list_view": MessageLookupByLibrary.simpleMessage("Vue liste"),
    "locationPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Autorisation de localisation refusée",
    ),
    "log_in": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "login": MessageLookupByLibrary.simpleMessage("Connexion"),
    "login_continue_message": MessageLookupByLibrary.simpleMessage(
      "Veuillez vous connecter ou créer un compte pour continuer.",
    ),
    "login_required": MessageLookupByLibrary.simpleMessage("Connexion requise"),
    "login_sign_up": MessageLookupByLibrary.simpleMessage(
      "Connexion / Inscription",
    ),
    "login_successful": MessageLookupByLibrary.simpleMessage(
      "Connexion réussie",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Déconnexion"),
    "logoutFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la déconnexion. Veuillez réessayer.",
    ),
    "logoutFailedConnection": MessageLookupByLibrary.simpleMessage(
      "Échec de la déconnexion. Veuillez vérifier votre connexion et réessayer.",
    ),
    "logout_successfully": MessageLookupByLibrary.simpleMessage(
      "Déconnexion réussie",
    ),
    "map_view": MessageLookupByLibrary.simpleMessage("Vue carte"),
    "message": MessageLookupByLibrary.simpleMessage("Message"),
    "message_required": MessageLookupByLibrary.simpleMessage(
      "Le champ message est obligatoire.",
    ),
    "min_8_chars_required": MessageLookupByLibrary.simpleMessage(
      "Le mot de passe doit contenir au moins 8 caractères.",
    ),
    "minimum_order_quantity": MessageLookupByLibrary.simpleMessage(
      "Quantité minimale de commande",
    ),
    "mobile": MessageLookupByLibrary.simpleMessage("Téléphone"),
    "morning_slots": MessageLookupByLibrary.simpleMessage(
      "Plages horaires du matin",
    ),
    "my_bookings": MessageLookupByLibrary.simpleMessage("Mes réservations"),
    "my_cart": MessageLookupByLibrary.simpleMessage("Mon Panier"),
    "my_orders": MessageLookupByLibrary.simpleMessage("Mis pedidos"),
    "my_profile": MessageLookupByLibrary.simpleMessage("Mon profil"),
    "my_subscription": MessageLookupByLibrary.simpleMessage("Mon abonnement"),
    "name": MessageLookupByLibrary.simpleMessage("Nom"),
    "name_required": MessageLookupByLibrary.simpleMessage(
      "Le champ nom est obligatoire.",
    ),
    "new_password": MessageLookupByLibrary.simpleMessage(
      "Nouveau mot de passe",
    ),
    "new_total": MessageLookupByLibrary.simpleMessage("Nouveau total"),
    "news": MessageLookupByLibrary.simpleMessage("Actualités"),
    "next": MessageLookupByLibrary.simpleMessage("Suivante"),
    "night_slots": MessageLookupByLibrary.simpleMessage(
      "Plages horaires de nuit",
    ),
    "no": MessageLookupByLibrary.simpleMessage("Non"),
    "no_after_images_available": MessageLookupByLibrary.simpleMessage(
      "Aucune image après disponible",
    ),
    "no_available_dates": MessageLookupByLibrary.simpleMessage(
      "Aucune date de rendez-vous n\'est actuellement disponible.",
    ),
    "no_before_images_available": MessageLookupByLibrary.simpleMessage(
      "Aucune image avant disponible",
    ),
    "no_bookings_available": MessageLookupByLibrary.simpleMessage(
      "Aucune réservation disponible",
    ),
    "no_slots_available": MessageLookupByLibrary.simpleMessage(
      "Aucun créneau disponible",
    ),
    "notification": MessageLookupByLibrary.simpleMessage("Notification"),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "old_password_incorrect": MessageLookupByLibrary.simpleMessage(
      "L’ancien mot de passe est incorrect",
    ),
    "old_password_required": MessageLookupByLibrary.simpleMessage(
      "Le champ ancien mot de passe est obligatoire.",
    ),
    "old_password_string": MessageLookupByLibrary.simpleMessage(
      "L’ancien mot de passe doit être une chaîne de caractères.",
    ),
    "order_amount": MessageLookupByLibrary.simpleMessage(
      "Montant de la commande",
    ),
    "order_confirmation_message": m0,
    "order_details": MessageLookupByLibrary.simpleMessage(
      "Détails de la commande",
    ),
    "order_id": MessageLookupByLibrary.simpleMessage("ID de commande"),
    "order_no": MessageLookupByLibrary.simpleMessage("N° de commande"),
    "order_notes_optional": MessageLookupByLibrary.simpleMessage(
      "Notes de commande (facultatif)",
    ),
    "order_placed": MessageLookupByLibrary.simpleMessage(
      "Votre commande a été passée",
    ),
    "order_quantity": MessageLookupByLibrary.simpleMessage(
      "Quantité de commande :",
    ),
    "order_status": MessageLookupByLibrary.simpleMessage(
      "Statut de la commande",
    ),
    "order_total": MessageLookupByLibrary.simpleMessage("Total de la commande"),
    "otpVerify": MessageLookupByLibrary.simpleMessage("Vérification OTP"),
    "otp_required": MessageLookupByLibrary.simpleMessage(
      "Le champ OTP est obligatoire.",
    ),
    "otp_resent_successfully": MessageLookupByLibrary.simpleMessage(
      "OTP renvoyé avec succès",
    ),
    "otp_sent": m1,
    "paid_amount": MessageLookupByLibrary.simpleMessage("Montant payé"),
    "password": MessageLookupByLibrary.simpleMessage("Mot de passe"),
    "password_changed_successfully": MessageLookupByLibrary.simpleMessage(
      "Mot de passe modifié avec succès",
    ),
    "password_required": MessageLookupByLibrary.simpleMessage(
      "Le champ mot de passe est obligatoire.",
    ),
    "password_unique_message": MessageLookupByLibrary.simpleMessage(
      "Votre nouveau mot de passe doit être différent de ceux déjà utilisés.",
    ),
    "passwords_do_not_match": MessageLookupByLibrary.simpleMessage(
      "Les mots de passe ne correspondent pas",
    ),
    "pay_now": MessageLookupByLibrary.simpleMessage("Payer maintenant"),
    "payable_now_deposit": MessageLookupByLibrary.simpleMessage(
      "À payer maintenant (acompte)",
    ),
    "payment_completed_successfully": MessageLookupByLibrary.simpleMessage(
      "Paiement effectué avec succès",
    ),
    "payment_details": MessageLookupByLibrary.simpleMessage(
      "Détails du paiement",
    ),
    "payment_method_max_length": MessageLookupByLibrary.simpleMessage(
      "La méthode de paiement ne peut pas dépasser 50 caractères.",
    ),
    "payment_method_required": MessageLookupByLibrary.simpleMessage(
      "Le champ méthode de paiement est obligatoire.",
    ),
    "payment_method_string": MessageLookupByLibrary.simpleMessage(
      "La méthode de paiement doit être une chaîne de caractères.",
    ),
    "payment_method_supported": MessageLookupByLibrary.simpleMessage(
      "Méthode de paiement prise en charge",
    ),
    "payment_note": MessageLookupByLibrary.simpleMessage(
      "Remarque : Versez 50 % aujourd\'hui pour confirmer votre réservation. Le solde doit être réglé une fois la prestation terminée.",
    ),
    "payment_successfully_processed": MessageLookupByLibrary.simpleMessage(
      "Paiement traité avec succès",
    ),
    "payment_type": MessageLookupByLibrary.simpleMessage("Type de paiement"),
    "pending": MessageLookupByLibrary.simpleMessage("En attente"),
    "per_pet": MessageLookupByLibrary.simpleMessage("/ animal"),
    "pet_count": MessageLookupByLibrary.simpleMessage("Nombre d\'animaux"),
    "pet_details_number": m2,
    "pet_name": MessageLookupByLibrary.simpleMessage(
      "Nom de l\'animal de compagnie",
    ),
    "pet_name_max_length": MessageLookupByLibrary.simpleMessage(
      "Le nom de l’animal ne peut pas dépasser 255 caractères.",
    ),
    "pet_name_string": MessageLookupByLibrary.simpleMessage(
      "Le nom de l’animal doit être une chaîne de caractères.",
    ),
    "pet_names": MessageLookupByLibrary.simpleMessage("Noms des animaux"),
    "pet_type": MessageLookupByLibrary.simpleMessage("Type d’animal"),
    "pet_type_required": MessageLookupByLibrary.simpleMessage(
      "Le champ type d’animal est obligatoire.",
    ),
    "pets_label": MessageLookupByLibrary.simpleMessage("Animaux"),
    "phone": MessageLookupByLibrary.simpleMessage("Téléphone"),
    "phone_between_8_13": MessageLookupByLibrary.simpleMessage(
      "Le numéro de téléphone doit contenir entre 8 et 13 caractères.",
    ),
    "phone_max_length": MessageLookupByLibrary.simpleMessage(
      "Le téléphone ne peut pas dépasser 20 caractères.",
    ),
    "phone_no_required": MessageLookupByLibrary.simpleMessage(
      "Le champ numéro de téléphone est obligatoire.",
    ),
    "phone_number": MessageLookupByLibrary.simpleMessage("Numéro de téléphone"),
    "phone_required": MessageLookupByLibrary.simpleMessage(
      "Le champ téléphone est obligatoire.",
    ),
    "phone_string": MessageLookupByLibrary.simpleMessage(
      "Le téléphone doit être une chaîne de caractères.",
    ),
    "placed_on": MessageLookupByLibrary.simpleMessage("Passé le"),
    "pleaseEnableLocationServices": MessageLookupByLibrary.simpleMessage(
      "Veuillez activer les services de localisation",
    ),
    "please_draw_signature_first": MessageLookupByLibrary.simpleMessage(
      "Veuillez d’abord dessiner une signature",
    ),
    "please_enter_address": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer votre adresse",
    ),
    "please_enter_city": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer la ville",
    ),
    "please_enter_correct_email": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer une adresse e-mail correcte",
    ),
    "please_enter_coupon_code": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer un code promo",
    ),
    "please_enter_email": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer votre e-mail",
    ),
    "please_enter_full_name": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer votre nom complet",
    ),
    "please_enter_otp": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer le code OTP",
    ),
    "please_enter_password": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer le mot de passe",
    ),
    "please_enter_phone": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer votre numéro de téléphone",
    ),
    "please_enter_postcode": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer le code postal",
    ),
    "please_enter_state": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer la province/état",
    ),
    "please_enter_street_address": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer l\'adresse de la rue",
    ),
    "please_enter_valid_email": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer une adresse e-mail valide.",
    ),
    "please_enter_your_email": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer votre adresse e-mail",
    ),
    "please_select_city": MessageLookupByLibrary.simpleMessage(
      "Veuillez sélectionner votre ville",
    ),
    "please_select_pet": MessageLookupByLibrary.simpleMessage(
      "Veuillez sélectionner votre animal",
    ),
    "postcode_zip": MessageLookupByLibrary.simpleMessage("Code postal / ZIP"),
    "preferred_city": MessageLookupByLibrary.simpleMessage("Ville préférée"),
    "price": MessageLookupByLibrary.simpleMessage("Prix"),
    "price_required": MessageLookupByLibrary.simpleMessage(
      "Le champ prix est obligatoire.",
    ),
    "privacy_policy": MessageLookupByLibrary.simpleMessage(
      "Politique de confidentialité",
    ),
    "proceed_to_checkout": MessageLookupByLibrary.simpleMessage(
      "PASSER AU PAIEMENT",
    ),
    "products": MessageLookupByLibrary.simpleMessage("Produits"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "profile_update_failed": MessageLookupByLibrary.simpleMessage(
      "Échec de la mise à jour du profil",
    ),
    "profile_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "Profil mis à jour avec succès",
    ),
    "read_accept_information": MessageLookupByLibrary.simpleMessage(
      "Veuillez lire et accepter les informations ci-dessus pour continuer",
    ),
    "read_understand_info": MessageLookupByLibrary.simpleMessage(
      "J’ai lu et je comprends les informations ci-dessus",
    ),
    "recipient_address": MessageLookupByLibrary.simpleMessage(
      "Adresse du destinataire",
    ),
    "registered_successfully": MessageLookupByLibrary.simpleMessage(
      "Inscription réussie",
    ),
    "related_products": MessageLookupByLibrary.simpleMessage(
      "Produits connexes",
    ),
    "remaining_amount": MessageLookupByLibrary.simpleMessage("Montant restant"),
    "remaining_pets": MessageLookupByLibrary.simpleMessage("Animaux restants"),
    "remember_password": MessageLookupByLibrary.simpleMessage(
      "Se souvenir du mot de passe? ",
    ),
    "repeat_order": MessageLookupByLibrary.simpleMessage("Commander à nouveau"),
    "resend_code": MessageLookupByLibrary.simpleMessage("Renvoyer le code"),
    "reset_password": MessageLookupByLibrary.simpleMessage(
      "Réinitialiser le mot de passe",
    ),
    "residence_max_length": MessageLookupByLibrary.simpleMessage(
      "La résidence ne peut pas dépasser 255 caractères.",
    ),
    "residence_string": MessageLookupByLibrary.simpleMessage(
      "La résidence doit être une chaîne de caractères.",
    ),
    "retype_new_password": MessageLookupByLibrary.simpleMessage(
      "Retapez le nouveau mot de passe",
    ),
    "review": MessageLookupByLibrary.simpleMessage("Avis"),
    "same_date_slot_booked": MessageLookupByLibrary.simpleMessage(
      "Le même créneau horaire à la même date ne peut pas être réservé.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "save_and_continue": MessageLookupByLibrary.simpleMessage(
      "ENREGISTRER ET CONTINUER",
    ),
    "save_information": MessageLookupByLibrary.simpleMessage(
      "Enregistrer mes informations pour un paiement plus rapide",
    ),
    "scheduled_date_time": MessageLookupByLibrary.simpleMessage(
      "Date et heure prévues",
    ),
    "searchAddress": MessageLookupByLibrary.simpleMessage(
      "Rechercher une adresse...",
    ),
    "selectLanguage": MessageLookupByLibrary.simpleMessage("Choisir la langue"),
    "select_available_date": MessageLookupByLibrary.simpleMessage(
      "Veuillez sélectionner une date disponible.",
    ),
    "select_country": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez un pays",
    ),
    "select_exact_slots": m3,
    "select_pet_type_for_pet": m4,
    "select_slot_for_each_pet": m5,
    "select_street": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez une rue ...",
    ),
    "select_your_location": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez votre emplacement",
    ),
    "send_code": MessageLookupByLibrary.simpleMessage("Envoyer le code"),
    "service_at": MessageLookupByLibrary.simpleMessage("Service à"),
    "setting": MessageLookupByLibrary.simpleMessage("Paramètres"),
    "shipping_address": MessageLookupByLibrary.simpleMessage(
      "Adresse de livraison",
    ),
    "shopping": MessageLookupByLibrary.simpleMessage("Magasinage"),
    "signIn": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "signUp": MessageLookupByLibrary.simpleMessage("Créer un compte"),
    "sign_digital_signature": MessageLookupByLibrary.simpleMessage(
      "Signer la signature numérique",
    ),
    "sign_up": MessageLookupByLibrary.simpleMessage("S’inscrire"),
    "signature_image_too_large": MessageLookupByLibrary.simpleMessage(
      "L’image de la signature est trop volumineuse",
    ),
    "signature_required": MessageLookupByLibrary.simpleMessage(
      "Le champ signature est obligatoire.",
    ),
    "signature_uploaded_success": MessageLookupByLibrary.simpleMessage(
      "Votre signature a été téléchargée avec succès !",
    ),
    "signature_uploaded_success_message": MessageLookupByLibrary.simpleMessage(
      "Signature téléchargée avec succès.",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("Ignorer"),
    "slot_id_integer": MessageLookupByLibrary.simpleMessage(
      "L’ID du créneau doit être un entier.",
    ),
    "slot_id_required": MessageLookupByLibrary.simpleMessage(
      "Le champ ID du créneau est obligatoire.",
    ),
    "slot_limit_reached": m6,
    "slot_time": MessageLookupByLibrary.simpleMessage("Heure du créneau"),
    "state": MessageLookupByLibrary.simpleMessage("Province/État"),
    "status": MessageLookupByLibrary.simpleMessage("Statut"),
    "step_1": MessageLookupByLibrary.simpleMessage("Étape 1"),
    "street_address": MessageLookupByLibrary.simpleMessage("Adresse de la rue"),
    "submit": MessageLookupByLibrary.simpleMessage("Soumettre"),
    "subscription": MessageLookupByLibrary.simpleMessage("Abonnement"),
    "subscription_id": MessageLookupByLibrary.simpleMessage("ID d’abonnement"),
    "subscription_package": MessageLookupByLibrary.simpleMessage(
      "Forfaits d\'abonnement",
    ),
    "subtotal": MessageLookupByLibrary.simpleMessage("Sous-total"),
    "success": MessageLookupByLibrary.simpleMessage("Succès"),
    "successful": MessageLookupByLibrary.simpleMessage("Réussi"),
    "supplies": MessageLookupByLibrary.simpleMessage("Fournitures"),
    "tax_percentage_required": MessageLookupByLibrary.simpleMessage(
      "Le champ pourcentage de taxe est obligatoire.",
    ),
    "tax_price": MessageLookupByLibrary.simpleMessage("Taxe"),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "Conditions générales",
    ),
    "terms_conditions": MessageLookupByLibrary.simpleMessage(
      "Modalités et conditions",
    ),
    "terms_privacy": MessageLookupByLibrary.simpleMessage(
      "Conditions générales et Politique de confidentialité",
    ),
    "time_slots": MessageLookupByLibrary.simpleMessage("Plages horaires"),
    "tip_amount_hint": MessageLookupByLibrary.simpleMessage(
      "Entrez le montant du pourboire",
    ),
    "tip_amount_label": MessageLookupByLibrary.simpleMessage(
      "Montant du pourboire",
    ),
    "tip_description": MessageLookupByLibrary.simpleMessage(
      "Les pourboires sont facultatifs et sont versés directement pour soutenir notre équipe. Merci pour votre appréciation!",
    ),
    "tip_invalid_error": MessageLookupByLibrary.simpleMessage(
      "Veuillez entrer un montant de pourboire valide",
    ),
    "to_qualify_free_shipping": MessageLookupByLibrary.simpleMessage(
      "pour bénéficier de la livraison gratuite !",
    ),
    "top_up_your_order_by": MessageLookupByLibrary.simpleMessage(
      "Augmentez votre commande de",
    ),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "total_amount": MessageLookupByLibrary.simpleMessage("Montant total"),
    "total_price_required": MessageLookupByLibrary.simpleMessage(
      "Le champ prix total est obligatoire.",
    ),
    "toys": MessageLookupByLibrary.simpleMessage("Jouets"),
    "track_order": MessageLookupByLibrary.simpleMessage("Suivre la commande"),
    "transaction_id_required": MessageLookupByLibrary.simpleMessage(
      "Le champ ID de transaction est obligatoire.",
    ),
    "transaction_id_string": MessageLookupByLibrary.simpleMessage(
      "L’ID de transaction doit être une chaîne de caractères.",
    ),
    "transaction_time": MessageLookupByLibrary.simpleMessage(
      "Heure de la transaction",
    ),
    "treats": MessageLookupByLibrary.simpleMessage("Friandises"),
    "type_integer": MessageLookupByLibrary.simpleMessage(
      "Le type doit être un entier.",
    ),
    "type_required": MessageLookupByLibrary.simpleMessage(
      "Le champ type est obligatoire.",
    ),
    "update_book_now": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour Réserver maintenant",
    ),
    "update_password": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour le mot de passe",
    ),
    "uploaded_images": MessageLookupByLibrary.simpleMessage(
      "Images téléchargées",
    ),
    "user_id_required": MessageLookupByLibrary.simpleMessage(
      "Le champ ID utilisateur est obligatoire.",
    ),
    "user_not_found": MessageLookupByLibrary.simpleMessage(
      "Désolé, nous n’avons pas trouvé cet utilisateur.",
    ),
    "user_otp_not_verified": MessageLookupByLibrary.simpleMessage(
      "L’OTP utilisateur n’est pas vérifié. Veuillez d’abord vérifier l’OTP.",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("Vérifier"),
    "view_all": MessageLookupByLibrary.simpleMessage("Voir tout"),
    "view_details": MessageLookupByLibrary.simpleMessage("VOIR LES DÉTAILS"),
    "view_details_1": MessageLookupByLibrary.simpleMessage("Voir les détails"),
    "yes": MessageLookupByLibrary.simpleMessage("Oui"),
    "your_address": MessageLookupByLibrary.simpleMessage("Votre adresse"),
    "your_name": MessageLookupByLibrary.simpleMessage("Votre nom"),
    "your_name_max_length": MessageLookupByLibrary.simpleMessage(
      "Votre nom ne peut pas dépasser 255 caractères.",
    ),
    "your_name_required": MessageLookupByLibrary.simpleMessage(
      "Le champ votre nom est obligatoire.",
    ),
    "your_name_string": MessageLookupByLibrary.simpleMessage(
      "Votre nom doit être une chaîne de caractères.",
    ),
  };
}
