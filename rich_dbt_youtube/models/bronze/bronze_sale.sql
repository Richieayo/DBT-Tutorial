{{ config(materialized='view')}}

with ordered_sales as (
    select
        *,
        row_number() over (
            partition by sales_id 
            -- Replace 'ordered_at' with your actual timestamp or identity column if available
            order by sales_id 
        ) as rn
    from {{ source('source', 'fact_sales') }}
    where sales_id is not null 
      and trim(sales_id) != ''
)

select 
    -- List your columns explicitly here instead of * to exclude the 'rn' column
    * from ordered_sales
where rn = 1