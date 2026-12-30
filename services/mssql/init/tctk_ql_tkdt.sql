-- Tạo CSDL cho phần mềm TKDT (Tổng cục Thống kê). Chạy lại nhiều lần không sao.
IF DB_ID('tctk_ql_tkdt') IS NULL CREATE DATABASE tctk_ql_tkdt COLLATE Vietnamese_CI_AS;
IF DB_ID('tctk_ql_tkdt_test') IS NULL CREATE DATABASE tctk_ql_tkdt_test COLLATE Vietnamese_CI_AS;
GO
