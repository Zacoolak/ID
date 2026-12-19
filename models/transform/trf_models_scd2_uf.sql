-- użycie SCD typu 2 jako bazy
with base as (

    select * except (models_sk)
        from {{ ref('trf_models_scd2') }}

        ),

        -- generowanie zakresu dat na podstawie minimalnej i maksymalnej wartości valid_from z SCD typu 2
        dates as (

            select day
                from unnest((
                        select generate_date_array(min(valid_from), max(valid_from))
                                from base
                                    )) as day

                                    )

                                    select
                                        base.*,
                                            dates.day as reference_date
                                            from base
                                            join dates
                                                on dates.day between base.valid_from and coalesce(base.valid_to, current_date())