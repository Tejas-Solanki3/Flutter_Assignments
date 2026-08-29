// Simple Library System Modeling in Dart

// Base Class demonstrating OOP
abstract class LibraryItem {
  // Variables
  String title;
  String id;
  bool isCheckedOut;

  LibraryItem(this.title, this.id, {this.isCheckedOut = false});

  // Function
  void displayInfo();
}

// Inheritance: Book extends LibraryItem
class Book extends LibraryItem {
  String author;
  int pages;

  Book(String title, String id, this.author, this.pages, {bool isCheckedOut = false})
      : super(title, id, isCheckedOut: isCheckedOut);

  @override
  void displayInfo() {
    print('Book [$id]: "$title" by $author ($pages pages) - ${isCheckedOut ? "Checked Out" : "Available"}');
  }
}

// Inheritance: Magazine extends LibraryItem
class Magazine extends LibraryItem {
  int issueNumber;

  Magazine(String title, String id, this.issueNumber, {bool isCheckedOut = false})
      : super(title, id, isCheckedOut: isCheckedOut);

  @override
  void displayInfo() {
    print('Magazine [$id]: "$title" (Issue #$issueNumber) - ${isCheckedOut ? "Checked Out" : "Available"}');
  }
}

// Library System Class to manage items
class LibrarySystem {
  List<LibraryItem> _items = [];

  // Function to add an item
  void addItem(LibraryItem item) {
    _items.add(item);
    print('Added: ${item.title}');
  }

  // Function with loop to display all items
  void displayAllItems() {
    if (_items.isEmpty) {
      print('The library is currently empty.');
      return;
    }
    
    print('\n--- Library Inventory ---');
    // Loop (for-in)
    for (var item in _items) {
      item.displayInfo();
    }
    print('-------------------------\n');
  }

  // Function to checkout an item
  void checkoutItem(String id) {
    // Loop
    for (var item in _items) {
      if (item.id == id) {
        if (!item.isCheckedOut) {
          item.isCheckedOut = true;
          print('Successfully checked out: ${item.title}');
        } else {
          print('Item is already checked out: ${item.title}');
        }
        return;
      }
    }
    print('Item with ID $id not found.');
  }

  // Function to return an item
  void returnItem(String id) {
    for (var item in _items) {
      if (item.id == id) {
        if (item.isCheckedOut) {
          item.isCheckedOut = false;
          print('Successfully returned: ${item.title}');
        } else {
          print('Item was not checked out: ${item.title}');
        }
        return;
      }
    }
    print('Item with ID $id not found.');
  }
}

// Main Function to execute the console program
void main() {
  LibrarySystem myLibrary = LibrarySystem();

  print('Welcome to the Simple Library System!\n');

  // Creating objects using classes
  Book book1 = Book('The Great Gatsby', 'B001', 'F. Scott Fitzgerald', 180);
  Book book2 = Book('1984', 'B002', 'George Orwell', 328);
  Magazine mag1 = Magazine('National Geographic', 'M001', 202);

  // Calling functions
  myLibrary.addItem(book1);
  myLibrary.addItem(book2);
  myLibrary.addItem(mag1);

  // Display initial inventory
  myLibrary.displayAllItems();

  // Checkout operations
  myLibrary.checkoutItem('B001');
  myLibrary.checkoutItem('M001');
  myLibrary.checkoutItem('B003'); // Attempt to checkout non-existent item
  
  // Display inventory after checkout
  myLibrary.displayAllItems();

  // Return operations
  myLibrary.returnItem('B001');
  
  // Display final inventory
  myLibrary.displayAllItems();
}
