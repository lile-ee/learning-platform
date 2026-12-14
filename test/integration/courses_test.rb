require "test_helper"
class CoursesTest < ActionDispatch::IntegrationTest
  test "GET /courses returns 200" do
    get "/courses"
    assert_response :success
  end
  test "POST /courses creates successfully" do
    post "/courses", params: { course: { title: "ML 101", description: "intro" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end
  test "POST /courses with invalid data returns 422" do
    post "/courses", params: { course: { title: "" } }
    assert_response :unprocessable_entity
  end
end
