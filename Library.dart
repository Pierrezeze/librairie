import 'dart:io';

class Library {
  String _name;
  List<String> _books;
  int _maxCapacity;

  Library(this._name, this._books, this._maxCapacity);

  // Constructeur nommé pour une bibliothèque vide
  Library.empty() : _name = "Ma Bibliothèque", _books = [], _maxCapacity = 5;

  // Getters
  String get name => _name;
  List<String> get books => _books;
  int get maxCapacity => _maxCapacity;
  bool get isFull => _books.length >= _maxCapacity;

  // Setter avec validation
  set maxCapacity(int value) {
    if (value > 0) {
      _maxCapacity = value;
      print("Capacité mise à jour à $_maxCapacity.");
    } else {
      print("Erreur : La capacité doit être > 0.");
    }
  }
// Méthodes pour ajouter les livres
  void addBook(String title) {
    if (!isFull) {
      _books.add(title);
      print("Livre ajouté avec succès !");
    } else {
      print("Erreur : La bibliothèque est pleine.");
    }
  }

//methode pour supprimer les livres
  void removeBook(String title) {
    if (_books.contains(title)) {
      _books.remove(title);
      print("Livre '$title' supprimé.");
    } else {
      print("Erreur : Ce livre n'existe pas.");
    }
  }

//methode pour lister les livres
  void listBooks() {
    print("\n--- Liste des livres ---");
    if (_books.isEmpty) {
      print("Aucun livre enregistré.");
    } else {
      for (var i = 0; i < _books.length; i++) {
        print("${i + 1}. ${_books[i]}");
      }
    }
    print("------------------------");
  }
}

void main() {
  Library maBiblio = Library.empty();
  bool continuer = true;

  print("Bienvenue dans le système de gestion de ${maBiblio.name}");

  while (continuer) {
    print("\n--- MENU PRINCIPAL ---");
    print("1. Ajouter un livre");
    print("2. Supprimer un livre");
    print("3. Lister les livres");
    print("4. Modifier la capacité");
    print("5. Quitter");
    stdout.write("Votre choix : ");

    String? choix = stdin.readLineSync();

    switch (choix) {
      case '1':
        stdout.write("Nom du livre à ajouter : ");
        String? nom = stdin.readLineSync();
        if (nom != null && nom.isNotEmpty) maBiblio.addBook(nom);
        break;

      case '2':
        stdout.write("Nom du livre à supprimer : ");
        String? nomSup = stdin.readLineSync();
        if (nomSup != null) maBiblio.removeBook(nomSup);
        break;

      case '3':
        maBiblio.listBooks();
        break;

      case '4':
        stdout.write("Nouvelle capacité : ");
        String? capSaisie = stdin.readLineSync();
        if (capSaisie != null) {
          int? nouvelleCap = int.tryParse(capSaisie);
          if (nouvelleCap != null) maBiblio.maxCapacity = nouvelleCap;
        }
        break;

      case '5':
        continuer = false;
        print("Fermeture du programme...");
        break;

      default:
        print("Choix invalide, réessayez.");
    }
  }
}
