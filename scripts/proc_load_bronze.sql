/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This procedure loads data into the 'bronze' schema from CSV files.
    It truncates each bronze table, loads it with BULK INSERT, and prints the
    load duration of each table and of the whole batch.
Parameters:
    None.
Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/

USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    DECLARE @start DATETIME, @batch_start DATETIME = GETDATE();

    BEGIN TRY
        PRINT '=== Loading Bronze Layer ===';

        PRINT '>> bronze.crm_cust_info';
        SET @start = GETDATE();
        TRUNCATE TABLE bronze.crm_cust_info;
        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\Rehman Computer\Desktop\Data Science\SQL\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        PRINT '   Seconds: ' + CAST(DATEDIFF(SECOND, @start, GETDATE()) AS NVARCHAR(10));

        PRINT '>> bronze.crm_prd_info';
        SET @start = GETDATE();
        TRUNCATE TABLE bronze.crm_prd_info;
        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\Rehman Computer\Desktop\Data Science\SQL\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        PRINT '   Seconds: ' + CAST(DATEDIFF(SECOND, @start, GETDATE()) AS NVARCHAR(10));

        PRINT '>> bronze.crm_sales_details';
        SET @start = GETDATE();
        TRUNCATE TABLE bronze.crm_sales_details;
        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\Rehman Computer\Desktop\Data Science\SQL\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        PRINT '   Seconds: ' + CAST(DATEDIFF(SECOND, @start, GETDATE()) AS NVARCHAR(10));

        PRINT '>> bronze.erp_cust_az12';
        SET @start = GETDATE();
        TRUNCATE TABLE bronze.erp_cust_az12;
        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\Rehman Computer\Desktop\Data Science\SQL\sql-data-warehouse-project\01_datasets\source_erp\CUST_AZ12.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        PRINT '   Seconds: ' + CAST(DATEDIFF(SECOND, @start, GETDATE()) AS NVARCHAR(10));

        PRINT '>> bronze.erp_loc_a101';
        SET @start = GETDATE();
        TRUNCATE TABLE bronze.erp_loc_a101;
        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\Rehman Computer\Desktop\Data Science\SQL\sql-data-warehouse-project\01_datasets\source_erp\LOC_A101.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        PRINT '   Seconds: ' + CAST(DATEDIFF(SECOND, @start, GETDATE()) AS NVARCHAR(10));

        PRINT '>> bronze.erp_px_cat_g1v2';
        SET @start = GETDATE();
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\Rehman Computer\Desktop\Data Science\SQL\sql-data-warehouse-project\01_datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        PRINT '   Seconds: ' + CAST(DATEDIFF(SECOND, @start, GETDATE()) AS NVARCHAR(10));

        PRINT '=== Done. Total seconds: ' + CAST(DATEDIFF(SECOND, @batch_start, GETDATE()) AS NVARCHAR(10));
    END TRY
    BEGIN CATCH
        PRINT 'ERROR: ' + ERROR_MESSAGE();
        PRINT 'Error number: ' + CAST(ERROR_NUMBER() AS NVARCHAR(10));
        THROW;
    END CATCH
END;
GO
