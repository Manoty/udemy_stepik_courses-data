with raw as (
    select *
    from {{ ref('stepik_courses_data') }}
)

select
    cast(index as int) as index,
    title,
    description,
    difficulty,
    certificate_available,
    cast(students_count as int) as students_count,
    cast(price as float) as price,
    cast(rating as float) as rating,
    cast(reviews_count as int) as reviews_count,
    source,
    course
from raw
