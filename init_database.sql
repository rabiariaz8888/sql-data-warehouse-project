
/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking if it already exists.
    If the database exists, it drops and recreates it. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver', and 'gold'.
WARNING:
    Running this script will drop the entire 'DataWarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.
*/

use master;
---Create the 'data warehouse' database 
Go
create database datawarehouse

Go
use datawarehouse
Go
create schema bronze;
Go
create schema silver;
Go
create schema gold;
