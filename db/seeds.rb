Course.create!(title: "Machine Learning Intro", description: "Basic ML course")
Course.create!(title: "Automata Theory", description: "Formal languages and automata")
Course.all.each do |course|
  course.assignments.create!(title: "Lab 1", due_date: 2.weeks.from_now)
  course.assignments.create!(title: "Report", due_date: 3.weeks.from_now)
end
