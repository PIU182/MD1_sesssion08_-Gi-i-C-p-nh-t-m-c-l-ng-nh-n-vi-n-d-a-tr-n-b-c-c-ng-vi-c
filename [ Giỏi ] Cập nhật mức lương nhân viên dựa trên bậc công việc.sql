DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC(10, 2)
);

INSERT INTO employees (emp_name, job_level, salary) VALUES
    ('Nguyễn Văn A', 1, 10000000),
    ('Trần Thị B', 2, 12000000),
    ('Lê Văn C', 3, 15000000),
    ('Phạm Văn D', 1, 9000000);

CREATE OR REPLACE PROCEDURE adjust_salary(p_emp_id INT, OUT p_new_salary NUMERIC)
LANGUAGE plpgsql
AS $$
DECLARE
    v_job_level INT;
    v_salary NUMERIC;
BEGIN
    SELECT job_level, salary INTO v_job_level, v_salary
    FROM employees
    WHERE emp_id = p_emp_id;

    IF v_job_level = 1 THEN
        v_salary := v_salary * 1.05;
    ELSIF v_job_level = 2 THEN
        v_salary := v_salary * 1.10;
    ELSIF v_job_level = 3 THEN
        v_salary := v_salary * 1.15;
    ELSE
        RAISE EXCEPTION 'Bậc công việc không hợp lệ';
    END IF;

    UPDATE employees
    SET salary = v_salary
    WHERE emp_id = p_emp_id;

    p_new_salary := v_salary;
END;
$$;

DO $$
    DECLARE
        new_salary NUMERIC;
    BEGIN
        CALL adjust_salary(1, new_salary);
        RAISE NOTICE 'Luong moi cua nhan vien sau khi tang la: %', new_salary;
    END;
$$;

SELECT * FROM employees;