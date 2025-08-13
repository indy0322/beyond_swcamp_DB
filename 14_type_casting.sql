-- type casting
-- 명시적 형변환

-- 1) 숫자 -> 숫자
SELECT 
       AVG(menu_price)
     ,  CAST(AVG(menu_price) AS UNSIGNED INTEGER) AS '가격 평균' -- cast(A as B) => A를 B타입으로 변경
     , CONVERT(AVG(menu_price), DOUBLE) AS '가격 평균2'  -- convert(A, B) => A를 B타입으로 변경
  FROM tbl_menu
 GROUP BY category_code;
 
DESC tbl_menu;

-- 2) 문자 -> 날짜
SELECT CAST('2025%07%23' AS DATE);
SELECT CAST('2025/07/23' AS DATE);
SELECT CAST('2025?07?23' AS DATE); -- 변하지 않고 특정된 값을 리터럴 값이라고 한다. '2025?07?23', '2025/07/23', '2025%07%23' 전부 리터럴 값이다.

-- 3) 숫자 -> 문자
SELECT CAST(1000 AS CHAR); -- 숫자 1000을 문자'1000'으로 바꿔줌 

SELECT CONCAT(CAST(1000 AS CHAR), '원'); 

-- 암시적 형변환
-- practice 계정의 employeedb로 확인
SELECT 
       *
  FROM employee
 WHERE emp_id = 200; -- 암시적으로 200을 '200'으로 바꿔줌.
 
DESC employee;

SELECT 1 + '2'; -- 1 + 2 => 3이된다.
SELECT 5 > '반가워';

-- '반가워'가 0이 되는 이유
-- true -> 1, false -> 0
-- '반가워' 문자열을 숫자로 바꿀 땐 0





  