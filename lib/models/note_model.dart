class NoteModel {
  // Define class properties
  int? id; // User ID
  String? number; // User Number
  String? name; // User Name
  String? major; // User Major
  String? description; // User Description
  String? address; // User Address
  String? phone; // User Phone

  // Constructor with optional 'id' parameter
  NoteModel(this.number, this.name, this.major, this.description, this.address, this.phone, {this.id});

  // Convert a Note into a Map. The keys must correspond to the names of the
  // columns in the database.
  NoteModel.fromJson(Map<String, dynamic> map) {
    id = map['id'];
    number = map['number'];
    name = map['name'];
    major = map['major'];
    description = map['description'];
    address = map['address'];
    phone = map['phone'];
  }

// Method to convert a 'NoteModel' to a map
  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'name': name,
      'major': major,
      'description': description,
      'address': address,
      'phone': phone,
    };
  }
}
