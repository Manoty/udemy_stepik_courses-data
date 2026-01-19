with raw as (
    select *
    from {{ ref('udemy_courses_data') }}
)

select
    cast(index as int) as index,
    title,
    description,
    difficulty,
    certificate_available,
    cast(regexp_replace(students, '[^0-9]', '') as int) as students,
    cast(regexp_replace(price, '[^0-9.]', '') as float) as price,
    cast(replace(rating, ',', '.') as float) as rating,
    cast(reviews_count as int) as reviews_count,
    source,
    course
from raw
