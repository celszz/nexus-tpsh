class SchoolClass{
  final String id;
  final String name;
  final int grade;
  final String? parallelLetter;

  const SchoolClass({
    required this.id,
    required this.name,
    required this.grade,
    this.parallelLetter,});

}