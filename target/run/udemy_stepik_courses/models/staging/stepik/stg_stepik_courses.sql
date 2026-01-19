
  
  create view "udemy_stepik"."main"."stg_stepik_courses__dbt_tmp" as (
    with source as (

    select
        cast(index as integer)            as course_index,
        title,
        description,
        lower(difficulty)                 as difficulty,
        cast(certificate_available as boolean) as certificate_available,
        cast(students_count as bigint)    as students_count,
        cast(price as double)             as price,
        cast(rating as double)             as rating,
        cast(reviews_count as bigint)     as reviews_count,
        lower(source)                     as source,
        course
    from "udemy_stepik"."main"."stepik_courses_data"

)

select *
from source
  );
