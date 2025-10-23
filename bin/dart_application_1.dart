import 'dart:io';

// -----------------------------------------------------------------
// Enum for type-safe grade representation
// -----------------------------------------------------------------
enum Grade { A, B, C, D, F }

// -----------------------------------------------------------------
// DATA MODELS (CLASSES)
// -----------------------------------------------------------------
class Enrollment {
  final Student student;
  final Course course;
  Grade? grade;

  Enrollment(this.student, this.course, {this.grade});
}

class Course {
  final String courseCode; // Should not be changed
  String courseName; // Editable
  int creditHours; // Editable
  final List<Enrollment> enrollments = [];

  Course(this.courseCode, this.courseName, this.creditHours);

  double calculateAverageGrade() {
      final gradedEnrollments = enrollments.where((e) => e.grade != null).toList();
      if (gradedEnrollments.isEmpty) return 0.0;

      double totalPoints = 0;
      for (var enrollment in gradedEnrollments) {
          switch (enrollment.grade!) {
              case Grade.A: totalPoints += 4; break;
              case Grade.B: totalPoints += 3; break;
              case Grade.C: totalPoints += 2; break;
              case Grade.D: totalPoints += 1; break;
              case Grade.F: totalPoints += 0; break;
          }
      }
      return totalPoints / gradedEnrollments.length;
  }
}

class Student {
  final String id; // Should not be changed
  String name; // Editable
  String email; // Editable
  String? phoneNumber;
  final List<Enrollment> enrollments = [];

  Student(this.id, this.name, this.email, {this.phoneNumber});

  double calculateGPA() {
    if (enrollments.where((e) => e.grade != null).isEmpty) return 0.0;
    
    double totalPoints = 0;
    int totalCredits = 0;

    for (var enrollment in enrollments) {
      if (enrollment.grade != null) {
        int points = 0;
        switch (enrollment.grade!) {
          case Grade.A: points = 4; break;
          case Grade.B: points = 3; break;
          case Grade.C: points = 2; break;
          case Grade.D: points = 1; break;
          case Grade.F: points = 0; break;
        }
        totalPoints += points * enrollment.course.creditHours;
        totalCredits += enrollment.course.creditHours;
      }
    }
    return totalCredits == 0 ? 0.0 : totalPoints / totalCredits;
  }
}

// -----------------------------------------------------------------
// HELPER & UTILITY FUNCTIONS
// -----------------------------------------------------------------
String getGradeDisplay(Grade? grade) {
    if (grade == null) return "Not Assigned";
    const String green = '\x1B[32m', yellow = '\x1B[33m', red = '\x1B[31m', reset = '\x1B[0m';
    switch (grade) {
        case Grade.A: case Grade.B: return "$green${grade.name}$reset";
        case Grade.C: case Grade.D: return "$yellow${grade.name}$reset";
        case Grade.F: return "$red${grade.name}$reset";
    }
}

// -----------------------------------------------------------------
// CORE FEATURE FUNCTIONS
// -----------------------------------------------------------------

// --- Student Management ---
void addStudent(List<Student> students) {
  print("\n--- Add New Student ---");
  stdout.write("Enter Student ID: ");
  String id = stdin.readLineSync()!;
  if (students.any((s) => s.id == id)) {
      print("Error: A student with this ID already exists.");
      return;
  }
  stdout.write("Enter Student Name: ");
  String name = stdin.readLineSync()!;
  stdout.write("Enter Student Email: ");
  String email = stdin.readLineSync()!;
  if (students.any((s) => s.email == email)) {
    print("Error: A student with this email already exists.");
    return;
  }
  stdout.write("Enter Student Phone Number (optional): ");
  String? phone = stdin.readLineSync();
  students.add(Student(id, name, email, phoneNumber: phone));
  print("Student '$name' added successfully!");
}

void editStudent(List<Student> students) {
  print("\n--- Edit Student Details ---");
  stdout.write("Enter the ID of the student to edit: ");
  String studentId = stdin.readLineSync()!;
  Student? student;
  try {
    student = students.firstWhere((s) => s.id == studentId);
  } catch (e) {
    print("Error: Student with ID '$studentId' not found.");
    return;
  }

  stdout.write("Enter new name (current: ${student.name}) or press Enter to skip: ");
  String newName = stdin.readLineSync()!;
  if (newName.isNotEmpty) student.name = newName;

  stdout.write("Enter new email (current: ${student.email}) or press Enter to skip: ");
  String newEmail = stdin.readLineSync()!;
  if (newEmail.isNotEmpty) {
    if (students.any((s) => s.email == newEmail && s.id != studentId)) {
      print("Error: This email is already in use by another student.");
    } else {
      student.email = newEmail;
    }
  }

  stdout.write("Enter new phone number (current: ${student.phoneNumber ?? 'N/A'}) or press Enter to skip: ");
  String newPhone = stdin.readLineSync()!;
  if (newPhone.isNotEmpty) student.phoneNumber = newPhone;

  print("Student details updated successfully!");
}

void deleteStudent(List<Student> students, List<Course> courses) {
    print("\n--- Delete Student ---");
    stdout.write("Enter the ID of the student to delete: ");
    String studentId = stdin.readLineSync()!;

    int initialCount = students.length;
    students.removeWhere((s) => s.id == studentId);
    
    if (students.length < initialCount) {
        for (var course in courses) {
            course.enrollments.removeWhere((e) => e.student.id == studentId);
        }
        print("Student with ID $studentId and all their enrollments have been deleted.");
    } else {
        print("Error: Student with ID $studentId not found.");
    }
}

// --- Course Management ---
void addCourse(List<Course> courses) {
  print("\n--- Add New Course ---");
  stdout.write("Enter Course Code: ");
  String code = stdin.readLineSync()!;
  if (courses.any((c) => c.courseCode == code)) {
      print("Error: A course with this code already exists.");
      return;
  }
  stdout.write("Enter Course Name: ");
  String name = stdin.readLineSync()!;
  int credits;
  try {
    stdout.write("Enter Credit Hours: ");
    credits = int.parse(stdin.readLineSync()!);
  } catch (e) {
    print("Invalid input. Credit hours must be a number.");
    return;
  }
  courses.add(Course(code, name, credits));
  print("Course '$name' added successfully!");
}

void editCourse(List<Course> courses) {
  print("\n--- Edit Course Details ---");
  stdout.write("Enter the code of the course to edit: ");
  String courseCode = stdin.readLineSync()!;
  Course? course;
  try {
    course = courses.firstWhere((c) => c.courseCode == courseCode);
  } catch (e) {
    print("Error: Course with code '$courseCode' not found.");
    return;
  }

  stdout.write("Enter new course name (current: ${course.courseName}) or press Enter to skip: ");
  String newName = stdin.readLineSync()!;
  if (newName.isNotEmpty) course.courseName = newName;

  stdout.write("Enter new credit hours (current: ${course.creditHours}) or press Enter to skip: ");
  String newCreditsStr = stdin.readLineSync()!;
  if (newCreditsStr.isNotEmpty) {
      try {
          course.creditHours = int.parse(newCreditsStr);
      } catch(e) {
          print("Invalid input. Credit hours must be a number.");
      }
  }
  print("Course details updated successfully!");
}

void deleteCourse(List<Course> courses, List<Student> students) {
    print("\n--- Delete Course ---");
    stdout.write("Enter the code of the course to delete: ");
    String courseCode = stdin.readLineSync()!;

    int initialCount = courses.length;
    courses.removeWhere((c) => c.courseCode == courseCode);

    if (courses.length < initialCount) {
        for (var student in students) {
            student.enrollments.removeWhere((e) => e.course.courseCode == courseCode);
        }
        print("Course with code $courseCode and all its enrollments have been deleted.");
    } else {
        print("Error: Course with code $courseCode not found.");
    }
}


// --- Enrollment & Grading ---
void enrollStudent(List<Student> students, List<Course> courses) {
  print("\n--- Enroll Student in Course ---");
  stdout.write("Enter Student ID to enroll: ");
  String studentId = stdin.readLineSync()!;
  Student? student;
  try {
    student = students.firstWhere((s) => s.id == studentId);
  } catch (e) {
    print("Error: Student with ID '$studentId' not found.");
    return;
  }

  stdout.write("Enter Course Code to enroll in: ");
  String courseCode = stdin.readLineSync()!;
  Course? course;
  try {
    course = courses.firstWhere((c) => c.courseCode == courseCode);
  } catch (e) {
    print("Error: Course with code '$courseCode' not found.");
    return;
  }

  if (student.enrollments.any((e) => e.course.courseCode == courseCode)) {
    print("Error: Student is already enrolled in this course.");
    return;
  }

  // **** THIS IS THE FIX ****
  // Create a single, shared enrollment record
  final enrollment = Enrollment(student, course);

  // Add a reference to this SAME record to both lists
  student.enrollments.add(enrollment);
  course.enrollments.add(enrollment);
  
  print("Student '${student.name}' enrolled in '${course.courseName}' successfully!");
}

void assignGrade(List<Student> students) {
    print("\n--- Assign Grade ---");
    stdout.write("Enter Student ID: ");
    String studentId = stdin.readLineSync()!;
    Student? student;
    try {
        student = students.firstWhere((s) => s.id == studentId);
    } catch (e) {
        print("Error: Student with ID '$studentId' not found.");
        return;
    }
    if (student.enrollments.isEmpty) {
        print("This student is not enrolled in any courses.");
        return;
    }
    print("Courses enrolled by ${student.name}:");
    for (var i = 0; i < student.enrollments.length; i++) {
        print("$i: ${student.enrollments[i].course.courseName}");
    }
    stdout.write("Enter course number to assign grade: ");
    int courseIndex;
    try {
        courseIndex = int.parse(stdin.readLineSync()!);
    } catch (e) {
        print("Invalid input. Please enter a valid number.");
        return;
    }
    if (courseIndex < 0 || courseIndex >= student.enrollments.length) {
        print("Invalid number. Please choose a number from the list.");
        return;
    }
    stdout.write("Enter Grade (A, B, C, D, F): ");
    String gradeInput = stdin.readLineSync()!.toUpperCase();
    Grade? newGrade;
    switch (gradeInput) {
        case 'A': newGrade = Grade.A; break;
        case 'B': newGrade = Grade.B; break;
        case 'C': newGrade = Grade.C; break;
        case 'D': newGrade = Grade.D; break;
        case 'F': newGrade = Grade.F; break;
        default:
            print("Invalid grade. Please enter A, B, C, D, or F.");
            return;
    }
    student.enrollments[courseIndex].grade = newGrade;
    print("Grade assigned successfully!");
}

// --- Reports and Analytics ---
void viewAll(List<Student> students, List<Course> courses) {
    print("\n--- All Students ---");
    if (students.isEmpty) {
        print("No students added yet.");
    } else {
        for (var student in students) {
            print("ID: ${student.id}, Name: ${student.name}, Email: ${student.email}, GPA: ${student.calculateGPA().toStringAsFixed(2)}");
            if (student.enrollments.isNotEmpty) {
                print("  Enrolled Courses:");
                for (var e in student.enrollments) {
                    print("    - ${e.course.courseName}, Grade: ${getGradeDisplay(e.grade)}");
                }
            }
        }
    }
    print("\n--- All Courses ---");
    if (courses.isEmpty) {
        print("No courses added yet.");
    } else {
        for (var course in courses) {
            print("Code: ${course.courseCode}, Name: ${course.courseName}, Credits: ${course.creditHours}");
        }
    }
}

void viewCourseStatistics(List<Course> courses) {
    print("\n--- Course Statistics ---");
    if (courses.isEmpty) {
        print("No courses added yet.");
        return;
    }
    stdout.write("Enter Course Code: ");
    String courseCode = stdin.readLineSync()!;
    Course? course;
    try {
        course = courses.firstWhere((c) => c.courseCode == courseCode);
    } catch (e) {
        print("Error: Course with code '$courseCode' not found.");
        return;
    }
    print("\nStatistics for ${course.courseName}:");
    print("Total students enrolled: ${course.enrollments.length}");
    print("Average grade for this course: ${course.calculateAverageGrade().toStringAsFixed(2)}");
    print("--- Roster ---");
    if (course.enrollments.isEmpty) {
        print("No students enrolled in this course.");
    } else {
        for (var e in course.enrollments) {
            print("  - ${e.student.name} (ID: ${e.student.id}), Grade: ${getGradeDisplay(e.grade)}");
        }
    }
}

void search(List<Student> students, List<Course> courses) {
    print("\n--- Search ---");
    stdout.write("Enter student name or course code to search: ");
    String query = stdin.readLineSync()!.toLowerCase();

    print("\n--- Search Results ---");
    bool found = false;

    var matchingStudents = students.where((s) => s.name.toLowerCase().contains(query)).toList();
    if (matchingStudents.isNotEmpty) {
        print("Matching Students:");
        matchingStudents.forEach((s) => print("  - ID: ${s.id}, Name: ${s.name}"));
        found = true;
    }

    var matchingCourses = courses.where((c) => c.courseCode.toLowerCase().contains(query) || c.courseName.toLowerCase().contains(query)).toList();
    if (matchingCourses.isNotEmpty) {
        print("Matching Courses:");
        matchingCourses.forEach((c) => print("  - Code: ${c.courseCode}, Name: ${c.courseName}"));
        found = true;
    }

    if (!found) {
        print("No students or courses found matching '$query'.");
    }
}

void viewAdvancedReports(List<Student> students) {
    if (students.isEmpty) {
        print("\nNo students to generate reports for.");
        return;
    }
    print("\n--- Advanced Reports ---");
    
    List<Student> sortedStudents = List.from(students);
    sortedStudents.sort((a, b) => b.calculateGPA().compareTo(a.calculateGPA()));

    print("\n--- Top Performing Students (by GPA) ---");
    for (var student in sortedStudents) {
        print("Name: ${student.name}, GPA: ${student.calculateGPA().toStringAsFixed(2)}");
    }
}

// -----------------------------------------------------------------
// THE MAIN FUNCTION THAT RUNS THE PROGRAM
// -----------------------------------------------------------------

void main() {
  final List<Student> students = [];
  final List<Course> courses = [];

  while (true) {
    print("\n========== Course Enrollment Management System ==========");
    print("--- Student Management ---");
    print("  1. Add Student");
    print("  2. Edit Student");
    print("  3. Delete Student");
    print("--- Course Management ---");
    print("  4. Add Course");
    print("  5. Edit Course");
    print("  6. Delete Course");
    print("--- Enrollment ---");
    print("  7. Enroll Student in Course");
    print("  8. Assign Grade");
    print("--- Reports & Analytics ---");
    print("  9. View All Data");
    print("  10. View Course Statistics & Roster");
    print("  11. Search for Student/Course");
    print("  12. View Top Students Report (Bonus)");
    print("---------------------------------------------------------");
    print("  13. Exit System");
    print("=========================================================");
    stdout.write("Enter your choice: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1': addStudent(students); break;
      case '2': editStudent(students); break;
      case '3': deleteStudent(students, courses); break;
      case '4': addCourse(courses); break;
      case '5': editCourse(courses); break;
      case '6': deleteCourse(courses, students); break;
      case '7': enrollStudent(students, courses); break;
      case '8': assignGrade(students); break;
      case '9': viewAll(students, courses); break;
      case '10': viewCourseStatistics(courses); break;
      case '11': search(students, courses); break;
      case '12': viewAdvancedReports(students); break;
      case '13': print("Exiting system. Goodbye!"); return;
      default: print("Invalid choice. Please try again.");
    }
  }
}