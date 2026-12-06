-- Таблица фактов по продажам
do $$
begin
    begin
        drop table if exists olap_v2.fact_sales_report;

        create table olap_v2.fact_sales_report (
            id bigint primary key, -- Код
            time_id bigint, -- Код временного отрезка
            organization_id bigint, -- Код организации
            storage_id bigint, -- Код склада
            product_id bigint, -- Код продукции
            range_id bigint, -- Код единицы измерения
            quantity numeric, -- Общее количество
            amount numeric -- Общая сумма
        );

        comment on table olap_v2.fact_sales_report is 'Факты по продажам';

        comment on column olap_v2.fact_sales_report.id is 'Код';
        comment on column olap_v2.fact_sales_report.time_id is 'Код временного отрезка';
        comment on column olap_v2.fact_sales_report.organization_id is 'Код организации';
        comment on column olap_v2.fact_sales_report.storage_id is 'Код склада';
        comment on column olap_v2.fact_sales_report.product_id is 'Код продукции';
        comment on column olap_v2.fact_sales_report.range_id is 'Код единицы измерения';
        comment on column olap_v2.fact_sales_report.quantity is 'Общее количество';
        comment on column olap_v2.fact_sales_report.amount is 'Общая сумма';

        -- Связь с временными отрезками
        alter table olap_v2.fact_sales_report
        add foreign key (time_id) references olap_v2.dim_months(id);

        -- Связь со складами
        alter table olap_v2.fact_sales_report
        add foreign key (storage_id) references olap_v2.dim_storages(id);

        -- Связь с продукцией
        alter table olap_v2.fact_sales_report
        add foreign key (product_id) references olap_v2.dim_products(id);

        -- Связь с единицами измерения
        alter table olap_v2.fact_sales_report
        add foreign key (range_id) references olap_v2.dim_ranges(id);
    end;

    -- Таблица фактов по персоналу
    begin
        drop table if exists olap_v2.fact_personnel;

        create table olap_v2.fact_personnel (
            id bigint primary key, -- Код
            time_id bigint, -- Код временного отрезка
            personnel_id bigint, -- Код сотрудника
            job_id bigint, -- Код должности
            work_hours numeric, -- Количество рабочих часов
            work_days bigint -- Количество рабочих дней
        );

        comment on table olap_v2.fact_personnel is 'Факты по персоналу';

        comment on column olap_v2.fact_personnel.id is 'Код';
        comment on column olap_v2.fact_personnel.time_id is 'Код временного отрезка';
        comment on column olap_v2.fact_personnel.personnel_id is 'Код сотрудника';
        comment on column olap_v2.fact_personnel.job_id is 'Код должности';
        comment on column olap_v2.fact_personnel.work_hours is 'Количество рабочих часов';
        comment on column olap_v2.fact_personnel.work_days is 'Количество рабочих дней';

        -- Связь с временными отрезками
        alter table olap_v2.fact_personnel
        add foreign key (time_id) references olap_v2.dim_months(id);

        -- Связь с персоналом
        alter table olap_v2.fact_personnel
        add foreign key (personnel_id) references olap_v2.dim_personnel(id);
    end;
end $$;

-- Проверка
select * from olap_v2.fact_sales_report;
select * from olap_v2.fact_personnel;
