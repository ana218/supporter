enum User { user, robot }

enum TtsState { playing, stopped, paused, continued }

// class AnswerModel {
//   int id;
//   String ask;
//   String? time;
//   User userType;
//   AnswerModel({
//     required this.id,
//     required this.ask,
//     required this.userType,
//     this.time,
//   });
// }
// class ChatModel {
//   int id;
//   String text;
//   int askId;
//   int answerId;
//   bool isAnswer;
//   String? time;
//   User userType;
//   ChatModel({
//     required this.id,
//     required this.askId,
//     required this.answerId,
//     required this.text,
//     required this.userType,
//     this.time,
//     this.isAnswer = false,
//   });
// }

List<ChatModel> askList = [
  ChatModel(
    id: 0,
    askId: 1,
    answerId: 1,
    userType: User.robot,
    ask: "ما هو اسم الطالب",
    dropDwon: [],
    answer: '',
  ),
  ChatModel(
    id: 1,
    askId: 2,
    answerId: 2,
    userType: User.robot,
    ask: "ما هو الصف او المرحلة التعليمية",
    dropDwon: [
      'الصف الاول الابتدائي',
      'الصف الثانى الابتدائي',
      'الصف الثالث الابتدائي',
      'الصف الرابع الابتدائي',
    ],
    answer: '',
  ),
  ChatModel(
    id: 2,
    askId: 3,
    answerId: 3,
    userType: User.robot,
    ask: "ما هو تاريخ الميلاد",
    dropDwon: [],
    answer: '',
  ),
  ChatModel(
    id: 3,
    askId: 4,
    answerId: 4,
    userType: User.robot,
    ask: "ادخل رقم الهاتف",
    dropDwon: [],
    answer: '',
  ),
  ChatModel(
    id: 4,
    askId: 5,
    answerId: 5,
    userType: User.robot,
    ask: "ما هي الجنسيه",
    dropDwon: [],
    answer: '',
  ),
  ChatModel(
    id: 5,
    askId: 6,
    answerId: 6,
    userType: User.robot,
    ask: "ما هو نوع الطالب",
    dropDwon: ['ذكر', 'انثى'],
    answer: '',
  ),

  ChatModel(
    id: 6,
    askId: 7,
    answerId: 7,
    userType: User.robot,
    ask: "ما هي الديانه",
    dropDwon: ['مسلم', 'مسيحي'],
    answer: '',
  ),
  ChatModel(
    id: 7,
    askId: 8,
    answerId: 8,
    userType: User.robot,
    ask: "كيف عرفت عن المدرسة",
    dropDwon: [],
    answer: '',
  ),
];

class ChatModel {
  int id;
  int askId;
  String ask;
  int answerId;
  String answer;
  bool isAnswer;
  List<String> dropDwon;
  User userType;
  ChatModel({
    required this.id,
    required this.askId,
    required this.ask,
    required this.answerId,
    required this.answer,
    required this.userType,
    required this.dropDwon,
    this.isAnswer = false,
  });
}
