class Library {
  String _name;
  List<String> _books;
  int _maxCapacity;

  // Constructeur principal
  Library(this._name, this._books, this._maxCapacity);

  // Constructeur nommé
  Library.empty(this._name, this._maxCapacity) : _books = [];

  // Getters
  String get name => _name;

  List<String> get books => List.unmodifiable(_books);

  int get maxCapacity => _maxCapacity;

  // Getter calculé
  bool get isFull => _books.length >= _maxCapacity;

  // Setter avec validation
  set maxCapacity(int valeur) {
    if (valeur > 0) {
      _maxCapacity = valeur;
    } else {
      throw ArgumentError("La capacité doit être > 0");
    }
  }

  // Ajouter un livre
  void addBook(String book) {
    if (!isFull) {
      _books.add(book);
    } else {
      print("Bibliothèque pleine");
    }
  }

  // Retirer un livre
  void removeBook(String book) {
    if (_books.contains(book)) {
      _books.remove(book);
    } else {
      print("Livre '$book' pa egziste");
    }
  }

  // Lister les livres
   void listBooks() {
    if (_books.isEmpty) {
      print("Aucun livre dans la bibliothèque");
    } else {
      for (var book in _books) {
        print(book);
      }
    }
  }
}