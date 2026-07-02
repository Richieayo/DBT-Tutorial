WITH dedup_query as
(
SELECT
    *,
    ROW_NUMBER() over (PARTITION BY id ORDER BY updateDate DESC) as deduplication_id
FROM 
    {{ source('source', 'items') }}

)

SELECT
    id, name, category, updateDate
FROM
    dedup_query
WHERE
    deduplication_id = 1