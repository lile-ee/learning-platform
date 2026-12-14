# Course Platform

A simple Ruby on Rails application for managing courses and assignments.

## Tech Stack

- Ruby on Rails
- SQLite
- Minitest

## Setup

    bundle install
    rails db:migrate
    rails db:seed
    rails server -p 3000

Then open http://localhost:3000/courses in the browser.

## Routes

    root                  courses#index
    resources :courses do
      resources :assignments
    end

This generates nested routes such as /courses, /courses/new,
/courses/:course_id/assignments, and so on.

## Features

- Course CRUD: index, show, new, create, edit, update, destroy
- Assignment nested under Course (Course has_many :assignments)
- Title presence validation; invalid submission returns 422 Unprocessable Content
- Integration tests for course endpoints
- Search bar on course list page

## Models

- Course: has_many :assignments, dependent: :destroy; validates title presence.
- Assignment: belongs_to :course.

## Database

SQLite is used for local development. Prepare the database with:

    rails db:migrate
    rails db:seed

## Tests

    rails test

Expected result:

    3 runs, 4 assertions, 0 failures, 0 errors, 0 skips

## Screenshots

- Course list page (/courses)
- New course form (/courses/new)
- Validation error page (blank title submission returns 422)
- Test results terminal (rails test green)

## How to Run the Demo

1. Start the Rails server: rails server -p 3000
2. Visit http://localhost:3000/courses
3. Create a course with valid data, then check the list page
4. Submit a blank title to see the validation error
5. Edit and destroy a course
6. Run rails test to confirm all tests pass

## Deployment

This project is intended for local demonstration. For production use,
configure a production database and web server.
