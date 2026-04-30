// ============================================================
// SCRIPT D'APPRENTISSAGE PROFESSIONNEL DART
// ============================================================
// Objectif: Maîtriser les fondamentaux et les concepts avancés
// Durée: 7 jours avec exercices pratiques
// ============================================================

import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

// ==================== JOUR 1: FONDAMENTAUX ====================

/// Exercice 1.1: Variables et types de base
void jour1_fondamentaux() {
  print('\n--- JOUR 1: Fondamentaux ---\n');
  
  // Types de base
  String nom = "Dart Developer";
  int age = 25;
  double taille = 1.75;
  bool estActif = true;
  
  // Null safety (important!)
  String? nullableString = null;
  late String lateInitString; // Initialisé plus tard
  
  // var et dynamic
  var infereType = "Ceci est un String";
  dynamic peutEtreNimporteQuoi = 42;
  peutEtreNimporteQuoi = "Maintenant c'est un string";
  
  print("Nom: $nom, Age: $age ans");
  print("Nullable: $nullableString");
  
  // Const et final
  const pi = 3.14159; // Compile-time constant
  final maintenant = DateTime.now(); // Runtime constant
  
  // Exercice pratique
  print("\n--- Exercice 1: Calculez l'IMC ---");
  double poids = 70.5;
  double imc = poids / (taille * taille);
  print("IMC: ${imc.toStringAsFixed(2)}");
}

// ==================== JOUR 2: COLLECTIONS & FONCTIONS ====================

/// Exercice 2.1: Listes, Sets, Maps
void jour2_collections() {
  print('\n--- JOUR 2: Collections ---\n');
  
  // Listes
  List<int> nombres = [1, 2, 3, 4, 5];
  var listesImmutables = const [1, 2, 3];
  
  // Opérations sur listes
  nombres.add(6);
  nombres.addAll([7, 8, 9]);
  var filtres = nombres.where((n) => n > 5).toList();
  
  print("Liste originale: $nombres");
  print("Filtrés (>5): $filtres");
  
  // Sets (unique values)
  Set<String> fruits = {'pomme', 'banane', 'orange'};
  fruits.add('pomme'); // N'ajoute pas de doublon
  print("Fruits: $fruits");
  
  // Maps
  Map<String, int> ages = {
    'Alice': 30,
    'Bob': 25,
    'Charlie': 35,
  };
  
  ages.forEach((nom, age) {
    print("$nom a $age ans");
  });
  
  // Collection if et spread operators
  bool ajouterRouge = true;
  List<String> couleurs = [
    'bleu',
    'vert',
    if (ajouterRouge) 'rouge',
    ...['jaune', 'violet']
  ];
  print("Couleurs: $couleurs");
}

/// Exercice 2.2: Fonctions avancées
void jour2_fonctions() {
  print('\n--- Fonctions avancées ---\n');
  
  // Fonction avec paramètres nommés
  void afficherUtilisateur({required String nom, int age = 0, String? email}) {
    print("Utilisateur: $nom, Age: $age${email != null ? ', Email: $email' : ''}");
  }
  
  afficherUtilisateur(nom: "John", age: 30, email: "john@example.com");
  
  // Fonction comme paramètre (higher-order function)
  List<int> appliquerOperation(List<int> list, int Function(int) operation) {
    return list.map(operation).toList();
  }
  
  var doubleNombres = appliquerOperation([1, 2, 3, 4], (n) => n * 2);
  print("Doublé: $doubleNombres");
  
  // Fonction fléchée
  int addition(int a, int b) => a + b;
  print("Addition: ${addition(5, 3)}");
  
  // Closure
  Function creerMultiplicateur(int facteur) {
    return (int valeur) => valeur * facteur;
  }
  
  var multiplierPar3 = creerMultiplicateur(3);
  print("5 x 3 = ${multiplierPar3(5)}");
  
  // Exercice pratique
  print("\n--- Exercice 2: Pipeline de transformation ---");
  List<int> pipeline = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
      .where((n) => n.isEven) // Garder pairs
      .map((n) => n * n)      // Élever au carré
      .take(3)                // Prendre les 3 premiers
      .toList();
  
  print("Résultat pipeline: $pipeline");
}

// ==================== JOUR 3: PROGRAMMATION ORIENTÉE OBJET ====================

/// Exercice 3.1: Classes et héritage
class Personne {
  // Propriétés avec getters/setters
  String _nom;
  int _age;
  
  Personne(this._nom, this._age);
  
  // Getters
  String get nom => _nom;
  int get age => _age;
  
  // Setters avec validation
  set age(int nouvelAge) {
    if (nouvelAge > 0 && nouvelAge < 150) {
      _age = nouvelAge;
    } else {
      throw Exception("Âge invalide");
    }
  }
  
  // Méthode
  void afficherDetails() {
    print("Personne: $_nom, $_age ans");
  }
  
  // Méthode nommée constructeur
  Personne.anonyme() : _nom = "Anonyme", _age = 0;
  
  // Factory constructor
  factory Personne.fromJson(Map<String, dynamic> json) {
    return Personne(json['nom'], json['age']);
  }
  
  @override
  String toString() => "Personne(nom: $_nom, age: $_age)";
}

// Héritage
class Employe extends Personne {
  String _poste;
  double _salaire;
  
  Employe(String nom, int age, this._poste, this._salaire) : super(nom, age);
  
  @override
  void afficherDetails() {
    super.afficherDetails();
    print("Poste: $_poste, Salaire: $_salaire €");
  }
  
  // Méthode spécifique
  void augmenterSalaire(double pourcentage) {
    _salaire *= (1 + pourcentage / 100);
    print("Nouveau salaire: $_salaire €");
  }
}

// Mixins (réutilisation de code)
mixin Logger {
  void log(String message) {
    print("[LOG] $message - ${DateTime.now()}");
  }
}

mixin Validation {
  bool valideEmail(String email) {
    return email.contains('@') && email.contains('.');
  }
}

class Utilisateur with Logger, Validation {
  String nom;
  String email;
  
  Utilisateur(this.nom, this.email) {
    if (!valideEmail(email)) {
      //log("Email invalide pour");
    }
  }
}

void jour3_oop() {
  print('\n--- JOUR 3: Programmation Orientée Objet ---\n');
  
  var personne = Personne("Alice", 28);
  personne.afficherDetails();
  
  var employe = Employe("Bob", 35, "Développeur", 45000);
  employe.afficherDetails();
  employe.augmenterSalaire(10);
  
  var utilisateur = Utilisateur("Charlie", "charlie@example.com");
  utilisateur.log("Utilisateur créé");
  
  // Exercice pratique
  print("\n--- Exercice 3: Système de gestion d'inventaire ---");
  

// ==================== JOUR 4: PROGRAMMATION FONCTIONNELLE & ASYNCHRONE ====================

/// Exercice 4.1: Programmation asynchrone
Future<void> jour4_asynchrone() async {
  print('\n--- JOUR 4: Programmation Asynchrone ---\n');
  
  // Future et async/await
  Future<String> fetchUserData() async {
    await Future.delayed(Duration(seconds: 2));
    return "Données utilisateur chargées";
  }
  
  print("Chargement...");
  var data = await fetchUserData();
  print(data);
  
  // Stream
  Stream<int> genererNombres() async* {
    for (int i = 1; i <= 5; i++) {
      await Future.delayed(Duration(seconds: 1));
      yield i;
    }
  }
  
  print("Stream de nombres:");
  await for (var nombre in genererNombres()) {
    print("Reçu: $nombre");
  }
  
  // Future avec gestion d'erreur
  Future<String> operationRisquee() async {
    throw Exception("Quelque chose s'est mal passé");
  }
  
  try {
    await operationRisquee();
  } catch (e) {
    print("Erreur attrapée: $e");
  }
  
  // StreamController
  var controller = StreamController<int>();
  controller.stream.listen((data) {
    print("StreamController reçu: $data");
  });
  
  controller.add(1);
  controller.add(2);
  await controller.close();
  
  // Exercice pratique
  print("\n--- Exercice 4: Simulation API call ---");
  
  Future<List<String>> fetchUsers() async {
    await Future.delayed(Duration(seconds: 1));
    return ['Alice', 'Bob', 'Charlie'];
  }
  
  Future<List<String>> fetchPosts() async {
    await Future.delayed(Duration(seconds: 1));
    return ['Post 1', 'Post 2', 'Post 3'];
  }
  
  // Exécution parallèle
  var results = await Future.wait([fetchUsers(), fetchPosts()]);
  print("Utilisateurs: ${results[0]}");
  print("Posts: ${results[1]}");
}

// ==================== JOUR 5: GESTION D'ÉTAT & PATTERNS ====================

/// Exercice 5.1: Design patterns en Dart

}