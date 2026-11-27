// Lab L2 · grade logic. Pure Dart: no widgets, so it is easy to trace and
// to unit-test (test/grade_test.dart).
//
// The bodies below are placeholders so that the project and the tests
// compile. Replace them as the lab slides say.

// TODO(Step 1): Write gradeFor() with the COE67-332 grading scale:
//   A 80–100 · B+ 75–<80 · B 70–<75 · C+ 65–<70 · C 60–<65 ·
//   D+ 55–<60 · D 50–<55 · F below 50
// 1. If score < 0 or score > 100: throw RangeError.range(score, 0, 100, 'score');
// 2. Then one `if (score >= …) return '…';` per band, from A down to D.
// 3. Last line: return 'F';
// Then delete the `skip:` of the gradeFor group in test/grade_test.dart.
String gradeFor(double score) {
  if (score < 0 || score > 100) {
    throw RangeError.range(score, 0, 100, 'score');
  }
  if (score >= 80) return 'A';
  if (score >= 75) return 'B+';
  if (score >= 70) return 'B';
  if (score >= 65) return 'C+';
  if (score >= 60) return 'C';
  if (score >= 55) return 'D+';
  if (score >= 50) return 'D';
  return 'F';
}

class Student {
  const Student({required this.name, required this.score, this.nickname});

  final String name;
  final double score;
  final String? nickname;

  String get displayName => nickname ?? name;

  String get grade => gradeFor(score);
}

double average(List<Student> students) {
  if (students.isEmpty) return 0;
  double sum = 0;
  for (final s in students) {
    sum += s.score;
  }
  return sum / students.length;
}