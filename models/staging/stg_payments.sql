with source as (
    select * from {{ source('raw', 'payments') }}
),

renamed as (
    select
        payment_id,
        order_id,
        customer_id,
        transaction_id,
        payment_method,
        payment_processor,
        card_last_four,
        status as payment_status,
        currency,
        cast(amount as decimal(18, 2)) as amount,
        cast(payment_date as timestamp) as paid_at
    from source
)

select * from renamed
