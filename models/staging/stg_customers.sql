with source as (
    select * from {{ source('raw', 'customers') }}
),

renamed as (
    select
        customer_id,
        first_name,
        last_name,
        email,
        phone,
        age,
        gender,
        country,
        state,
        city,
        customer_segment,
        is_active,
        cast(registration_date as date) as registered_on
        -- total_orders and total_spent are left out on purpose: they are
        -- stale pre-aggregates, so derive them from orders downstream
    from source
)

select * from renamed
