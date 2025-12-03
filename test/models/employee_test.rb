require "test_helper"

class EmployeeTest < ActiveSupport::TestCase
  test "valid with all attributes" do
    e = Employee.new(full_name: "Jane Doe", job_title: "Developer", country: "USA", salary: 60000)
    assert e.valid?, "Employee with all attributes should be valid"
  end

  test "invalid without full_name" do
    e = Employee.new(job_title: "Dev", country: "USA", salary: 1000)
    assert_not e.valid?
    assert_includes e.errors[:full_name], "can't be blank"
  end

  test "invalid without job_title" do
    e = Employee.new(full_name: "A", country: "USA", salary: 1000)
    assert_not e.valid?
    assert_includes e.errors[:job_title], "can't be blank"
  end

  test "invalid without country" do
    e = Employee.new(full_name: "A", job_title: "Dev", salary: 1000)
    assert_not e.valid?
    assert_includes e.errors[:country], "can't be blank"
  end

  test "invalid without salary" do
    e = Employee.new(full_name: "A", job_title: "Dev", country: "USA")
    assert_not e.valid?
    assert_includes e.errors[:salary], "can't be blank"
  end
end
