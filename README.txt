STUDENT INFORMATION:
Name: [Your Name]
Student ID: [Your ID]
Class: [Your Class]

COMPLETED EXERCISES:
[x] Exercise 5: Search
[x] Exercise 6: Validation
[x] Exercise 7: Sorting & Filtering
[X] Exercise 8: Pagination
[ ] Bonus 1: Export Excel

MVC COMPONENTS:
- Model: Student.java
- DAO: StudentDAO.java
- Controller: StudentController.java
- Views: student-list.jsp, student-form.jsp

FEATURES IMPLEMENTED:
- All CRUD operations
- Search functionality
- Server-side validation
- Sorting by columns
- Filter by major

KNOWN ISSUES:
Small typos -> misleading 
When I rewrite the SQL from ChatGPT suggestions, sometimes I forget a space like
"FROM students" + "WHERE ..." → becomes "FROM studentsWHERE..."

EXTRA FEATURES:
- Each student has only 1 distinct code (getStudentbyCode); if it's matched, it will show the error "already existing"

TIME SPENT: [Approximate hours]
