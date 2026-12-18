with source as (
    select * from {{ source('raw', 'products') }}
),

renamed as (
    select
        product_id,
        category_id,
        supplier_id,
        product_name,
        description as product_description,
        sku,
        barcode,
        status as product_status,
        is_featured,
        cast(price as decimal(18, 2)) as price,
        cast(cost as decimal(18, 2)) as unit_cost,
        weight_kg,
        dimensions_cm,
        cast(created_date as date) as created_on
    from source
)

select * from renamed
