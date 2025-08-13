-- index
-- 사전(클러스터링, 고유인덱스) 또는 용어 검색(넌클러스터링, 비고유 인덱스)

DROP TABLE if exists phone;
CREATE TABLE if not exists phone(
	 phone_code INT PRIMARY KEY, -- primary key는 기본적으로 index가 있음.
	 phone_name VARCHAR(100) UNIQUE, -- primary key와 unique가 둘 다 있을 경우 primary key를 더 우선으로 한다.(unique도 인덱스가 있다.)
	 phone_price INTEGER 
);

INSERT 
  INTO phone
VALUES
(1, 'galaxyS24', 120000),
(2, 'iphone17pro', 143000),
(3, 'galaxyfold8', 173000);

SELECT * FROM phone;
SHOW INDEX FROM phone;
-- Cardinality(카디널리티): phone_code에 들어있는 값들이 중복되지 않는 갯수(종류)

-- 인덱스를 태워서(인덱스를 활용해서) 검색하면 속도가 빠르다.(logN 시간으로 속도가 빠름)
SELECT * FROM phone WHERE phone_code = 1;

SELECT * FROM phone WHERE phone_name = 'iphone17pro';

EXPLAIN SELECT * FROM phone WHERE phone_name = 'iphone17pro'; -- possioble_keys => phone_name  **possioble_keys는 사용가능한 index, key는 현재 사용하는 index
EXPLAIN SELECT * FROM phone WHERE phone_code = '1';  -- possioble_keys => PRIMARY

-- 일반 컬럼에 비고유 인덱스 추가(해당 칼럼의 값으로 별도의 공간을 마련해 정렬해둠) => 비고유 인덱스는 사용자가 의도적으로 만드는 인덱스이다.
CREATE INDEX idx_name ON phone(phone_name);
EXPLAIN SELECT * FROM phone WHERE phone_name = 'iphone17pro'; -- 비고유, UNIQUE index 둘 다 있을 경우 UNIQUE가 더 우세하다. 

-- where 조건에 따른 index 활용 확인
EXPLAIN SELECT * FROM phone WHERE phone_code = 1;
EXPLAIN SELECT * FROM phone WHERE phone_name = 'iphone17pro';
EXPLAIN SELECT * FROM phone WHERE phone_price = 1730000;

-- 인덱스는 필요한 곳에 달아야 한다.
-- 1) 조건으로 자주 활용할 컬럼(where절, having절, join에 사용할 컬럼들)
-- 2) '='을 사용하는 조건에 쓰는 컬럼일 수록 효율적
-- 3) 데이터가 자주 수정되지 않는 컬럼일수록 효율적
-- 4) 전체 데이터의 10% ~ 15% 정도 일수록 가장 효율적
-- 5) 복합속성일 경우(컬럼 두개 이상)는 카디널리티가 높은(중복이 적은) 컬럼을 먼저 사용

-- 인덱스의 단점
-- 1) 별도의 저장공간 필요
-- 2) 주기적으로 인덱스를 다시 업데이트 해야 한다.

-- 인덱스 최적화(업데이트)
OPTIMIZE TABLE phone;

-- 인덱스 삭제
DROP index idx_name ON phone;
SHOW INDEX FROM phone;

