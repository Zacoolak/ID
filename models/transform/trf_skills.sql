{{ config(materialized='view') }}
 
select

    p.`_id` as pracownik_id,

    s.umiejetnosc,

    s.lata_doswiadczenia

from {{ source('raw_mongo', 'raw_pracownicy') }} as p

cross join unnest([

    struct(

        'Java' as umiejetnosc,

        p.Doswiadczenie.Java as lata_doswiadczenia

    ),

    struct(

        'C++' as umiejetnosc,

        p.Doswiadczenie.`C++` as lata_doswiadczenia

    ),

    struct(

        'MongoDB' as umiejetnosc,

        p.Doswiadczenie.MongoDB as lata_doswiadczenia

    ),

    struct(

        'C#' as umiejetnosc,

        p.Doswiadczenie.`C#` as lata_doswiadczenia

    ),

    struct(

        'Python' as umiejetnosc,

        p.Doswiadczenie.Python as lata_doswiadczenia

    ),

    struct(

        'Angular' as umiejetnosc,

        p.Doswiadczenie.Angular as lata_doswiadczenia

    ),

    struct(

        'Elixir' as umiejetnosc,

        p.Doswiadczenie.Elixir as lata_doswiadczenia

    ),

    struct(

        'Robot' as umiejetnosc,

        p.Doswiadczenie.Robot as lata_doswiadczenia

    ),

    struct(

        'Selenium' as umiejetnosc,

        p.Doswiadczenie.Selenium as lata_doswiadczenia

    ),

    struct(

        'SapERP' as umiejetnosc,

        p.Doswiadczenie.SapERP as lata_doswiadczenia

    )

]) as s

where s.lata_doswiadczenia is not null
 