CREATE PROCEDURE sp_search_employees_advanced AS 
BEGIN
    DECLARE @search_name VARCHAR(50) = 'John';
    DECLARE @min_salary DECIMAL(10,2);
    DECLARE @max_salary DECIMAL(10,2);

    SET @min_salary = (SELECT MIN(salary) FROM employees);
    SET @max_salary = (SELECT MAX(salary) FROM employees);

    SELECT e.employee_id, e.first_name, e.last_name, d.department_name, j.job_title, e.salary
    FROM employees e
    INNER JOIN departments d ON e.department_id = d.department_id
    INNER JOIN jobs j ON e.job_id = j.job_id
    WHERE e.first_name LIKE '%' + @search_name + '%'
       OR e.last_name LIKE '%' + @search_name + '%';

    SELECT e.employee_id, e.first_name, e.last_name, e.salary
    FROM employees e
    WHERE e.salary BETWEEN @min_salary * 1.1 AND @max_salary * 0.9;

    DECLARE @it_manager_id INT;
    SET @it_manager_id = (SELECT employee_id FROM employees WHERE job_id = 1); -- Manager

    SELECT e.employee_id, e.first_name, e.last_name 
    FROM employees e 
    WHERE e.manager_id = @it_manager_id;
END;
