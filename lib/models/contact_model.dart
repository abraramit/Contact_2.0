final String tableContact = "tbl_contact";
final String tableContactColId = "id";
final String tableContactColName = "name";
final String tableContactColMobile = "mobile";
final String tableContactColEmail = "email";
final String tableContactColAddress = "address";
final String tableContactColCompany = "company";
final String tableContactColWebsite = "website";
final String tableContactColNickname = "nickname";
final String tableContactColNote = "note";
final String tableContactColFavorite = "favorite";
final String tableContactColImage = "image";

class ContactModel {
  int id;
  String name;
  String mobile;
  String email;
  String address;
  String company;
  String website;
  String nickname;
  String note;
  String image;
  bool favorite;

  ContactModel(
      {this.id = 0,
      required this.name,
      required this.mobile,
      this.email = "",
      this.address = "",
      this.company = "",
      this.website = "",
      this.nickname = "",
      this.note = "",
        this.image = "",
      //this.image = "https://static.vecteezy.com/system/resources/previews/004/693/517/non_2x/simple-human-male-and-female-icons-free-vector.jpg",
      this.favorite = false
      });

//contact to map converter
  Map<String, dynamic> toMap() {
    var map = <String, dynamic> {
      tableContactColName : name,
      tableContactColMobile : mobile,
      tableContactColEmail : email,
      tableContactColAddress : address,
      tableContactColCompany : company,
      tableContactColWebsite : website,
      tableContactColNickname : nickname,
      tableContactColNote : note,
      tableContactColFavorite : favorite ? 1 : 0,
      tableContactColImage : image,
      //(if condition) ? (true hole) : (else or false hole)
    };
    if(id > 0){
      map[tableContactColId] = id;
    }
    return map;
  }

//map to contact converter
  factory ContactModel.fromMap(Map<String, dynamic> map) => ContactModel(
      id: map[tableContactColId],
      name: map[tableContactColName],
      mobile: map[tableContactColMobile],
      email: map[tableContactColEmail],
      address: map[tableContactColAddress],
      company: map[tableContactColCompany],
      website: map[tableContactColWebsite],
      nickname: map[tableContactColNickname],
      note: map[tableContactColNote],
      favorite: map[tableContactColFavorite] == 1 ? true : false,
      image: map[tableContactColImage],
  );

  @override
  String toString() {
    return 'ContactModel{id: $id, name: $name, mobile: $mobile, email: $email, address: $address, company: $company, website: $website, nickname: $nickname, note: $note, favorite: $favorite, image: $image}';
  }
}

