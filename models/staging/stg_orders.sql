with source as (
    select * from {{ source('raw', 'orders') }}
),

renamed as (
    select
        order_id,
        customer_id,
        shipping_address_id,
        billing_address_id,
        status as order_status,
        payment_method,
        currency,
        coupon_code,
        cast(subtotal as decimal(18, 2)) as subtotal,
        cast(tax_amount as decimal(18, 2)) as tax_amount,
        cast(shipping_cost as decimal(18, 2)) as shipping_cost,
        cast(discount_amount as decimal(18, 2)) as discount_amount,
        cast(total_amount as decimal(18, 2)) as total_amount,
        cast(order_date as timestamp) as ordered_at
    from source
)

select * from renamed
