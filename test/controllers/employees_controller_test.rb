require "test_helper"

class EmployeesControllerTest < ActionDispatch::IntegrationTest
  test "should create employee" do
    assert_difference('Employee.count', 1) do
      post employees_url, params: { employee: { full_name: "Alice", job_title: "QA", country: "UK", salary: 40000 } }
    end

    assert_response :redirect
  end

  test "should show employee" do
    employee = Employee.create!(full_name: "Bob", job_title: "PM", country: "US", salary: 70000)
    get employee_url(employee)
    assert_response :success
  end

  test "should update employee" do
    employee = Employee.create!(full_name: "Carl", job_title: "Dev", country: "IN", salary: 30000)
    patch employee_url(employee), params: { employee: { job_title: "Senior Dev" } }
    assert_redirected_to employee_url(employee)
    employee.reload
    assert_equal "Senior Dev", employee.job_title
  end

  test "should destroy employee" do
    employee = Employee.create!(full_name: "Dan", job_title: "Ops", country: "CA", salary: 50000)
    assert_difference('Employee.count', -1) do
      delete employee_url(employee)
    end

    assert_redirected_to employees_url
  end
end
