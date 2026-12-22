## ERD and relationships

![dibiEdu lms erd made with dbdiagram.io](<erd.PNG>)

```text
Course Category (1) -------- (many) Course
Users/Instructors (1) ------- (many) Course
```

Cardinalities:

- One category has zero or many courses: `1:N`
- One instructor has zero or many courses: `1:N`
- Each course belongs to exactly one category and exactly one instructor
- The LMS is a three-table design; no student-course enrollment table is required

## Setup

Run the [SQL script](query.sql)  with MySQL Client or a MySQL-compatible SQL tool like DBeaver

-   Create dibiedu_lms database
-   Create and Insert the data for each table
-   Run each case 
