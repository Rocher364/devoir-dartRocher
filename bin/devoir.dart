import '../lib/devoir.dart';

void main() {
   var lib = Library.empty("Bibliyotèk Lekòl", 3);

   lib.addBook("ti malice");
  lib.addBook("wi mw konn li");
  lib.addBook(" science social");

  print("Liste des livres:");
  lib.listBooks();

  lib.removeBook("wi mw konn li");

  print("\n quand vous suprimer:");
  lib.listBooks();

  print("\nFull? ${lib.isFull}");
}