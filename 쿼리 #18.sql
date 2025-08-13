CREATE OR REPLACE VIEW v_test
AS
SELECT
       menu_code
     , menu_name
  FROM tbl_menu;
  
SELECT * FROM v_test;

INSERT
  INTO v_test
(NULL, '메뉴');

DESC tbl_menu;menudb