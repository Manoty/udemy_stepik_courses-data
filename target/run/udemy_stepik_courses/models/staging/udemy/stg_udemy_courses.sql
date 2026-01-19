
  
  create view "udemy_stepik"."main"."stg_udemy_courses__dbt_tmp" as (
    -- models/staging/udemy/stg_udemy_courses.sql

with source as (

    select
        ï»¿index as course_slug,                -- keep as text
        title,
        description,
        difficulty,
        certificate_available,
        students,
        price,
        rating,
        reviews_count,
        source,
        course
    from "udemy_stepik"."main"."udemy_courses_data"

)

select *
from source
  );
