
version: 2

sources:
  - name: SOURCE_TABLE_NAME
    database: PHARMA_MARKET_DEV
    schema: DBT_DEV

    tables:
      - name: RAW_CUSTOMERDATA
      - name: RAW_ORDERS

