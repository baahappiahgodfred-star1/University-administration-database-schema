# University Relational Database – Design & Query

## Objective

This project simulates a university information system using a normalized relational database.

## Database Entities

* Students
* Instructors
* Courses
* Enrollments

## Normalization

The schema follows Third Normal Form (3NF):

* Each table stores one entity.
* No repeating groups.
* Primary and foreign keys are used to maintain relationships.
* Non-key attributes depend only on the primary key.
## Database Schema

![Database Schema](schema.png)
## Constraints Used

* PRIMARY KEY
* FOREIGN KEY
* UNIQUE
* NOT NULL
* CHECK

## Sample Data

The database contains:

* 3 Students
* 3 Instructors
* 3 Courses
* 4 Enrollment Records

## Queries Implemented

1. Retrieve students enrolled in Database Systems.
2. List courses with instructor names.
3. Find students not enrolled in any course.
4. Update a student email address.
5. Delete a course by its ID.

## Technologies

* SQL
* Relational Database Design
* Normalization (3NF)

## Author

**Godfred APPIAH BAAH**
