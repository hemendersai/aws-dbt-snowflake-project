SELECT
    GOLD_obt.BOOKING_ID,
    GOLD_obt.LISTING_ID,
    GOLD_obt.HOST_ID,
    GOLD_obt.BOOKING_DATE,
    GOLD_obt.TOTAL_AMOUNT,
    GOLD_obt.SERVICE_FEE,
    GOLD_obt.CLEANING_FEE,
    GOLD_obt.BOOKING_STATUS,
    GOLD_obt.CREATED_AT AS BOOKING_CREATED_AT,
    DIM_listings.DBT_SCD_ID AS LISTING_DIM_KEY,
    DIM_hosts.DBT_SCD_ID AS HOST_DIM_KEY
FROM {{ ref('obt') }} AS GOLD_obt
LEFT JOIN {{ ref('dim_listings') }} AS DIM_listings
    ON GOLD_obt.LISTING_ID = DIM_listings.LISTING_ID
LEFT JOIN {{ ref('dim_hosts') }} AS DIM_hosts
    ON GOLD_obt.HOST_ID = DIM_hosts.HOST_ID
