# 🎓 Course Enrollment Management System (CEMS)

**Course:** 📖 Mobile Programming
**Author:** 👨‍💻 Jerome Arsany Mansour Farah
**Student ID:** 2305093

---

## 🚀 Project Overview

This project is a comprehensive, console-based application designed to simulate a university's student and course registration system. Built entirely in Dart, it leverages Object-Oriented Programming (OOP) principles to manage students, courses, and their enrollments in a clean, robust, and efficient manner.

The system provides a full suite of administrative functions through an interactive command-line interface, including data creation, updates, deletion, and advanced reporting. It is built to be both user-friendly and resilient, with extensive error handling and input validation.

---

## 🛠️ Technical Specifications

*   **Language:** Dart
*   **Environment:** Console-based Application (runs in any standard terminal)
*   **Core Concepts:**
    *   Object-Oriented Programming (Classes, Encapsulation, Methods)
    *   Data Structures (Lists, Maps)
    *   Control Flow (Loops, Conditionals, Switch Statements)
    *   Null Safety and Error Handling (`try-catch`, `?`)
    *   Modular Functions for code reusability

---

## ▶️ How to Run the Application

To compile and run the program, please follow these simple steps:

1.  **Unzip the Submission File:** Extract the contents of the `.zip` file.
2.  **Open in VS Code:** Open the main project folder (`dart_application_1`) in Visual Studio Code.
3.  **Locate the Main File:** In the Explorer panel on the left, navigate to and open the main source code file: `bin/dart_application_1.dart`.
4.  **Execute the Program:** Press **`Ctrl+F5`** (or use the top menu: **Run > Run Without Debugging**).
5.  **Interact:** The application will start running in the **TERMINAL** panel at the bottom of VS Code. You can now interact with the system using the on-screen menu.

---

## ✅ Features Implemented

This project successfully implements all core and bonus features as specified in the assignment PDF.

### Core Requirements

*   ✅ **Full Student Management:** Complete CRUD (Create, Read, Update, Delete) operations for students. Includes robust validation to prevent duplicate IDs and emails.
*   ✅ **Full Course Management:** Complete CRUD operations for courses, with validation to prevent duplicate course codes.
*   ✅ **Advanced Enrollment System:** Allows for enrolling students in multiple courses, with built-in checks to prevent duplicate enrollments.
*   ✅ **Grading System:** Enables assigning and dynamically updating grades for any student in any enrolled course.
*   ✅ **Comprehensive Reports:**
    *   **View All Data:** A master report showing all students (with their calculated GPA) and all courses.
    *   **Course Statistics & Roster:** Detailed statistics for any course, including total student count, average grade, and a full student roster.
*   ✅ **Robust Input Validation:** All user inputs are validated to handle empty, invalid, or non-numeric entries gracefully, preventing application crashes.
*   ✅ **Search Functionality:** A powerful search tool to quickly find students by name or courses by their code or name.

### ⭐ Bonus Features

*   ⭐ **Enum-Based Grading:** A `Grade` enum is used for a type-safe and error-proof grading system, far superior to using simple strings.
*   ⭐ **Color-Coded Grade Outputs:** Grades in reports are visually enhanced with colors (Green for A/B, Yellow for C/D, Red for F) for immediate readability.
*   ⭐ **Advanced Sorting & Analytics:** A dedicated "Top Students Report" is available, which calculates and sorts all students by their GPA in descending order, instantly identifying top performers.