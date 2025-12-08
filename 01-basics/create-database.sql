------------------------------------------------------------
-- 1. Create database if it does not already exist
------------------------------------------------------------
 
 
 
 
 IF DB_ID('UsersDB') IS NULL
 BEGIN
	CREATE DATABASE UsersDB;
	PRINT 'Database UsersDB Created';
 END
 ELSE
 BEGIN
	PRINT 'Database UsersDB already exists';

 END
 GO

 ------------------------------------------------------------
-- 2. Switch context to UsersDB
------------------------------------------------------------
USE UsersDB;
GO