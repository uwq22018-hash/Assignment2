// Assignment 1 - Part 1: Dart Problems

// Problem 1: Sum of even numbers
int sumEvenNumbers(List<int> numbers) {
  return numbers
      .where((number) => number.isEven)
      .fold(0, (sum, number) => sum + number);
}

// Problem 2: Count word frequency
Map<String, int> countWords(List<String> words) {
  final Map<String, int> frequency = {};

  for (final word in words) {
    frequency[word] = (frequency[word] ?? 0) + 1;
  }

  return frequency;
}

// Problem 3: Student class
class Student {
  final String name;
  final double gpa;

  Student({
    required this.name,
    required this.gpa,
  });

  bool isHonors() {
    return gpa >= 3.5;
  }

  @override
  String toString() {
    return 'Student: $name | GPA: $gpa';
  }
}

// Problem 4: Create and sort five students
void main() {
  final numbers = [2, 5, 8, 10, 13, 16];

  print('Problem 1:');
  print('Even numbers sum: ${sumEvenNumbers(numbers)}');

  print('\nProblem 2:');

  final words = [
    'Dart',
    'Flutter',
    'Dart',
    'Programming',
    'Flutter',
    'Dart'
  ];

  print(countWords(words));

  print('\nProblem 3 & 4:');

  final students = [
    Student(name: 'Ahmed', gpa: 3.8),
    Student(name: 'Sara', gpa: 4.0),
    Student(name: 'Omar', gpa: 3.2),
    Student(name: 'Nora', gpa: 3.6),
    Student(name: 'Khalid', gpa: 3.1),
  ];

  final honorsStudents = students
      .where((student) => student.isHonors())
      .toList();

  honorsStudents.sort(
    (a, b) => b.gpa.compareTo(a.gpa),
  );

  print('Honors Students:');

  for (final student in honorsStudents) {
    print(student);
  }
}