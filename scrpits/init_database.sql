/*
=====================================================
Create Database and Schemas
=====================================================
Script Purpose :
    This scripts creates a new databse names 'DataWarehouse' after checking if it already exists. 
    If the database exists, it is dropped and recreated. 
    Additionally, the script sets up three schemas within the database ; bronze, silver and gold.

Warning : 
  Running this script will drop the entire 'DataWarehouse' after checking if it already exists.
  All the data in the database will be permanently deleted. Proceed with caution and ensure you have proper backups before running this script.

USE master;
GO

--Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN	
	  ALTER DATABASE DataWarehouse SET SINGLE_UER WITH ROLLBACK IMMEDIATE;
	  DROP DATABASE DataWarehouse
END;
GO

--Create database 'Dataearehouse'
CREATE DATABASE DataWarehouse

USE DataWarehouse
GO

--Create Schemas (we have bronze, silver and gold layer, so creating schema for every layer)
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
-- GO-seperate batches when wirking with multiple SQL statements








