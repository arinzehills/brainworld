class LabIntro {
  // final String role;

  final String id;
  final String title;
  final String
      explanation; //telling us what the practical is about, e.g what is conservation of mechenical energy
  // final String? phone;
  // final String? profilePicture;
  // final String? password;
  String? assignments;

  LabIntro({
    required this.id,
    required this.title,
    required this.explanation,
    // this.phone,
    // this.profilePicture,
    // this.password,
    this.assignments,
  });
  static LabIntro fromJson(Map<String, dynamic> json) => LabIntro(
        id: json['_id'],
        title: json['title'],
        explanation: json['explanation'],
        // profilePicture: json['profilePicture'],
        // phone: json['phone'],
        assignments: json['assignments'],
      );
  Map<String, Object?> toJson() => {
        // 'id': id,
        'title': title,
        'explanation': explanation,
        // 'profilePicture': profilePicture,
        // 'password': password,
        'assignments': assignments,
      };
}
