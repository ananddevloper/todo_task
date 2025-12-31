class TodoModel {
  final String title;
  final String subtitle;
  final String description;
  final bool isCompleted;

TodoModel({ // jab todo modal bana rahe hai and jab list me add kar rahe hai tab es code ka use kiya jata hai.
  required this.title,
  required this.subtitle,
  required this.description,
  this.isCompleted = false,
});

}