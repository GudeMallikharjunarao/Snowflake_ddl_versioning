create or replace transient database SALES_DEV;

create or replace transient schema BRONZE;

create or replace TRANSIENT TABLE COUNTRY_MASTER (
	COUNTRY_CODE VARCHAR(10) COMMENT 'ISO country code identifier',
	COUNTRY_NAME VARCHAR(100) COMMENT 'Full descriptive name of the country',
	REGION_CODE VARCHAR(10) COMMENT 'Foreign key reference to the region master',
	CURRENCY_CODE VARCHAR(10) COMMENT 'Foreign key reference to the currency master',
	TAX_CODE VARCHAR(20) COMMENT 'Foreign key reference to the tax master',
	PRIMARY_LANGUAGE VARCHAR(50) COMMENT 'Primary spoken language in the country',
	TIMEZONE VARCHAR(50) COMMENT 'Default timezone identifier for the country',
	ECOMMERCE_SUPPORTED VARCHAR(1) COMMENT 'Flag indicating if ecommerce operations are supported (Y/N)',
	RETAIL_STORE_SUPPORTED VARCHAR(1) COMMENT 'Flag indicating if retail store operations are supported (Y/N)',
	MARKET_TIER VARCHAR(20) COMMENT 'Market classification tier (e.g., Tier1, Tier2)',
	POPULATION_MILLIONS NUMBER(10,2) COMMENT 'Country population in millions',
	GDP_USD_BILLIONS NUMBER(12,2) COMMENT 'Country GDP in USD billions',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if country record is currently active (Y/N)',
	EFFECTIVE_START_DATE DATE COMMENT 'Date from which this country record is effective',
	EFFECTIVE_END_DATE DATE COMMENT 'Date until which this country record is effective',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Timestamp when the record was created in source system',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Name of the originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw country master data from initial load'
;
create or replace TRANSIENT TABLE CURRENCY_MASTER (
	CURRENCY_CODE VARCHAR(10) COMMENT 'ISO currency code identifier',
	CURRENCY_NAME VARCHAR(100) COMMENT 'Full descriptive name of the currency',
	CURRENCY_SYMBOL VARCHAR(10) COMMENT 'Symbol used to represent the currency',
	MINOR_UNIT NUMBER(1,0) COMMENT 'Number of decimal places for the currency',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if currency is currently active (Y/N)',
	EFFECTIVE_START_DATE DATE COMMENT 'Date from which this currency record is effective',
	EFFECTIVE_END_DATE DATE COMMENT 'Date until which this currency record is effective',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Timestamp when the record was created in source system',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Name of the originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw currency master data from initial load'
;
create or replace TRANSIENT TABLE CUSTOMER_MASTER (
	CUSTOMER_ID VARCHAR(50) COMMENT 'Unique identifier for the customer',
	CUSTOMER_NUMBER VARCHAR(20) COMMENT 'Business customer number',
	FIRST_NAME VARCHAR(100) COMMENT 'Customer first name',
	LAST_NAME VARCHAR(100) COMMENT 'Customer last name',
	FULL_NAME VARCHAR(200) COMMENT 'Customer full name',
	GENDER VARCHAR(20) COMMENT 'Customer gender',
	DATE_OF_BIRTH DATE COMMENT 'Customer date of birth',
	EMAIL VARCHAR(200) COMMENT 'Customer email address',
	PHONE_NUMBER VARCHAR(50) COMMENT 'Customer phone number',
	STREET_ADDRESS VARCHAR(300) COMMENT 'Customer street address',
	CITY VARCHAR(100) COMMENT 'Customer city',
	STATE_PROVINCE VARCHAR(100) COMMENT 'Customer state or province',
	POSTAL_CODE VARCHAR(20) COMMENT 'Customer postal code',
	COUNTRY_CODE VARCHAR(10) COMMENT 'Country code reference',
	COUNTRY_NAME VARCHAR(100) COMMENT 'Country name',
	REGION VARCHAR(20) COMMENT 'Geographic region code',
	PREFERRED_LANGUAGE VARCHAR(50) COMMENT 'Customer preferred language',
	CUSTOMER_SEGMENT VARCHAR(50) COMMENT 'Customer business segment',
	LOYALTY_TIER VARCHAR(20) COMMENT 'Customer loyalty program tier',
	REGISTRATION_DATE DATE COMMENT 'Date customer registered',
	IS_ACTIVE VARCHAR(10) COMMENT 'Flag indicating if customer is active',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Originating source system',
	RECORD_SOURCE VARCHAR(50) COMMENT 'Record source identifier',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp in source',
	UPDATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record last update timestamp',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw customer master data'
;
create or replace TRANSIENT TABLE PRODUCT_CATEGORY_MASTER (
	CATEGORY_CODE VARCHAR(20) COMMENT 'Unique product category code',
	CATEGORY_NAME VARCHAR(100) COMMENT 'Descriptive name of the product category',
	REPORTING_SEGMENT VARCHAR(50) COMMENT 'Segment used for financial reporting',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if category is active (Y/N)',
	EFFECTIVE_START_DATE DATE COMMENT 'Date from which category is effective',
	EFFECTIVE_END_DATE DATE COMMENT 'Date until which category is effective',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp in source',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw product category hierarchy data'
;
create or replace TRANSIENT TABLE PRODUCT_COUNTRY_AVAILABILITY (
	SKU_CODE VARCHAR(50) COMMENT 'SKU code reference',
	COUNTRY_CODE VARCHAR(10) COMMENT 'Country code where SKU is available',
	LOCAL_LAUNCH_DATE DATE COMMENT 'Local launch date in the country',
	LOCAL_DISCONTINUE_DATE DATE COMMENT 'Local discontinuation date',
	IS_AVAILABLE VARCHAR(1) COMMENT 'Flag indicating if SKU is available (Y/N)',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp in source',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing product availability by country'
;
create or replace TRANSIENT TABLE PRODUCT_FAMILY_MASTER (
	FAMILY_CODE VARCHAR(20) COMMENT 'Unique product family code',
	FAMILY_NAME VARCHAR(100) COMMENT 'Descriptive name of the product family',
	CATEGORY_CODE VARCHAR(20) COMMENT 'Parent category code reference',
	LAUNCH_YEAR NUMBER(4,0) COMMENT 'Year the product family was launched',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if family is active (Y/N)',
	LIFECYCLE_STATUS VARCHAR(20) COMMENT 'Current lifecycle status (ACTIVE/DISCONTINUED)',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp in source',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw product family data'
;
create or replace TRANSIENT TABLE PRODUCT_MODEL_MASTER (
	MODEL_CODE VARCHAR(30) COMMENT 'Unique product model code',
	MODEL_NAME VARCHAR(100) COMMENT 'Descriptive name of the product model',
	FAMILY_CODE VARCHAR(20) COMMENT 'Parent family code reference',
	LAUNCH_DATE DATE COMMENT 'Model launch date',
	DISCONTINUE_DATE DATE COMMENT 'Model discontinuation date',
	LIFECYCLE_STATUS VARCHAR(20) COMMENT 'Current lifecycle status',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if model is active (Y/N)',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp in source',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw product model data'
;
create or replace TRANSIENT TABLE PRODUCT_SKU_MASTER (
	SKU_CODE VARCHAR(50) COMMENT 'Unique stock keeping unit code',
	MODEL_CODE VARCHAR(30) COMMENT 'Parent model code reference',
	VARIANT VARCHAR(50) COMMENT 'SKU variant description (e.g., 128GB-Black)',
	PRICE_TIER VARCHAR(20) COMMENT 'Pricing tier classification',
	GLOBAL_LAUNCH_DATE DATE COMMENT 'Global launch date for the SKU',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if SKU is active (Y/N)',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp in source',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw product SKU variant data'
;
create or replace TRANSIENT TABLE REGION_MASTER (
	REGION_CODE VARCHAR(10) COMMENT 'Unique identifier code for the geographic region',
	REGION_NAME VARCHAR(100) COMMENT 'Descriptive name of the geographic region',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if region is currently active (Y/N)',
	EFFECTIVE_START_DATE DATE COMMENT 'Date from which this region record is effective',
	EFFECTIVE_END_DATE DATE COMMENT 'Date until which this region record is effective',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Timestamp when the record was created in source system',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Name of the originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw region master data from initial load'
;
create or replace TRANSIENT TABLE SALES_HEADER (
	TRANSACTION_ID VARCHAR(50) COMMENT 'Unique transaction identifier (UUID)',
	TRANSACTION_NUMBER VARCHAR(20) COMMENT 'Business transaction number',
	TRANSACTION_TIMESTAMP TIMESTAMP_NTZ(9) COMMENT 'Timestamp when transaction occurred',
	CUSTOMER_ID VARCHAR(50) COMMENT 'Customer identifier reference',
	STORE_ID VARCHAR(20) COMMENT 'Store identifier where transaction occurred',
	CHANNEL_ID VARCHAR(20) COMMENT 'Sales channel identifier (POS/ONLINE)',
	PAYMENT_METHOD VARCHAR(50) COMMENT 'Payment method used',
	CURRENCY VARCHAR(10) COMMENT 'Transaction currency code',
	GROSS_AMOUNT NUMBER(12,2) COMMENT 'Gross transaction amount before discounts',
	TOTAL_DISCOUNT NUMBER(12,2) COMMENT 'Total discount applied',
	TOTAL_TAX NUMBER(12,2) COMMENT 'Total tax amount',
	NET_TOTAL NUMBER(12,2) COMMENT 'Net total after discount and tax',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw sales transaction headers'
;
create or replace TRANSIENT TABLE SALES_ITEM (
	TRANSACTION_LINE_ID VARCHAR(30) COMMENT 'Unique transaction line item identifier',
	TRANSACTION_ID VARCHAR(50) COMMENT 'Parent transaction identifier reference',
	SKU_CODE VARCHAR(50) COMMENT 'Product SKU code sold',
	QUANTITY NUMBER(10,0) COMMENT 'Quantity of items sold',
	UNIT_PRICE NUMBER(12,2) COMMENT 'Unit price of the item',
	DISCOUNT_AMOUNT NUMBER(12,2) COMMENT 'Discount amount applied to line',
	TAX_AMOUNT NUMBER(12,2) COMMENT 'Tax amount for the line item',
	LINE_TOTAL NUMBER(12,2) COMMENT 'Total amount for the line item',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw sales transaction line items'
;
create or replace TRANSIENT TABLE STORE_MASTER (
	STORE_CODE VARCHAR(20) COMMENT 'Unique store identifier code',
	STORE_NAME VARCHAR(200) COMMENT 'Store display name',
	COUNTRY_CODE VARCHAR(10) COMMENT 'Country code where store is located',
	REGION_CODE VARCHAR(10) COMMENT 'Region code reference',
	TAX_JURISDICTION_CODE VARCHAR(20) COMMENT 'Tax jurisdiction applicable to the store',
	FORMAT_CODE VARCHAR(20) COMMENT 'Store format type (MALL/FLAGSHIP/etc)',
	CITY VARCHAR(100) COMMENT 'City where store is located',
	STATE_CODE VARCHAR(10) COMMENT 'State or province code',
	POSTAL_CODE VARCHAR(20) COMMENT 'Store postal code',
	ADDRESS_LINE1 VARCHAR(300) COMMENT 'Store street address',
	LATITUDE NUMBER(10,6) COMMENT 'Store geographic latitude',
	LONGITUDE NUMBER(10,6) COMMENT 'Store geographic longitude',
	STORE_OPEN_DATE DATE COMMENT 'Date when store opened',
	STORE_CLOSE_DATE DATE COMMENT 'Date when store closed (if applicable)',
	LIFECYCLE_STATUS VARCHAR(20) COMMENT 'Store lifecycle status',
	FLOOR_AREA_SQFT NUMBER(10,0) COMMENT 'Store floor area in square feet',
	ANNUAL_RENT_USD NUMBER(12,2) COMMENT 'Annual rent in USD',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if store is active (Y/N)',
	EFFECTIVE_START_DATE DATE COMMENT 'Record effective start date',
	EFFECTIVE_END_DATE DATE COMMENT 'Record effective end date',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Record creation timestamp in source',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw retail store master data'
;
create or replace TRANSIENT TABLE TAX_MASTER (
	TAX_CODE VARCHAR(20) COMMENT 'Unique identifier code for the tax configuration',
	TAX_TYPE VARCHAR(20) COMMENT 'Type classification of the tax (e.g., VAT, GST, SALES_TAX)',
	TAX_RATE NUMBER(5,4) COMMENT 'Decimal tax rate applied to transactions',
	TAX_INCLUSIVE_FLAG VARCHAR(1) COMMENT 'Indicates if tax is included in price (Y/N)',
	EFFECTIVE_START_DATE DATE COMMENT 'Date from which this tax rate is effective',
	EFFECTIVE_END_DATE DATE COMMENT 'Date until which this tax rate is effective',
	IS_ACTIVE VARCHAR(1) COMMENT 'Flag indicating if tax configuration is currently active (Y/N)',
	CREATED_AT TIMESTAMP_NTZ(9) COMMENT 'Timestamp when the record was created in source system',
	SOURCE_SYSTEM VARCHAR(50) COMMENT 'Name of the originating source system',
	__FILE_NAME VARCHAR(500) COMMENT 'Source file name from stage metadata',
	__ROW_NUMBER NUMBER(38,0) COMMENT 'Row number within the source file',
	__LOAD_TS TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP() COMMENT 'Timestamp when record was loaded into Snowflake'
)COMMENT='Bronze layer table storing raw tax master data from initial load'
;
create or replace task TASK_LOAD_COUNTRY_DOMAIN
	warehouse=COMPUTE_WH
	after SALES_DEV.BRONZE.TASK_ROOT_LOAD_BRONZE
	as BEGIN COPY INTO SALES_DEV.BRONZE.REGION_MASTER (REGION_CODE, REGION_NAME, IS_ACTIVE, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/country_master/region_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.CURRENCY_MASTER (CURRENCY_CODE, CURRENCY_NAME, CURRENCY_SYMBOL, MINOR_UNIT, IS_ACTIVE, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/country_master/currency_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.TAX_MASTER (TAX_CODE, TAX_TYPE, TAX_RATE, TAX_INCLUSIVE_FLAG, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE, IS_ACTIVE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/country_master/tax_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.COUNTRY_MASTER (COUNTRY_CODE, COUNTRY_NAME, REGION_CODE, CURRENCY_CODE, TAX_CODE, PRIMARY_LANGUAGE, TIMEZONE, ECOMMERCE_SUPPORTED, RETAIL_STORE_SUPPORTED, MARKET_TIER, POPULATION_MILLIONS, GDP_USD_BILLIONS, IS_ACTIVE, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/country_master/country_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; END;
create or replace task TASK_LOAD_CUSTOMER_DOMAIN
	warehouse=COMPUTE_WH
	after SALES_DEV.BRONZE.TASK_ROOT_LOAD_BRONZE
	as COPY INTO SALES_DEV.BRONZE.CUSTOMER_MASTER (CUSTOMER_ID, CUSTOMER_NUMBER, FIRST_NAME, LAST_NAME, FULL_NAME, GENDER, DATE_OF_BIRTH, EMAIL, PHONE_NUMBER, STREET_ADDRESS, CITY, STATE_PROVINCE, POSTAL_CODE, COUNTRY_CODE, COUNTRY_NAME, REGION, PREFERRED_LANGUAGE, CUSTOMER_SEGMENT, LOYALTY_TIER, REGISTRATION_DATE, IS_ACTIVE, SOURCE_SYSTEM, RECORD_SOURCE, CREATED_AT, UPDATED_AT, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22, $23, $24, $25, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/customer_master/customer_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE;
create or replace task TASK_LOAD_PRODUCT_DOMAIN
	warehouse=COMPUTE_WH
	after SALES_DEV.BRONZE.TASK_ROOT_LOAD_BRONZE
	as BEGIN COPY INTO SALES_DEV.BRONZE.PRODUCT_CATEGORY_MASTER (CATEGORY_CODE, CATEGORY_NAME, REPORTING_SEGMENT, IS_ACTIVE, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/product_master/product_category_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.PRODUCT_FAMILY_MASTER (FAMILY_CODE, FAMILY_NAME, CATEGORY_CODE, LAUNCH_YEAR, IS_ACTIVE, LIFECYCLE_STATUS, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/product_master/product_family_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.PRODUCT_MODEL_MASTER (MODEL_CODE, MODEL_NAME, FAMILY_CODE, LAUNCH_DATE, DISCONTINUE_DATE, LIFECYCLE_STATUS, IS_ACTIVE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/product_master/product_model_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.PRODUCT_SKU_MASTER (SKU_CODE, MODEL_CODE, VARIANT, PRICE_TIER, GLOBAL_LAUNCH_DATE, IS_ACTIVE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/product_master/product_sku_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.PRODUCT_COUNTRY_AVAILABILITY (SKU_CODE, COUNTRY_CODE, LOCAL_LAUNCH_DATE, LOCAL_DISCONTINUE_DATE, IS_AVAILABLE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/product_master/product_country_availability.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; END;
create or replace task TASK_LOAD_SALES_DOMAIN
	warehouse=COMPUTE_WH
	after SALES_DEV.BRONZE.TASK_ROOT_LOAD_BRONZE
	as BEGIN COPY INTO SALES_DEV.BRONZE.STORE_MASTER (STORE_CODE, STORE_NAME, COUNTRY_CODE, REGION_CODE, TAX_JURISDICTION_CODE, FORMAT_CODE, CITY, STATE_CODE, POSTAL_CODE, ADDRESS_LINE1, LATITUDE, LONGITUDE, STORE_OPEN_DATE, STORE_CLOSE_DATE, LIFECYCLE_STATUS, FLOOR_AREA_SQFT, ANNUAL_RENT_USD, IS_ACTIVE, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE, CREATED_AT, SOURCE_SYSTEM, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/store_master/store_master.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.SALES_HEADER (TRANSACTION_ID, TRANSACTION_NUMBER, TRANSACTION_TIMESTAMP, CUSTOMER_ID, STORE_ID, CHANNEL_ID, PAYMENT_METHOD, CURRENCY, GROSS_AMOUNT, TOTAL_DISCOUNT, TOTAL_TAX, NET_TOTAL, CREATED_AT, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/sales_tx/sales_header.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; COPY INTO SALES_DEV.BRONZE.SALES_ITEM (TRANSACTION_LINE_ID, TRANSACTION_ID, SKU_CODE, QUANTITY, UNIT_PRICE, DISCOUNT_AMOUNT, TAX_AMOUNT, LINE_TOTAL, CREATED_AT, __FILE_NAME, __ROW_NUMBER, __LOAD_TS) FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, METADATA$FILENAME, METADATA$FILE_ROW_NUMBER, CURRENT_TIMESTAMP() FROM @SALES_DEV.BRONZE.STG_INITIAL_LOAD/initial_load/sales_tx/sales_item.csv) FILE_FORMAT = (FORMAT_NAME = 'SALES_DEV.COMMON.CSV_FORMAT') FORCE = FALSE; END;
create or replace task TASK_ROOT_LOAD_BRONZE
	warehouse=COMPUTE_WH
	schedule='360 MINUTE'
	COMMENT='Root task orchestrating bronze layer data loading from internal stage'
	as SELECT 1;
create or replace transient schema COMMON;

CREATE OR REPLACE FILE FORMAT CSV_FORMAT
	SKIP_HEADER = 1
	TRIM_SPACE = TRUE
	FIELD_OPTIONALLY_ENCLOSED_BY = '\"'
	NULL_IF = ('', 'NULL', 'null')
COMMENT='Standard CSV file format with header skip for data ingestion'
;
create or replace transient schema GOLD;

create or replace transient dynamic table BRIDGE_PRODUCT_COUNTRY(
	PRODUCT_COUNTRY_KEY COMMENT 'Hash-based surrogate key for the SKU-country mapping',
	SKU_CODE COMMENT 'Product SKU code - joins to DIM_PRODUCT',
	COUNTRY_CODE COMMENT 'Country code - joins to DIM_COUNTRY',
	LOCAL_LAUNCH_DATE COMMENT 'Local market launch date for the SKU',
	LOCAL_DISCONTINUE_DATE COMMENT 'Local market discontinuation date',
	IS_AVAILABLE COMMENT 'Product currently available in country (Y/N)',
	__SOURCE_LOAD_TS COMMENT 'Source bronze layer load timestamp for lineage'
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Bridge table mapping product SKUs to country availability. Use to filter products by country or analyze geographic product distribution.'
 as
SELECT
    SHA2(CONCAT(
        COALESCE(pca.SKU_CODE, ''),
        COALESCE(pca.COUNTRY_CODE, ''),
        COALESCE(TO_VARCHAR(pca.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS PRODUCT_COUNTRY_KEY,
    pca.SKU_CODE,
    pca.COUNTRY_CODE,
    pca.LOCAL_LAUNCH_DATE,
    pca.LOCAL_DISCONTINUE_DATE,
    pca.IS_AVAILABLE,
    pca.__LOAD_TS AS __SOURCE_LOAD_TS
FROM SALES_DEV.SILVER.PRODUCT_COUNTRY_AVAILABILITY pca
WHERE pca.__IS_VALID = TRUE;
create or replace transient dynamic table DIM_COUNTRY(
	COUNTRY_DIM_KEY COMMENT 'Hash-based surrogate key (SHA256) for fact table joins',
	COUNTRY_CODE COMMENT 'ISO country code - business key',
	COUNTRY_NAME COMMENT 'Full country name for display',
	PRIMARY_LANGUAGE COMMENT 'Primary spoken language',
	TIMEZONE COMMENT 'Primary timezone identifier',
	MARKET_TIER COMMENT 'Market classification tier for business segmentation',
	ECOMMERCE_SUPPORTED COMMENT 'E-commerce operations enabled flag',
	RETAIL_STORE_SUPPORTED COMMENT 'Physical retail store operations flag',
	REGION_CODE COMMENT 'Geographic region code',
	REGION_NAME COMMENT 'Geographic region name for grouping',
	CURRENCY_CODE COMMENT 'ISO currency code',
	CURRENCY_NAME COMMENT 'Full currency name',
	CURRENCY_SYMBOL COMMENT 'Currency display symbol',
	TAX_CODE COMMENT 'Tax configuration code',
	TAX_TYPE COMMENT 'Type of tax (VAT/GST/SALES_TAX)',
	TAX_RATE COMMENT 'Tax rate as decimal for calculations',
	TAX_INCLUSIVE_FLAG COMMENT 'Prices include tax flag',
	EFFECTIVE_START_TS COMMENT 'SCD2 record effective start timestamp',
	EFFECTIVE_END_TS COMMENT 'SCD2 record effective end timestamp',
	IS_CURRENT COMMENT 'SCD2 current record indicator',
	__SOURCE_LOAD_TS COMMENT 'Source bronze layer load timestamp for lineage'
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Country dimension combining region, country, currency and tax attributes for geographic analysis'
 as
SELECT
    SHA2(CONCAT(
        COALESCE(c.COUNTRY_CODE, ''),
        COALESCE(TO_VARCHAR(c.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS COUNTRY_DIM_KEY,
    c.COUNTRY_CODE AS COUNTRY_CODE,
    c.COUNTRY_NAME AS COUNTRY_NAME,
    c.PRIMARY_LANGUAGE AS PRIMARY_LANGUAGE,
    c.TIMEZONE AS TIMEZONE,
    c.MARKET_TIER AS MARKET_TIER,
    c.ECOMMERCE_SUPPORTED AS ECOMMERCE_SUPPORTED,
    c.RETAIL_STORE_SUPPORTED AS RETAIL_STORE_SUPPORTED,
    r.REGION_CODE AS REGION_CODE,
    r.REGION_NAME AS REGION_NAME,
    cu.CURRENCY_CODE AS CURRENCY_CODE,
    cu.CURRENCY_NAME AS CURRENCY_NAME,
    cu.CURRENCY_SYMBOL AS CURRENCY_SYMBOL,
    t.TAX_CODE AS TAX_CODE,
    t.TAX_TYPE AS TAX_TYPE,
    t.TAX_RATE AS TAX_RATE,
    t.TAX_INCLUSIVE_FLAG AS TAX_INCLUSIVE_FLAG,
    c.__LOAD_TS AS EFFECTIVE_START_TS,
    CAST('9999-12-31 23:59:59' AS TIMESTAMP_NTZ) AS EFFECTIVE_END_TS,
    TRUE AS IS_CURRENT,
    c.__LOAD_TS AS __SOURCE_LOAD_TS
FROM SALES_DEV.SILVER.COUNTRY_MASTER c
LEFT JOIN SALES_DEV.SILVER.REGION_MASTER r
    ON c.REGION_CODE = r.REGION_CODE AND r.__IS_VALID = TRUE
LEFT JOIN SALES_DEV.SILVER.CURRENCY_MASTER cu
    ON c.CURRENCY_CODE = cu.CURRENCY_CODE AND cu.__IS_VALID = TRUE
LEFT JOIN SALES_DEV.SILVER.TAX_MASTER t
    ON c.TAX_CODE = t.TAX_CODE AND t.__IS_VALID = TRUE
WHERE c.__IS_VALID = TRUE;
create or replace transient dynamic table DIM_CUSTOMER(
	CUSTOMER_DIM_KEY COMMENT 'Hash-based surrogate key (SHA256) for fact table joins',
	CUSTOMER_ID COMMENT 'Unique customer identifier (UUID) - business key',
	CUSTOMER_NUMBER COMMENT 'Business customer number for display',
	FIRST_NAME COMMENT 'Customer first name',
	LAST_NAME COMMENT 'Customer last name',
	FULL_NAME COMMENT 'Customer full display name',
	GENDER COMMENT 'Customer gender for demographic analysis',
	DATE_OF_BIRTH COMMENT 'Customer date of birth for age-based segmentation',
	EMAIL COMMENT 'Customer email address for contact',
	PHONE_NUMBER COMMENT 'Customer phone number',
	STREET_ADDRESS COMMENT 'Customer street address',
	CITY COMMENT 'Customer city',
	STATE_PROVINCE COMMENT 'Customer state or province',
	POSTAL_CODE COMMENT 'Customer postal/zip code',
	COUNTRY_CODE COMMENT 'Country code - joins to DIM_COUNTRY',
	COUNTRY_NAME COMMENT 'Customer country name',
	REGION COMMENT 'Geographic region for regional analysis',
	PREFERRED_LANGUAGE COMMENT 'Customer preferred language for localization',
	CUSTOMER_SEGMENT COMMENT 'Business segment (Consumer/Enterprise/SMB)',
	LOYALTY_TIER COMMENT 'Loyalty program tier (None/Gold/Platinum)',
	REGISTRATION_DATE COMMENT 'Date customer first registered',
	IS_ACTIVE COMMENT 'Customer active status flag',
	EFFECTIVE_START_TS COMMENT 'SCD2 record effective start timestamp',
	EFFECTIVE_END_TS COMMENT 'SCD2 record effective end timestamp',
	IS_CURRENT COMMENT 'SCD2 current record indicator',
	__SOURCE_LOAD_TS COMMENT 'Source bronze layer load timestamp for lineage'
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Customer dimension for customer analytics and segmentation. Includes demographics, geography, loyalty and contact attributes. Grain: one row per customer.'
 as
SELECT
    SHA2(CONCAT(
        COALESCE(c.CUSTOMER_ID, ''),
        COALESCE(TO_VARCHAR(c.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS CUSTOMER_DIM_KEY,
    c.CUSTOMER_ID,
    c.CUSTOMER_NUMBER,
    c.FIRST_NAME,
    c.LAST_NAME,
    c.FULL_NAME,
    c.GENDER,
    c.DATE_OF_BIRTH,
    c.EMAIL,
    c.PHONE_NUMBER,
    c.STREET_ADDRESS,
    c.CITY,
    c.STATE_PROVINCE,
    c.POSTAL_CODE,
    c.COUNTRY_CODE,
    c.COUNTRY_NAME,
    c.REGION,
    c.PREFERRED_LANGUAGE,
    c.CUSTOMER_SEGMENT,
    c.LOYALTY_TIER,
    c.REGISTRATION_DATE,
    c.IS_ACTIVE,
    c.__LOAD_TS AS EFFECTIVE_START_TS,
    CAST('9999-12-31 23:59:59' AS TIMESTAMP_NTZ) AS EFFECTIVE_END_TS,
    TRUE AS IS_CURRENT,
    c.__LOAD_TS AS __SOURCE_LOAD_TS
FROM SALES_DEV.SILVER.CUSTOMER_MASTER c
WHERE c.__IS_VALID = TRUE;
create or replace transient dynamic table DIM_DATE(
	DATE_DIM_KEY COMMENT 'Hash-based surrogate key (SHA256) for fact table joins',
	DATE_KEY COMMENT 'Calendar date value',
	DATE_ID,
	YEAR_NUMBER,
	QUARTER_NUMBER,
	MONTH_NUMBER,
	MONTH_NAME,
	MONTH_SHORT_NAME,
	WEEK_OF_YEAR,
	DAY_OF_WEEK,
	DAY_NAME,
	DAY_OF_MONTH,
	DAY_OF_YEAR,
	IS_WEEKEND COMMENT 'Weekend flag for business day analysis',
	YEAR_QUARTER,
	YEAR_MONTH,
	FISCAL_YEAR COMMENT 'Fiscal year (Oct-Sep)',
	FISCAL_MONTH,
	FISCAL_QUARTER
) target_lag = 'DOWNSTREAM' refresh_mode = FULL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Date dimension derived from Silver sales header transaction dates. Includes calendar, fiscal, and week attributes.'
 as
WITH DATE_RANGE AS (
    SELECT
        MIN(TRANSACTION_TIMESTAMP::DATE) AS MIN_DATE,
        MAX(TRANSACTION_TIMESTAMP::DATE) AS MAX_DATE
    FROM SALES_DEV.SILVER.SALES_HEADER
    WHERE __IS_VALID = TRUE
),
DATE_SPINE AS (
    SELECT DATEADD(DAY, SEQ4(), MIN_DATE) AS DATE_VALUE
    FROM DATE_RANGE, TABLE(GENERATOR(ROWCOUNT => 5000))
    WHERE DATEADD(DAY, SEQ4(), MIN_DATE) <= MAX_DATE
)
SELECT
    SHA2(TO_VARCHAR(DATE_VALUE, 'YYYYMMDD'), 256) AS DATE_DIM_KEY,
    DATE_VALUE AS DATE_KEY,
    TO_VARCHAR(DATE_VALUE, 'YYYYMMDD')::NUMBER AS DATE_ID,
    YEAR(DATE_VALUE) AS YEAR_NUMBER,
    QUARTER(DATE_VALUE) AS QUARTER_NUMBER,
    MONTH(DATE_VALUE) AS MONTH_NUMBER,
    MONTHNAME(DATE_VALUE) AS MONTH_NAME,
    LEFT(MONTHNAME(DATE_VALUE), 3) AS MONTH_SHORT_NAME,
    WEEKOFYEAR(DATE_VALUE) AS WEEK_OF_YEAR,
    DAYOFWEEK(DATE_VALUE) AS DAY_OF_WEEK,
    DAYNAME(DATE_VALUE) AS DAY_NAME,
    DAYOFMONTH(DATE_VALUE) AS DAY_OF_MONTH,
    DAYOFYEAR(DATE_VALUE) AS DAY_OF_YEAR,
    CASE WHEN DAYOFWEEK(DATE_VALUE) IN (0, 6) THEN TRUE ELSE FALSE END AS IS_WEEKEND,
    TO_VARCHAR(DATE_VALUE, 'YYYY') || '-Q' || QUARTER(DATE_VALUE) AS YEAR_QUARTER,
    TO_VARCHAR(DATE_VALUE, 'YYYY-MM') AS YEAR_MONTH,
    CASE
        WHEN MONTH(DATE_VALUE) >= 10 THEN YEAR(DATE_VALUE) + 1
        ELSE YEAR(DATE_VALUE)
    END AS FISCAL_YEAR,
    CASE
        WHEN MONTH(DATE_VALUE) >= 10 THEN MONTH(DATE_VALUE) - 9
        ELSE MONTH(DATE_VALUE) + 3
    END AS FISCAL_MONTH,
    CEIL(
        CASE
            WHEN MONTH(DATE_VALUE) >= 10 THEN MONTH(DATE_VALUE) - 9
            ELSE MONTH(DATE_VALUE) + 3
        END / 3.0
    ) AS FISCAL_QUARTER
FROM DATE_SPINE;
create or replace transient dynamic table DIM_PRODUCT(
	PRODUCT_DIM_KEY COMMENT 'Hash-based surrogate key (SHA256) for fact table joins',
	SKU_CODE COMMENT 'Unique product SKU code - business key at lowest grain',
	VARIANT COMMENT 'SKU variant (storage-color combination)',
	PRICE_TIER COMMENT 'Pricing tier (Standard/Premium/Pro)',
	GLOBAL_LAUNCH_DATE COMMENT 'Global product launch date',
	SKU_IS_ACTIVE COMMENT 'SKU active status flag (Y/N)',
	MODEL_CODE COMMENT 'Product model code',
	MODEL_NAME COMMENT 'Product model display name',
	MODEL_LAUNCH_DATE COMMENT 'Model launch date',
	MODEL_DISCONTINUE_DATE COMMENT 'Model discontinuation date if applicable',
	MODEL_LIFECYCLE_STATUS COMMENT 'Model lifecycle status (ACTIVE/DISCONTINUED)',
	FAMILY_CODE COMMENT 'Product family code',
	FAMILY_NAME COMMENT 'Product family display name',
	FAMILY_LAUNCH_YEAR COMMENT 'Year the product family was launched',
	FAMILY_LIFECYCLE_STATUS COMMENT 'Family lifecycle status (ACTIVE/DISCONTINUED)',
	CATEGORY_CODE COMMENT 'Top-level product category code',
	CATEGORY_NAME COMMENT 'Product category name (iPhone/iPad/Mac/etc)',
	REPORTING_SEGMENT COMMENT 'Financial reporting segment (Hardware/Software/Services)',
	EFFECTIVE_START_TS COMMENT 'SCD2 record effective start timestamp',
	EFFECTIVE_END_TS COMMENT 'SCD2 record effective end timestamp',
	IS_CURRENT COMMENT 'SCD2 current record indicator',
	__SOURCE_LOAD_TS COMMENT 'Source bronze layer load timestamp for lineage'
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Product dimension combining category, family, model and SKU hierarchy for product analytics. Grain: one row per SKU.'
 as
SELECT
    SHA2(CONCAT(
        COALESCE(s.SKU_CODE, ''),
        COALESCE(TO_VARCHAR(s.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS PRODUCT_DIM_KEY,
    s.SKU_CODE,
    s.VARIANT,
    s.PRICE_TIER,
    s.GLOBAL_LAUNCH_DATE,
    s.IS_ACTIVE AS SKU_IS_ACTIVE,
    m.MODEL_CODE,
    m.MODEL_NAME,
    m.LAUNCH_DATE AS MODEL_LAUNCH_DATE,
    m.DISCONTINUE_DATE AS MODEL_DISCONTINUE_DATE,
    m.LIFECYCLE_STATUS AS MODEL_LIFECYCLE_STATUS,
    f.FAMILY_CODE,
    f.FAMILY_NAME,
    f.LAUNCH_YEAR AS FAMILY_LAUNCH_YEAR,
    f.LIFECYCLE_STATUS AS FAMILY_LIFECYCLE_STATUS,
    c.CATEGORY_CODE,
    c.CATEGORY_NAME,
    c.REPORTING_SEGMENT,
    s.__LOAD_TS AS EFFECTIVE_START_TS,
    CAST('9999-12-31 23:59:59' AS TIMESTAMP_NTZ) AS EFFECTIVE_END_TS,
    TRUE AS IS_CURRENT,
    s.__LOAD_TS AS __SOURCE_LOAD_TS
FROM SALES_DEV.SILVER.PRODUCT_SKU_MASTER s
LEFT JOIN SALES_DEV.SILVER.PRODUCT_MODEL_MASTER m
    ON s.MODEL_CODE = m.MODEL_CODE AND m.__IS_VALID = TRUE
LEFT JOIN SALES_DEV.SILVER.PRODUCT_FAMILY_MASTER f
    ON m.FAMILY_CODE = f.FAMILY_CODE AND f.__IS_VALID = TRUE
LEFT JOIN SALES_DEV.SILVER.PRODUCT_CATEGORY_MASTER c
    ON f.CATEGORY_CODE = c.CATEGORY_CODE AND c.__IS_VALID = TRUE
WHERE s.__IS_VALID = TRUE;
create or replace transient dynamic table DIM_STORE(
	STORE_DIM_KEY COMMENT 'Hash-based surrogate key (SHA256) for fact table joins',
	STORE_CODE COMMENT 'Unique store identifier - business key',
	STORE_NAME COMMENT 'Store display name',
	COUNTRY_CODE COMMENT 'Country where store is located - joins to DIM_COUNTRY',
	REGION_CODE COMMENT 'Geographic region code',
	TAX_JURISDICTION_CODE COMMENT 'Tax jurisdiction for store transactions',
	FORMAT_CODE COMMENT 'Store format type (MALL/FLAGSHIP/MINI)',
	CITY COMMENT 'City where store is located',
	STATE_CODE COMMENT 'State or province code',
	POSTAL_CODE COMMENT 'Store postal/zip code',
	ADDRESS_LINE1 COMMENT 'Store street address',
	LATITUDE COMMENT 'Store geographic latitude for mapping',
	LONGITUDE COMMENT 'Store geographic longitude for mapping',
	STORE_OPEN_DATE COMMENT 'Date store opened for business',
	STORE_CLOSE_DATE COMMENT 'Date store closed (NULL if still open)',
	LIFECYCLE_STATUS COMMENT 'Store status (ACTIVE/CLOSED/PLANNED)',
	FLOOR_AREA_SQFT COMMENT 'Store floor area in square feet for capacity analysis',
	ANNUAL_RENT_USD COMMENT 'Annual store rent in USD for cost analysis',
	IS_ACTIVE COMMENT 'Store currently active flag (Y/N)',
	EFFECTIVE_START_TS COMMENT 'SCD2 record effective start timestamp',
	EFFECTIVE_END_TS COMMENT 'SCD2 record effective end timestamp',
	IS_CURRENT COMMENT 'SCD2 current record indicator',
	__SOURCE_LOAD_TS COMMENT 'Source bronze layer load timestamp for lineage'
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Store dimension for retail location analytics. Includes geographic, format, and financial attributes. Grain: one row per store.'
 as
SELECT
    SHA2(CONCAT(
        COALESCE(s.STORE_CODE, ''),
        COALESCE(TO_VARCHAR(s.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS STORE_DIM_KEY,
    s.STORE_CODE,
    s.STORE_NAME,
    s.COUNTRY_CODE,
    s.REGION_CODE,
    s.TAX_JURISDICTION_CODE,
    s.FORMAT_CODE,
    s.CITY,
    s.STATE_CODE,
    s.POSTAL_CODE,
    s.ADDRESS_LINE1,
    s.LATITUDE,
    s.LONGITUDE,
    s.STORE_OPEN_DATE,
    s.STORE_CLOSE_DATE,
    s.LIFECYCLE_STATUS,
    s.FLOOR_AREA_SQFT,
    s.ANNUAL_RENT_USD,
    s.IS_ACTIVE,
    s.__LOAD_TS AS EFFECTIVE_START_TS,
    CAST('9999-12-31 23:59:59' AS TIMESTAMP_NTZ) AS EFFECTIVE_END_TS,
    TRUE AS IS_CURRENT,
    s.__LOAD_TS AS __SOURCE_LOAD_TS
FROM SALES_DEV.SILVER.STORE_MASTER s
WHERE s.__IS_VALID = TRUE;
create or replace transient dynamic table FACT_SALES_DAILY(
	DATE_DIM_KEY,
	STORE_DIM_KEY,
	PRODUCT_DIM_KEY,
	COUNTRY_DIM_KEY,
	SALES_DATE,
	STORE_CODE,
	SKU_CODE,
	COUNTRY_CODE,
	CHANNEL_ID,
	CURRENCY,
	TRANSACTION_COUNT,
	TOTAL_QUANTITY,
	GROSS_REVENUE,
	TOTAL_DISCOUNT,
	TOTAL_TAX,
	NET_REVENUE,
	AVG_LINE_TOTAL,
	LINE_ITEM_COUNT
) target_lag = '1 day' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Daily aggregated sales fact. One row per day/store/product/country/channel. Use for daily KPIs, trend analysis, and weekly rollups via DIM_DATE.'
 as SELECT SHA2(TO_VARCHAR(sh.TRANSACTION_TIMESTAMP::DATE, 'YYYYMMDD'), 256) AS DATE_DIM_KEY, ds.STORE_DIM_KEY, dp.PRODUCT_DIM_KEY, dcn.COUNTRY_DIM_KEY, sh.TRANSACTION_TIMESTAMP::DATE AS SALES_DATE, ds.STORE_CODE, si.SKU_CODE, dcn.COUNTRY_CODE, sh.CHANNEL_ID, sh.CURRENCY, COUNT(DISTINCT sh.TRANSACTION_ID) AS TRANSACTION_COUNT, SUM(si.QUANTITY) AS TOTAL_QUANTITY, SUM(si.UNIT_PRICE * si.QUANTITY) AS GROSS_REVENUE, SUM(si.DISCOUNT_AMOUNT) AS TOTAL_DISCOUNT, SUM(si.TAX_AMOUNT) AS TOTAL_TAX, SUM(si.LINE_TOTAL) AS NET_REVENUE, AVG(si.LINE_TOTAL) AS AVG_LINE_TOTAL, COUNT(si.TRANSACTION_LINE_ID) AS LINE_ITEM_COUNT FROM SALES_DEV.SILVER.SALES_ITEM si INNER JOIN SALES_DEV.SILVER.SALES_HEADER sh ON si.TRANSACTION_ID = sh.TRANSACTION_ID AND sh.__IS_VALID = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_PRODUCT dp ON si.SKU_CODE = dp.SKU_CODE AND dp.IS_CURRENT = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_STORE ds ON sh.STORE_ID = ds.STORE_CODE AND ds.IS_CURRENT = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_COUNTRY dcn ON ds.COUNTRY_CODE = dcn.COUNTRY_CODE AND dcn.IS_CURRENT = TRUE WHERE si.__IS_VALID = TRUE GROUP BY sh.TRANSACTION_TIMESTAMP::DATE, ds.STORE_DIM_KEY, dp.PRODUCT_DIM_KEY, dcn.COUNTRY_DIM_KEY, ds.STORE_CODE, si.SKU_CODE, dcn.COUNTRY_CODE, sh.CHANNEL_ID, sh.CURRENCY;
create or replace transient dynamic table FACT_SALES_HEADER(
	FACT_SALES_HEADER_KEY COMMENT 'Unique transaction surrogate key (SHA256)',
	CUSTOMER_DIM_KEY COMMENT 'Foreign key to DIM_CUSTOMER',
	STORE_DIM_KEY COMMENT 'Foreign key to DIM_STORE',
	DATE_DIM_KEY COMMENT 'Foreign key to DIM_DATE',
	COUNTRY_DIM_KEY COMMENT 'Foreign key to DIM_COUNTRY',
	TRANSACTION_ID,
	TRANSACTION_NUMBER,
	TRANSACTION_TIMESTAMP,
	CHANNEL_ID,
	PAYMENT_METHOD,
	CURRENCY,
	GROSS_AMOUNT COMMENT 'Total gross amount before discounts',
	TOTAL_DISCOUNT COMMENT 'Total discount applied to transaction',
	TOTAL_TAX COMMENT 'Total tax for the transaction',
	NET_TOTAL COMMENT 'Net transaction total (gross - discount + tax)',
	__SOURCE_LOAD_TS
) target_lag = '5 minutes' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Sales fact at transaction header grain. One row per transaction. Use for AOV, transaction count, payment and channel analysis.'
 as
SELECT
    SHA2(CONCAT(
        COALESCE(sh.TRANSACTION_ID, ''),
        COALESCE(TO_VARCHAR(sh.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS FACT_SALES_HEADER_KEY,
    dc.CUSTOMER_DIM_KEY,
    ds.STORE_DIM_KEY,
    SHA2(TO_VARCHAR(sh.TRANSACTION_TIMESTAMP::DATE, 'YYYYMMDD'), 256) AS DATE_DIM_KEY,
    dcn.COUNTRY_DIM_KEY,
    sh.TRANSACTION_ID,
    sh.TRANSACTION_NUMBER,
    sh.TRANSACTION_TIMESTAMP,
    sh.CHANNEL_ID,
    sh.PAYMENT_METHOD,
    sh.CURRENCY,
    sh.GROSS_AMOUNT,
    sh.TOTAL_DISCOUNT,
    sh.TOTAL_TAX,
    sh.NET_TOTAL,
    sh.__LOAD_TS AS __SOURCE_LOAD_TS
FROM SALES_DEV.SILVER.SALES_HEADER sh
LEFT JOIN SALES_DEV.GOLD.DIM_CUSTOMER dc
    ON sh.CUSTOMER_ID = dc.CUSTOMER_ID AND dc.IS_CURRENT = TRUE
LEFT JOIN SALES_DEV.GOLD.DIM_STORE ds
    ON sh.STORE_ID = ds.STORE_CODE AND ds.IS_CURRENT = TRUE
LEFT JOIN SALES_DEV.GOLD.DIM_COUNTRY dcn
    ON ds.COUNTRY_CODE = dcn.COUNTRY_CODE AND dcn.IS_CURRENT = TRUE
WHERE sh.__IS_VALID = TRUE;
create or replace transient dynamic table FACT_SALES_ITEM(
	FACT_SALES_ITEM_KEY COMMENT 'Unique line item surrogate key (SHA256)',
	FACT_SALES_HEADER_KEY COMMENT 'Foreign key to FACT_SALES_HEADER for drill-down',
	CUSTOMER_DIM_KEY,
	PRODUCT_DIM_KEY COMMENT 'Foreign key to DIM_PRODUCT',
	STORE_DIM_KEY,
	DATE_DIM_KEY,
	COUNTRY_DIM_KEY,
	TRANSACTION_LINE_ID,
	TRANSACTION_ID,
	TRANSACTION_NUMBER,
	TRANSACTION_TIMESTAMP,
	CHANNEL_ID,
	CURRENCY,
	SKU_CODE,
	QUANTITY COMMENT 'Quantity of items sold',
	UNIT_PRICE COMMENT 'Unit selling price',
	DISCOUNT_AMOUNT COMMENT 'Discount applied to line item',
	TAX_AMOUNT COMMENT 'Tax charged on line item',
	LINE_TOTAL COMMENT 'Total revenue for line item',
	__SOURCE_LOAD_TS
) target_lag = '5 minutes' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Sales fact at line-item grain. One row per product sold. Use for product revenue, units sold, discount and SKU-level analysis.'
 as
SELECT
    SHA2(CONCAT(
        COALESCE(si.TRANSACTION_LINE_ID, ''),
        COALESCE(TO_VARCHAR(si.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS FACT_SALES_ITEM_KEY,
    SHA2(CONCAT(
        COALESCE(sh.TRANSACTION_ID, ''),
        COALESCE(TO_VARCHAR(sh.__LOAD_TS, 'YYYY-MM-DD HH24:MI:SS.FF6'), '')
    ), 256) AS FACT_SALES_HEADER_KEY,
    dc.CUSTOMER_DIM_KEY,
    dp.PRODUCT_DIM_KEY,
    ds.STORE_DIM_KEY,
    SHA2(TO_VARCHAR(sh.TRANSACTION_TIMESTAMP::DATE, 'YYYYMMDD'), 256) AS DATE_DIM_KEY,
    dcn.COUNTRY_DIM_KEY,
    si.TRANSACTION_LINE_ID,
    si.TRANSACTION_ID,
    sh.TRANSACTION_NUMBER,
    sh.TRANSACTION_TIMESTAMP,
    sh.CHANNEL_ID,
    sh.CURRENCY,
    si.SKU_CODE,
    si.QUANTITY,
    si.UNIT_PRICE,
    si.DISCOUNT_AMOUNT,
    si.TAX_AMOUNT,
    si.LINE_TOTAL,
    si.__LOAD_TS AS __SOURCE_LOAD_TS
FROM SALES_DEV.SILVER.SALES_ITEM si
INNER JOIN SALES_DEV.SILVER.SALES_HEADER sh
    ON si.TRANSACTION_ID = sh.TRANSACTION_ID AND sh.__IS_VALID = TRUE
LEFT JOIN SALES_DEV.GOLD.DIM_CUSTOMER dc
    ON sh.CUSTOMER_ID = dc.CUSTOMER_ID AND dc.IS_CURRENT = TRUE
LEFT JOIN SALES_DEV.GOLD.DIM_PRODUCT dp
    ON si.SKU_CODE = dp.SKU_CODE AND dp.IS_CURRENT = TRUE
LEFT JOIN SALES_DEV.GOLD.DIM_STORE ds
    ON sh.STORE_ID = ds.STORE_CODE AND ds.IS_CURRENT = TRUE
LEFT JOIN SALES_DEV.GOLD.DIM_COUNTRY dcn
    ON ds.COUNTRY_CODE = dcn.COUNTRY_CODE AND dcn.IS_CURRENT = TRUE
WHERE si.__IS_VALID = TRUE;
create or replace transient dynamic table FACT_SALES_MONTHLY(
	SALES_MONTH,
	YEAR_NUMBER,
	MONTH_NUMBER,
	STORE_DIM_KEY,
	PRODUCT_DIM_KEY,
	COUNTRY_DIM_KEY,
	STORE_CODE,
	SKU_CODE,
	COUNTRY_CODE,
	CHANNEL_ID,
	CURRENCY,
	TRANSACTION_COUNT,
	UNIQUE_CUSTOMERS,
	TOTAL_QUANTITY,
	GROSS_REVENUE,
	TOTAL_DISCOUNT,
	TOTAL_TAX,
	NET_REVENUE,
	AVG_LINE_TOTAL,
	LINE_ITEM_COUNT
) target_lag = '30 days' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Monthly aggregated sales fact. One row per month/store/product/country/channel. Use for executive dashboards, MoM growth, and budget analysis.'
 as SELECT DATE_TRUNC('MONTH', sh.TRANSACTION_TIMESTAMP)::DATE AS SALES_MONTH, YEAR(sh.TRANSACTION_TIMESTAMP) AS YEAR_NUMBER, MONTH(sh.TRANSACTION_TIMESTAMP) AS MONTH_NUMBER, ds.STORE_DIM_KEY, dp.PRODUCT_DIM_KEY, dcn.COUNTRY_DIM_KEY, ds.STORE_CODE, si.SKU_CODE, dcn.COUNTRY_CODE, sh.CHANNEL_ID, sh.CURRENCY, COUNT(DISTINCT sh.TRANSACTION_ID) AS TRANSACTION_COUNT, COUNT(DISTINCT sh.CUSTOMER_ID) AS UNIQUE_CUSTOMERS, SUM(si.QUANTITY) AS TOTAL_QUANTITY, SUM(si.UNIT_PRICE * si.QUANTITY) AS GROSS_REVENUE, SUM(si.DISCOUNT_AMOUNT) AS TOTAL_DISCOUNT, SUM(si.TAX_AMOUNT) AS TOTAL_TAX, SUM(si.LINE_TOTAL) AS NET_REVENUE, AVG(si.LINE_TOTAL) AS AVG_LINE_TOTAL, COUNT(si.TRANSACTION_LINE_ID) AS LINE_ITEM_COUNT FROM SALES_DEV.SILVER.SALES_ITEM si INNER JOIN SALES_DEV.SILVER.SALES_HEADER sh ON si.TRANSACTION_ID = sh.TRANSACTION_ID AND sh.__IS_VALID = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_PRODUCT dp ON si.SKU_CODE = dp.SKU_CODE AND dp.IS_CURRENT = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_STORE ds ON sh.STORE_ID = ds.STORE_CODE AND ds.IS_CURRENT = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_COUNTRY dcn ON ds.COUNTRY_CODE = dcn.COUNTRY_CODE AND dcn.IS_CURRENT = TRUE WHERE si.__IS_VALID = TRUE GROUP BY DATE_TRUNC('MONTH', sh.TRANSACTION_TIMESTAMP)::DATE, YEAR(sh.TRANSACTION_TIMESTAMP), MONTH(sh.TRANSACTION_TIMESTAMP), ds.STORE_DIM_KEY, dp.PRODUCT_DIM_KEY, dcn.COUNTRY_DIM_KEY, ds.STORE_CODE, si.SKU_CODE, dcn.COUNTRY_CODE, sh.CHANNEL_ID, sh.CURRENCY;
create or replace transient dynamic table FACT_SALES_WEEKLY(
	WEEK_START_DATE,
	YEAR_NUMBER,
	WEEK_OF_YEAR,
	STORE_DIM_KEY,
	PRODUCT_DIM_KEY,
	COUNTRY_DIM_KEY,
	STORE_CODE,
	SKU_CODE,
	COUNTRY_CODE,
	CHANNEL_ID,
	CURRENCY,
	TRANSACTION_COUNT,
	UNIQUE_CUSTOMERS,
	TOTAL_QUANTITY,
	GROSS_REVENUE,
	TOTAL_DISCOUNT,
	TOTAL_TAX,
	NET_REVENUE,
	AVG_LINE_TOTAL,
	LINE_ITEM_COUNT
) target_lag = '7 days' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Weekly aggregated sales fact. One row per week/store/product/country/channel. Use for weekly performance reviews and WoW comparisons.'
 as SELECT DATE_TRUNC('WEEK', sh.TRANSACTION_TIMESTAMP)::DATE AS WEEK_START_DATE, YEAR(sh.TRANSACTION_TIMESTAMP) AS YEAR_NUMBER, WEEKOFYEAR(sh.TRANSACTION_TIMESTAMP) AS WEEK_OF_YEAR, ds.STORE_DIM_KEY, dp.PRODUCT_DIM_KEY, dcn.COUNTRY_DIM_KEY, ds.STORE_CODE, si.SKU_CODE, dcn.COUNTRY_CODE, sh.CHANNEL_ID, sh.CURRENCY, COUNT(DISTINCT sh.TRANSACTION_ID) AS TRANSACTION_COUNT, COUNT(DISTINCT sh.CUSTOMER_ID) AS UNIQUE_CUSTOMERS, SUM(si.QUANTITY) AS TOTAL_QUANTITY, SUM(si.UNIT_PRICE * si.QUANTITY) AS GROSS_REVENUE, SUM(si.DISCOUNT_AMOUNT) AS TOTAL_DISCOUNT, SUM(si.TAX_AMOUNT) AS TOTAL_TAX, SUM(si.LINE_TOTAL) AS NET_REVENUE, AVG(si.LINE_TOTAL) AS AVG_LINE_TOTAL, COUNT(si.TRANSACTION_LINE_ID) AS LINE_ITEM_COUNT FROM SALES_DEV.SILVER.SALES_ITEM si INNER JOIN SALES_DEV.SILVER.SALES_HEADER sh ON si.TRANSACTION_ID = sh.TRANSACTION_ID AND sh.__IS_VALID = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_PRODUCT dp ON si.SKU_CODE = dp.SKU_CODE AND dp.IS_CURRENT = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_STORE ds ON sh.STORE_ID = ds.STORE_CODE AND ds.IS_CURRENT = TRUE LEFT JOIN SALES_DEV.GOLD.DIM_COUNTRY dcn ON ds.COUNTRY_CODE = dcn.COUNTRY_CODE AND dcn.IS_CURRENT = TRUE WHERE si.__IS_VALID = TRUE GROUP BY DATE_TRUNC('WEEK', sh.TRANSACTION_TIMESTAMP)::DATE, YEAR(sh.TRANSACTION_TIMESTAMP), WEEKOFYEAR(sh.TRANSACTION_TIMESTAMP), ds.STORE_DIM_KEY, dp.PRODUCT_DIM_KEY, dcn.COUNTRY_DIM_KEY, ds.STORE_CODE, si.SKU_CODE, dcn.COUNTRY_CODE, sh.CHANNEL_ID, sh.CURRENCY;
create or replace transient schema PUBLIC;

create or replace transient schema SAMPLE_25;

create or replace TRANSIENT TABLE EMPLOYEE (
	EMP_ID NUMBER(38,0),
	EMP_NAME VARCHAR(16777216),
	SALARY NUMBER(10,2)
);
create or replace transient schema SILVER;

create or replace transient dynamic table COUNTRY_MASTER(
	COUNTRY_CODE,
	COUNTRY_NAME,
	REGION_CODE,
	CURRENCY_CODE,
	TAX_CODE,
	PRIMARY_LANGUAGE,
	TIMEZONE,
	ECOMMERCE_SUPPORTED,
	RETAIL_STORE_SUPPORTED,
	MARKET_TIER,
	POPULATION_MILLIONS,
	GDP_USD_BILLIONS,
	IS_ACTIVE,
	EFFECTIVE_START_DATE,
	EFFECTIVE_END_DATE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed country master with deduplication and quality checks'
 as
SELECT
    COUNTRY_CODE,
    TRIM(COUNTRY_NAME) AS COUNTRY_NAME,
    REGION_CODE,
    CURRENCY_CODE,
    TAX_CODE,
    TRIM(PRIMARY_LANGUAGE) AS PRIMARY_LANGUAGE,
    TRIM(TIMEZONE) AS TIMEZONE,
    UPPER(ECOMMERCE_SUPPORTED) AS ECOMMERCE_SUPPORTED,
    UPPER(RETAIL_STORE_SUPPORTED) AS RETAIL_STORE_SUPPORTED,
    UPPER(TRIM(MARKET_TIER)) AS MARKET_TIER,
    POPULATION_MILLIONS,
    GDP_USD_BILLIONS,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    EFFECTIVE_START_DATE,
    EFFECTIVE_END_DATE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN COUNTRY_CODE IS NULL THEN FALSE
        WHEN COUNTRY_NAME IS NULL OR TRIM(COUNTRY_NAME) = '' THEN FALSE
        WHEN REGION_CODE IS NULL THEN FALSE
        WHEN CURRENCY_CODE IS NULL THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        WHEN EFFECTIVE_START_DATE IS NULL THEN FALSE
        WHEN EFFECTIVE_END_DATE < EFFECTIVE_START_DATE THEN FALSE
        WHEN POPULATION_MILLIONS < 0 THEN FALSE
        WHEN GDP_USD_BILLIONS < 0 THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.COUNTRY_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY COUNTRY_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table CURRENCY_MASTER(
	CURRENCY_CODE,
	CURRENCY_NAME,
	CURRENCY_SYMBOL,
	MINOR_UNIT,
	IS_ACTIVE,
	EFFECTIVE_START_DATE,
	EFFECTIVE_END_DATE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed currency master with deduplication and quality checks'
 as
SELECT
    CURRENCY_CODE,
    TRIM(CURRENCY_NAME) AS CURRENCY_NAME,
    CURRENCY_SYMBOL,
    MINOR_UNIT,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    EFFECTIVE_START_DATE,
    EFFECTIVE_END_DATE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN CURRENCY_CODE IS NULL THEN FALSE
        WHEN CURRENCY_NAME IS NULL OR TRIM(CURRENCY_NAME) = '' THEN FALSE
        WHEN MINOR_UNIT IS NULL OR MINOR_UNIT < 0 THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        WHEN EFFECTIVE_START_DATE IS NULL THEN FALSE
        WHEN EFFECTIVE_END_DATE < EFFECTIVE_START_DATE THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.CURRENCY_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY CURRENCY_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table CUSTOMER_MASTER(
	CUSTOMER_ID,
	CUSTOMER_NUMBER,
	FIRST_NAME,
	LAST_NAME,
	FULL_NAME,
	GENDER,
	DATE_OF_BIRTH,
	EMAIL,
	PHONE_NUMBER,
	STREET_ADDRESS,
	CITY,
	STATE_PROVINCE,
	POSTAL_CODE,
	COUNTRY_CODE,
	COUNTRY_NAME,
	REGION,
	PREFERRED_LANGUAGE,
	CUSTOMER_SEGMENT,
	LOYALTY_TIER,
	REGISTRATION_DATE,
	IS_ACTIVE,
	SOURCE_SYSTEM,
	RECORD_SOURCE,
	CREATED_AT,
	UPDATED_AT,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed customer master with deduplication and quality checks'
 as
SELECT
    CUSTOMER_ID,
    CUSTOMER_NUMBER,
    TRIM(FIRST_NAME) AS FIRST_NAME,
    TRIM(LAST_NAME) AS LAST_NAME,
    TRIM(FULL_NAME) AS FULL_NAME,
    UPPER(TRIM(GENDER)) AS GENDER,
    DATE_OF_BIRTH,
    LOWER(TRIM(EMAIL)) AS EMAIL,
    TRIM(PHONE_NUMBER) AS PHONE_NUMBER,
    TRIM(STREET_ADDRESS) AS STREET_ADDRESS,
    TRIM(CITY) AS CITY,
    TRIM(STATE_PROVINCE) AS STATE_PROVINCE,
    TRIM(POSTAL_CODE) AS POSTAL_CODE,
    COUNTRY_CODE,
    TRIM(COUNTRY_NAME) AS COUNTRY_NAME,
    UPPER(REGION) AS REGION,
    TRIM(PREFERRED_LANGUAGE) AS PREFERRED_LANGUAGE,
    UPPER(TRIM(CUSTOMER_SEGMENT)) AS CUSTOMER_SEGMENT,
    UPPER(TRIM(LOYALTY_TIER)) AS LOYALTY_TIER,
    REGISTRATION_DATE,
    UPPER(TRIM(IS_ACTIVE)) AS IS_ACTIVE,
    SOURCE_SYSTEM,
    RECORD_SOURCE,
    CREATED_AT,
    UPDATED_AT,
    CASE
        WHEN CUSTOMER_ID IS NULL THEN FALSE
        WHEN CUSTOMER_NUMBER IS NULL THEN FALSE
        WHEN FIRST_NAME IS NULL OR TRIM(FIRST_NAME) = '' THEN FALSE
        WHEN LAST_NAME IS NULL OR TRIM(LAST_NAME) = '' THEN FALSE
        WHEN EMAIL IS NULL OR TRIM(EMAIL) = '' OR TRIM(EMAIL) NOT LIKE '%_@_%.__%' THEN FALSE
        WHEN COUNTRY_CODE IS NULL THEN FALSE
        WHEN REGISTRATION_DATE IS NULL THEN FALSE
        WHEN DATE_OF_BIRTH IS NOT NULL AND DATE_OF_BIRTH > REGISTRATION_DATE THEN FALSE
        WHEN UPPER(TRIM(IS_ACTIVE)) NOT IN ('TRUE', 'FALSE', 'Y', 'N') THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.CUSTOMER_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY CUSTOMER_ID
    ORDER BY UPDATED_AT DESC, __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table PRODUCT_CATEGORY_MASTER(
	CATEGORY_CODE,
	CATEGORY_NAME,
	REPORTING_SEGMENT,
	IS_ACTIVE,
	EFFECTIVE_START_DATE,
	EFFECTIVE_END_DATE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed product category master with deduplication and quality checks'
 as
SELECT
    CATEGORY_CODE,
    TRIM(CATEGORY_NAME) AS CATEGORY_NAME,
    UPPER(TRIM(REPORTING_SEGMENT)) AS REPORTING_SEGMENT,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    EFFECTIVE_START_DATE,
    EFFECTIVE_END_DATE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN CATEGORY_CODE IS NULL THEN FALSE
        WHEN CATEGORY_NAME IS NULL OR TRIM(CATEGORY_NAME) = '' THEN FALSE
        WHEN REPORTING_SEGMENT IS NULL OR TRIM(REPORTING_SEGMENT) = '' THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        WHEN EFFECTIVE_START_DATE IS NULL THEN FALSE
        WHEN EFFECTIVE_END_DATE < EFFECTIVE_START_DATE THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.PRODUCT_CATEGORY_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY CATEGORY_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table PRODUCT_COUNTRY_AVAILABILITY(
	SKU_CODE,
	COUNTRY_CODE,
	LOCAL_LAUNCH_DATE,
	LOCAL_DISCONTINUE_DATE,
	IS_AVAILABLE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed product country availability with deduplication and quality checks'
 as
SELECT
    SKU_CODE,
    COUNTRY_CODE,
    LOCAL_LAUNCH_DATE,
    LOCAL_DISCONTINUE_DATE,
    UPPER(IS_AVAILABLE) AS IS_AVAILABLE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN SKU_CODE IS NULL THEN FALSE
        WHEN COUNTRY_CODE IS NULL THEN FALSE
        WHEN LOCAL_LAUNCH_DATE IS NULL THEN FALSE
        WHEN LOCAL_DISCONTINUE_DATE IS NOT NULL AND LOCAL_DISCONTINUE_DATE < LOCAL_LAUNCH_DATE THEN FALSE
        WHEN IS_AVAILABLE NOT IN ('Y', 'N') THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.PRODUCT_COUNTRY_AVAILABILITY
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY SKU_CODE, COUNTRY_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table PRODUCT_FAMILY_MASTER(
	FAMILY_CODE,
	FAMILY_NAME,
	CATEGORY_CODE,
	LAUNCH_YEAR,
	IS_ACTIVE,
	LIFECYCLE_STATUS,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed product family master with deduplication and quality checks'
 as
SELECT
    FAMILY_CODE,
    TRIM(FAMILY_NAME) AS FAMILY_NAME,
    CATEGORY_CODE,
    LAUNCH_YEAR,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    UPPER(TRIM(LIFECYCLE_STATUS)) AS LIFECYCLE_STATUS,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN FAMILY_CODE IS NULL THEN FALSE
        WHEN FAMILY_NAME IS NULL OR TRIM(FAMILY_NAME) = '' THEN FALSE
        WHEN CATEGORY_CODE IS NULL THEN FALSE
        WHEN LAUNCH_YEAR IS NULL OR LAUNCH_YEAR < 1900 OR LAUNCH_YEAR > 2100 THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.PRODUCT_FAMILY_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY FAMILY_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table PRODUCT_MODEL_MASTER(
	MODEL_CODE,
	MODEL_NAME,
	FAMILY_CODE,
	LAUNCH_DATE,
	DISCONTINUE_DATE,
	LIFECYCLE_STATUS,
	IS_ACTIVE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed product model master with deduplication and quality checks'
 as
SELECT
    MODEL_CODE,
    TRIM(MODEL_NAME) AS MODEL_NAME,
    FAMILY_CODE,
    LAUNCH_DATE,
    DISCONTINUE_DATE,
    UPPER(TRIM(LIFECYCLE_STATUS)) AS LIFECYCLE_STATUS,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN MODEL_CODE IS NULL THEN FALSE
        WHEN MODEL_NAME IS NULL OR TRIM(MODEL_NAME) = '' THEN FALSE
        WHEN FAMILY_CODE IS NULL THEN FALSE
        WHEN LAUNCH_DATE IS NULL THEN FALSE
        WHEN DISCONTINUE_DATE IS NOT NULL AND DISCONTINUE_DATE < LAUNCH_DATE THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.PRODUCT_MODEL_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY MODEL_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table PRODUCT_SKU_MASTER(
	SKU_CODE,
	MODEL_CODE,
	VARIANT,
	PRICE_TIER,
	GLOBAL_LAUNCH_DATE,
	IS_ACTIVE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed product SKU master with deduplication and quality checks'
 as
SELECT
    SKU_CODE,
    MODEL_CODE,
    TRIM(VARIANT) AS VARIANT,
    UPPER(TRIM(PRICE_TIER)) AS PRICE_TIER,
    GLOBAL_LAUNCH_DATE,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN SKU_CODE IS NULL THEN FALSE
        WHEN MODEL_CODE IS NULL THEN FALSE
        WHEN VARIANT IS NULL OR TRIM(VARIANT) = '' THEN FALSE
        WHEN GLOBAL_LAUNCH_DATE IS NULL THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.PRODUCT_SKU_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY SKU_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table REGION_MASTER(
	REGION_CODE,
	REGION_NAME,
	IS_ACTIVE,
	EFFECTIVE_START_DATE,
	EFFECTIVE_END_DATE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed region master with deduplication and quality checks'
 as
SELECT
    REGION_CODE,
    TRIM(REGION_NAME) AS REGION_NAME,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    EFFECTIVE_START_DATE,
    EFFECTIVE_END_DATE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN REGION_CODE IS NULL THEN FALSE
        WHEN REGION_NAME IS NULL OR TRIM(REGION_NAME) = '' THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        WHEN EFFECTIVE_START_DATE IS NULL THEN FALSE
        WHEN EFFECTIVE_END_DATE < EFFECTIVE_START_DATE THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.REGION_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY REGION_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table SALES_HEADER(
	TRANSACTION_ID,
	TRANSACTION_NUMBER,
	TRANSACTION_TIMESTAMP,
	CUSTOMER_ID,
	STORE_ID,
	CHANNEL_ID,
	PAYMENT_METHOD,
	CURRENCY,
	GROSS_AMOUNT,
	TOTAL_DISCOUNT,
	TOTAL_TAX,
	NET_TOTAL,
	CREATED_AT,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed sales header with deduplication and quality checks'
 as
SELECT
    TRANSACTION_ID,
    TRANSACTION_NUMBER,
    TRANSACTION_TIMESTAMP,
    CUSTOMER_ID,
    STORE_ID,
    UPPER(TRIM(CHANNEL_ID)) AS CHANNEL_ID,
    TRIM(PAYMENT_METHOD) AS PAYMENT_METHOD,
    UPPER(CURRENCY) AS CURRENCY,
    GROSS_AMOUNT,
    TOTAL_DISCOUNT,
    TOTAL_TAX,
    NET_TOTAL,
    CREATED_AT,
    CASE
        WHEN TRANSACTION_ID IS NULL THEN FALSE
        WHEN TRANSACTION_NUMBER IS NULL THEN FALSE
        WHEN TRANSACTION_TIMESTAMP IS NULL THEN FALSE
        WHEN CUSTOMER_ID IS NULL THEN FALSE
        WHEN STORE_ID IS NULL THEN FALSE
        WHEN CURRENCY IS NULL THEN FALSE
        WHEN GROSS_AMOUNT IS NULL OR GROSS_AMOUNT < 0 THEN FALSE
        WHEN TOTAL_DISCOUNT IS NOT NULL AND TOTAL_DISCOUNT < 0 THEN FALSE
        WHEN TOTAL_TAX IS NOT NULL AND TOTAL_TAX < 0 THEN FALSE
        WHEN NET_TOTAL IS NULL THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.SALES_HEADER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY TRANSACTION_ID
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table SALES_ITEM(
	TRANSACTION_LINE_ID,
	TRANSACTION_ID,
	SKU_CODE,
	QUANTITY,
	UNIT_PRICE,
	DISCOUNT_AMOUNT,
	TAX_AMOUNT,
	LINE_TOTAL,
	CREATED_AT,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed sales line items with deduplication and quality checks'
 as
SELECT
    TRANSACTION_LINE_ID,
    TRANSACTION_ID,
    SKU_CODE,
    QUANTITY,
    UNIT_PRICE,
    DISCOUNT_AMOUNT,
    TAX_AMOUNT,
    LINE_TOTAL,
    CREATED_AT,
    CASE
        WHEN TRANSACTION_LINE_ID IS NULL THEN FALSE
        WHEN TRANSACTION_ID IS NULL THEN FALSE
        WHEN SKU_CODE IS NULL THEN FALSE
        WHEN QUANTITY IS NULL OR QUANTITY <= 0 THEN FALSE
        WHEN UNIT_PRICE IS NULL OR UNIT_PRICE < 0 THEN FALSE
        WHEN DISCOUNT_AMOUNT IS NOT NULL AND DISCOUNT_AMOUNT < 0 THEN FALSE
        WHEN TAX_AMOUNT IS NOT NULL AND TAX_AMOUNT < 0 THEN FALSE
        WHEN LINE_TOTAL IS NULL THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.SALES_ITEM
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY TRANSACTION_LINE_ID
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table STORE_MASTER(
	STORE_CODE,
	STORE_NAME,
	COUNTRY_CODE,
	REGION_CODE,
	TAX_JURISDICTION_CODE,
	FORMAT_CODE,
	CITY,
	STATE_CODE,
	POSTAL_CODE,
	ADDRESS_LINE1,
	LATITUDE,
	LONGITUDE,
	STORE_OPEN_DATE,
	STORE_CLOSE_DATE,
	LIFECYCLE_STATUS,
	FLOOR_AREA_SQFT,
	ANNUAL_RENT_USD,
	IS_ACTIVE,
	EFFECTIVE_START_DATE,
	EFFECTIVE_END_DATE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed store master with deduplication and quality checks'
 as
SELECT
    STORE_CODE,
    TRIM(STORE_NAME) AS STORE_NAME,
    COUNTRY_CODE,
    REGION_CODE,
    TAX_JURISDICTION_CODE,
    UPPER(TRIM(FORMAT_CODE)) AS FORMAT_CODE,
    TRIM(CITY) AS CITY,
    UPPER(STATE_CODE) AS STATE_CODE,
    POSTAL_CODE,
    TRIM(ADDRESS_LINE1) AS ADDRESS_LINE1,
    LATITUDE,
    LONGITUDE,
    STORE_OPEN_DATE,
    STORE_CLOSE_DATE,
    UPPER(TRIM(LIFECYCLE_STATUS)) AS LIFECYCLE_STATUS,
    FLOOR_AREA_SQFT,
    ANNUAL_RENT_USD,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    EFFECTIVE_START_DATE,
    EFFECTIVE_END_DATE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN STORE_CODE IS NULL THEN FALSE
        WHEN STORE_NAME IS NULL OR TRIM(STORE_NAME) = '' THEN FALSE
        WHEN COUNTRY_CODE IS NULL THEN FALSE
        WHEN REGION_CODE IS NULL THEN FALSE
        WHEN STORE_OPEN_DATE IS NULL THEN FALSE
        WHEN STORE_CLOSE_DATE IS NOT NULL AND STORE_CLOSE_DATE < STORE_OPEN_DATE THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        WHEN LATITUDE IS NOT NULL AND (LATITUDE < -90 OR LATITUDE > 90) THEN FALSE
        WHEN LONGITUDE IS NOT NULL AND (LONGITUDE < -180 OR LONGITUDE > 180) THEN FALSE
        WHEN FLOOR_AREA_SQFT IS NOT NULL AND FLOOR_AREA_SQFT <= 0 THEN FALSE
        WHEN EFFECTIVE_START_DATE IS NULL THEN FALSE
        WHEN EFFECTIVE_END_DATE < EFFECTIVE_START_DATE THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.STORE_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY STORE_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;
create or replace transient dynamic table TAX_MASTER(
	TAX_CODE,
	TAX_TYPE,
	TAX_RATE,
	TAX_INCLUSIVE_FLAG,
	EFFECTIVE_START_DATE,
	EFFECTIVE_END_DATE,
	IS_ACTIVE,
	CREATED_AT,
	SOURCE_SYSTEM,
	__IS_VALID,
	__FILE_NAME,
	__LOAD_TS
) target_lag = 'DOWNSTREAM' refresh_mode = INCREMENTAL initialize = ON_CREATE warehouse = COMPUTE_WH
 COMMENT='Silver layer cleansed tax master with deduplication and quality checks'
 as
SELECT
    TAX_CODE,
    UPPER(TRIM(TAX_TYPE)) AS TAX_TYPE,
    TAX_RATE,
    UPPER(TAX_INCLUSIVE_FLAG) AS TAX_INCLUSIVE_FLAG,
    EFFECTIVE_START_DATE,
    EFFECTIVE_END_DATE,
    UPPER(IS_ACTIVE) AS IS_ACTIVE,
    CREATED_AT,
    SOURCE_SYSTEM,
    CASE
        WHEN TAX_CODE IS NULL THEN FALSE
        WHEN TAX_TYPE IS NULL OR TRIM(TAX_TYPE) = '' THEN FALSE
        WHEN TAX_RATE IS NULL OR TAX_RATE < 0 OR TAX_RATE > 1 THEN FALSE
        WHEN TAX_INCLUSIVE_FLAG NOT IN ('Y', 'N') THEN FALSE
        WHEN IS_ACTIVE NOT IN ('Y', 'N') THEN FALSE
        WHEN EFFECTIVE_START_DATE IS NULL THEN FALSE
        WHEN EFFECTIVE_END_DATE < EFFECTIVE_START_DATE THEN FALSE
        ELSE TRUE
    END AS __IS_VALID,
    __FILE_NAME,
    __LOAD_TS
FROM SALES_DEV.BRONZE.TAX_MASTER
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY TAX_CODE
    ORDER BY __LOAD_TS DESC, __ROW_NUMBER DESC
) = 1;