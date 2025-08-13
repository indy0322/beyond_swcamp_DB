-- functions
-- 1. 문자열 관련 함수
SELECT ASCII('a'), CHAR(97);

SELECT BIT_LENGTH('한글'), CHAR_LENGTH('한글'), LENGTH('한글');

SELECT CONCAT('nice', 'to', 'meet', 'you');
SELECT CONCAT_WS(' ', 'nice', 'to', 'meet', 'you!');
SELECT CONCAT(CAST(menu_price AS CHAR), '원') FROM tbl_menu;

SELECT 
       ELT(2,'축구','야구','농구')  -- 2번쨰 해당하는 문자를 보여줘
     , FIELD('축구', '야구', '농구', '축구')  --'축구'가 몇번쨰에 있는가? => 3번쨰
     , FIND_IN_SET('축구', '야구,농구,축구') -- '축구'가 콤마로 구분된 문자열에서 몇번쨰 항목에 있는지? (공백이 포함되어 있으면 공백까지 비교)
     , INSTR('축구농구야구', '농구')    -- '농구'라는 단어가 문자열 내에서 몇번쨰에서 시작하는지
     , LOCATE('야구', '축구농구야구');  -- '야구'가 문자열 내에서 몇번째에서 시작하는지
     

SELECT INSERT('나와라 피카츄!', 5, 3, '꼬부기'); -- '나와라 피카츄!'의 5번쨰 문자부터 3글자를 '꼬부기'로 대체한다

SELECT LEFT('Hello World!', 5), RIGHT('Nice Shot!',5);

SELECT LOWER('Hello World!'), UPPER('Hello World!');

SELECT LPAD('왼쪽', 10, '#'), RPAD('오른쪽', 10, '#'); --왼쪽10칸 중의 빈공간을 #으로 채운다. 오른쪽10칸 중의 빈공간을 #으로 채운다.

SELECT LTRIM('             왼쪽'), RTRIM('오른쪽          ');

SELECT TRIM('      MariaDB           ')
     , TRIM(BOTH '@' FROM '@@@@MariaDB@@@@')
     , TRIM(LEADING '@' FROM '@@@@MariaDB@@@@')   -- LTRIM과 동일
     , TRIM(TRAILING '@' FROM '@@@@MariaDB@@@@'); -- RTRIM과 동일
     
     
SELECT FORMAT(1234561234, 3); -- 3자리 마다 콤마

SELECT CONCAT('현재 잔액은 ', FORMAT(1234561234, 3), '입니다.');

SELECT BIN(65), OCT(65), HEX(59); -- 2진수, 8진수, 16진수

SELECT repeat('재미져', 5);

SELECT REVERSE('happiness');

SELECT REPLACE('마리아DB', '마리아', 'Maria');

SELECT SUBSTRING('열심히 db공부를 해 봅시다!', 5, 4)
     , SUBSTRING('열심히 db공부를 해 봅시다!', 11);
     
     
-- 2. 숫자 관련 함수
SELECT ABS(-123);

SELECT CEILING(1234.56), FLOOR(1234.56), ROUND(1234.56);

SELECT CONV('A', 16, 10), CONV('A', 16, 2);

SELECT MOD(10, 3), 10 % 3;

SELECT POW(3, 2), SQRT(81);

SELECT FLOOR(RAND() * 4 + 5), FLOOR(RAND() * 4) + 5;  -- RAND() => 0.00000... ~ 0.999999... (생성할 난수의 갯수를 곱하고 시작값 만큼을 더한다.) => FLOOR(RAND() * 4 + 5)는 난수 5부터 8까지의 난수를 생성한다.

SELECT SIGN(10.1), SIGN(0), SIGN(-1.1);

SELECT TRUNCATE(12345.12345, 2), TRUNCATE(1234.12345, -2); -- 2는 소수점 2까지 나타낸다. -2 는 정수부분 10의 자리까지는 버리겠다.

-- 3. 날짜 및 시간 관련 함수
SELECT ADDDATE('2020-02-01', INTERVAL 28 DAY), ADDDATE('2020-02-01', 28);
SELECT SUBDATE('2020-02-01', INTERVAL 1 DAY), SUBDATE('2020-02-01', 1);

SELECT ADDTIME('2020-02-21 12:02:00', '1:0:10')
     , SUBTIME('2020-02-21 12:02:00', '1:0:10');
     
SELECT CURDATE(), CURTIME(), NOW(), SYSDATE();

SELECT YEAR(CURDATE()), MONTH(CURDATE()), DAY(CURDATE());
SELECT HOUR(CURTIME()), MINUTE(CURTIME()), SECOND(CURTIME()), MICROSECOND(CURTIME(6)); -- MICROSECOND(CURTIME(6)) 현재시간의 마이크로 세컨드 6자리 까지 나온다.