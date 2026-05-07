# To do list 

## 1. ARCHITECTURE DES DONNÉES (MySQL/PostgreSQL)
ok -Table `users` : id, nom, email, mdp, genre, solde, est_gold (boolean), role (admin/user). 
ok -Table `user_details` : id, user_id, taille, poids, imc_initial, date_enregistrement.
ok -Table `regimes` : id, nom, prix_journalier, p_viande, p_poisson, p_volaille, poids_impact_par_semaine.
ok -Table `activites` : id, nom, calories_burn_index.
ok -Table `codes_wallet` : id, code (unique), montant, est_valide (default true).
ok -Table `achats` : id, user_id, type (regime/gold), montant_paye, date_achat.

## 2. DÉVELOPPEMENT FRONT-OFFICE (Utilisateurs)
-INSCRIPTION : Création d'un formulaire en 2 pages (Page 1 : Identité / Page 2 : Santé) avec passage des données par Session.
-CONNEXION : Système de login sécurisé avec gestion des sessions CodeIgniter.
-CALCUL IMC : Script automatique affichant l'IMC dès la complétion du profil.
-LOGIQUE D'OBJECTIFS : 
    - Formulaire de choix (augmenter son poids / reduire son poids / IMC Idéal).
    - Algorithme de suggestion : "Durée = (Poids visé - Poids actuel) / Impact du régime".
-PORTEFEUILLE : 
    - Champ de saisie de code avec appel AJAX pour vérification instantanée.
    - Mise à jour du solde en base de données sans rechargement.
-OPTION GOLD : 
    - Interface d'achat Gold (prix fixe à définir, ex: 50 000 Ar).
    - Application automatique de la remise de 15% sur le prix des régimes si `est_gold == true`.
-EXPORT : Intégration de la librairie DomPDF pour générer le récapitulatif du programme.

## 3. DÉVELOPPEMENT BACK-OFFICE (Administration)
-AUTHENTIFICATION : Sécurisation de l'accès (uniquement si `role == 'admin'`).
-DASHBOARD : 
    - Intégration de Chart.js pour visualiser la répartition des utilisateurs par objectif.
    - Tableaux croisés des revenus par type de régime.
-GESTION CRUD :
    - Interface de gestion des Régimes (incluant les % viande/poisson/volaille).
    - Interface de gestion des Activités Sportives.
    - Système de validation/activation des codes de recharge.
    - CRUD des paramètres système (seuils IMC, tarifs de base).

## 4. INTERFACE & TECHNOLOGIES
-Intégration HTML/CSS (Bootstrap recommandé pour la rapidité).
-Scripts JavaScript/AJAX pour une expérience fluide (recharge wallet, calculs en direct).
-Respect de l'architecture MVC propre à CodeIgniter.

## 5. JEU DE DONNÉES MINIMAL (À insérer)
-5 Utilisateurs (Admin et Clients).
-15 Codes de portefeuille uniques.
-5 Régimes (ex: Keto, Protéiné, Équilibré, etc.).
-5 Activités sportives (ex: Cardio, Musculation, Natation, etc.).












1. Modèles d'Authentification et Utilisateurs

    UserModel : Gère l'inscription en deux étapes (données d'accès vs données de profil). Il doit inclure des méthodes pour vérifier les identifiants et gérer les sessions utilisateurs.  

ProfileModel : Spécialisé dans le calcul de l'IMC (Indice de Masse Corporelle). C'est ici que tu placeras la formule : IMC=taille2poids​.  

GoalModel : Gère les trois objectifs (Augmenter, Réduire, IMC idéal) et calcule la différence entre le poids actuel et l'objectif.  

2. Modèles de Contenu (Régimes & Sport)

    DietModel : Gère le CRUD des régimes et la composition nutritionnelle (% viande, poisson, volaille). Il doit aussi contenir la logique de filtrage pour suggérer un régime selon l'objectif de l'utilisateur.  

SportModel : Gère le catalogue des activités sportives.  

SuggestionModel : Ce modèle est le "cerveau" ; il lie les régimes et les sports à un profil utilisateur pour générer un programme sur une durée précise.  

3. Modèles Transactionnels (Finances)

    WalletModel : Gère le solde de l'utilisateur. Il inclut la fonction recharger() qui doit vérifier et invalider les codes de recharge.  

CodeModel : Gère la validation des 15 codes minimum requis en Back Office.  

SubscriptionModel : Gère l'option Gold. Il doit contenir la logique métier qui applique systématiquement la remise de 15 % sur le prix des régimes si l'utilisateur est membre Gold.  

4. Modèle d'Administration (Back Office)

    AdminModel : Fournit les données pour le tableau de bord (statistiques, graphiques, tableaux croisés). Il agrège les données de tous les autres modèles pour les rapports du Back Office.