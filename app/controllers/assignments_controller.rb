class AssignmentsController < ApplicationController
  before_action :set_course
  def index
    @assignments = @course.assignments
    @assignments = @assignments.where("title LIKE ?", "%#{params[:filter]}%") if params[:filter].present?
    @assignments = @assignments.order(params[:sort] || "due_date")
    page = params[:page].to_i > 0 ? params[:page].to_i : 1
    per_page = 5
    @assignments = @assignments.offset((page - 1) * per_page).limit(per_page)
  end
  def show
    @assignment = @course.assignments.find(params[:id])
  end
  def new
    @assignment = @course.assignments.new
  end
  def create
    @assignment = @course.assignments.new(assignment_params)
    if @assignment.save
      redirect_to [@course, @assignment]
    else
      render :new, status: :unprocessable_entity
    end
  end
  def edit
    @assignment = @course.assignments.find(params[:id])
  end
  def update
    @assignment = @course.assignments.find(params[:id])
    if @assignment.update(assignment_params)
      redirect_to [@course, @assignment]
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def destroy
    @assignment = @course.assignments.find(params[:id])
    @assignment.destroy
    redirect_to course_assignments_path(@course)
  end
  private
  def set_course
    @course = Course.find(params[:course_id])
  end
  def assignment_params
    params.require(:assignment).permit(:title, :due_date)
  end
end
