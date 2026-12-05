{{ config(materialized='view') }}
 
select
    transakcja_id,
    pracownik_id,
    data_transakcji,
    projekt,
    typ_transakcji,
    godziny,
    stawka_godzinowa,
    kwota,
    waluta
from {{ source('raw_parquet', 'raw_transakcje') }}