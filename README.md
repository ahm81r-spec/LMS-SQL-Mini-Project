# dibiEdu LMS Database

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

## Entities

### Users

The `users` table stores students, instructors, and administrators.

- Primary key: `user_id`
- `email` is unique
- `role` is constrained to `student`, `instructor`, or `admin`

### Course Category

The `course_category` table stores the categories available for courses.

- Primary key: `category_id`
- `category_name` is unique

### Course

The `course` table stores courses, their prices and quotas, the category, and the instructor.

- Primary key: `course_id`
- Foreign key: `category_id` references `course_category.category_id`
- Foreign key: `instructor_id` references `users.user_id`
- `price` and `quota` cannot be negative

## Indexing


| Index | Column | Purpose |
|---|---|---|
| `idx_course_price` | `course.price` | Speeds up price range filters and price sorting |
| `idx_course_quota` | `course.quota` | Speeds up quota filtering |

## Setup

Run the [SQL script](query.sql)  with MySQL Client or a MySQL-compatible SQL tool like DBeaver

-   Create dibiedu_lms database
-   Create and Insert the data for each table
-   Run each case 
