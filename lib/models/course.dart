class Course {
  final String id;
  final String code;
  final String title;
  final String instructor;
  final int units;

  const Course({
    required this.id,
    required this.code,
    required this.title,
    required this.instructor,
    required this.units,
  });
}

const sampleCourses = [
  Course(id: '1', code: 'MOBPROG', title: 'Mobile App Development', instructor: 'Prof. J. Macam', units: 3),
  Course(id: '2', code: 'DATSTRUC', title: 'Data Structures & Algorithms', instructor: 'Dr. A. Reyes', units: 3),
  Course(id: '3', code: 'WEBDEV2', title: 'Full-Stack Web Engineering', instructor: 'Prof. M. Santos', units: 3),
  Course(id: '4', code: 'OPERSYS', title: 'Operating Systems', instructor: 'Dr. R. Cruz', units: 3),
  Course(id: '5', code: 'DBSYS1', title: 'Database Management Systems', instructor: 'Prof. L. Lim', units: 3),
  Course(id: '6', code: 'SOFTENG', title: 'Software Engineering Principles', instructor: 'Dr. C. Bautista', units: 3),
];

/// Holds the signed-up user's name in memory for the Profile tab.
class UserSession {
  static String fullName = 'Student';
}