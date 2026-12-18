class FaqModel {
  int? id;
  String? question;
  String? answer;

  FaqModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    question = json["question"]?.toString();
    answer = json["answer"]?.toString();
  }
}
