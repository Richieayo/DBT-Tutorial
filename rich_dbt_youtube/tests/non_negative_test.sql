SELECT 
    *
FROM    
    {{ ref('bronze_sale') }}
WHERE 
    gross_amount < 0 and net_amount < 0