class CoursesController < ApplicationController
  def index
    @courses = Course.all
    @courses = @courses.where("title LIKE ?", "%#{params[:filter]}%") if params[:filter].present?
    @courses = @courses.order(params[:sort] || "title")
    page = params[:page].to_i > 0 ? params[:page].to_i : 1
    per_page = 5
    @courses = @courses.offset((page - 1) * per_page).limit(per_page)
  end
  def show
    @course = Course.find(params[:id])
  end
  def new
    @course = Course.new
  end
  def create
    @course = Course.new(course_params)
    if @course.save
      redirect_to @course
    else
      render :new, status: :unprocessable_entity
    end
  end
  def edit
    @course = Course.find(params[:id])
  end
  def update
    @course = Course.find(params[:id])
    if @course.update(course_params)
      redirect_to @course
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def destroy
    @course = Course.find(params[:id])
    @course.destroy
    redirect_to courses_path
  end
  private
  def course_params
    params.require(:course).permit(:title, :description)
  end
end
