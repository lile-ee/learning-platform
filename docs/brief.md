The project is a course management platform for an introductory machine learning course. Its users are teachers and students.
Core user stories:
- As a teacher, I can create and edit courses to publish learning materials.
- As a teacher, I can add assignments under a course so students can view homework.
Entities: `Course` and `Assignment`. One course contains many assignments; each assignment belongs to one course.
Frontend: Rails + Turbo (Hotwire). It uses server‑rendered HTML and supports partial updates, without a separate single‑page application. This stack is simple and matches the assignment needs.