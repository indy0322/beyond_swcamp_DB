-- 부서가 없는 사원의 사번과 이름 조회
SELECT 
       emp_id
     , emp_name
	  , dept_code 
  FROM employee a
  LEFT JOIN department b ON (a.DEPT_CODE = b.DEPT_ID)
  WHERE a.dept_code IS NULL; 
      