class Question {
  int? id;
  String type;
  String question;
  String? options;
  String answer;

  Question({
    this.id,
    required this.type,
    required this.question,
    this.options,
    required this.answer,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'question': question,
      'options': options,
      'answer': answer,
    };
  }

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'],
      type: map['type'],
      question: map['question'],
      options: map['options'],
      answer: map['answer'],
    );
  }
}
