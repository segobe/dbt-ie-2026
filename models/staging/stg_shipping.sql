with source as (
    select * from {{ source('raw', 'shipping') }}
),

renamed as (
    select
        order_id,
        carrier,
        tracking_number,
        shipping_method,
        shipping_status,
        cast(shipping_cost as decimal(18, 2)) as shipping_cost,
        weight_kg,
        cast(ship_date as date) as shipped_on,
        cast(estimated_delivery as date) as estimated_delivery_on,
        cast(actual_delivery as date) as delivered_on
    from source
)

select * from renamed
