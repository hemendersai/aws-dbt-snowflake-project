SELECT
    GOLD_obt.BOOKING_ID,
    GOLD_obt.LISTING_ID,
    GOLD_obt.HOST_ID,
    GOLD_obt.BOOKING_DATE,
    GOLD_obt.TOTAL_AMOUNT,
    GOLD_obt.SERVICE_FEE,
    GOLD_obt.CLEANING_FEE,
    GOLD_obt.BOOKING_STATUS,
    GOLD_obt.CREATED_AT,
    DIM_listings.PROPERTY_TYPE,
    DIM_listings.ROOM_TYPE,
    DIM_listings.CITY,
    DIM_listings.COUNTRY,
    DIM_listings.ACCOMMODATES,
    DIM_listings.BEDROOMS,
    DIM_listings.BATHROOMS,
    DIM_listings.PRICE_PER_NIGHT,
    DIM_listings.PRICE_PER_NIGHT_TAG,
    DIM_listings.LISTING_CREATED_AT,
    DIM_hosts.HOST_NAME,
    DIM_hosts.HOST_SINCE,
    DIM_hosts.IS_SUPERHOST,
    DIM_hosts.RESPONSE_RATE,
    DIM_hosts.RESPONSE_RATE_QUALITY,
    DIM_hosts.HOST_CREATED_AT
FROM {{ ref('obt') }} AS GOLD_obt
LEFT JOIN {{ ref('dim_listings') }} AS DIM_listings
    ON GOLD_obt.LISTING_ID = DIM_listings.LISTING_ID
LEFT JOIN {{ ref('dim_hosts') }} AS DIM_hosts
    ON GOLD_obt.HOST_ID = DIM_hosts.HOST_ID
