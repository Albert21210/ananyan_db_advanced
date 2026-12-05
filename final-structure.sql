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
            ticket_number bigint, -- Номер чека
            ticket_date timestamp, -- Дата продажи
            range_name text, -- Единица измерения
            quantity numeric, -- Количество
            price numeric, -- Цена
            amount numeric -- Сумма
        );

        comment on table olap_v2.fact_sales_report is 'Факты по продажам';

        comment on column olap_v2.fact_sales_report.id is 'Код';
        comment on column olap_v2.fact_sales_report.time_id is 'Код временного отрезка';
        comment on column olap_v2.fact_sales_report.organization_id is 'Код организации';
        comment on column olap_v2.fact_sales_report.storage_id is 'Код склада';
        comment on column olap_v2.fact_sales_report.product_id is 'Код продукции';
        comment on column olap_v2.fact_sales_report.ticket_number is 'Номер чека';
        comment on column olap_v2.fact_sales_report.ticket_date is 'Дата продажи';
        comment on column olap_v2.fact_sales_report.range_name is 'Единица измерения';
        comment on column olap_v2.fact_sales_report.quantity is 'Количество';
        comment on column olap_v2.fact_sales_report.price is 'Цена';
        comment on column olap_v2.fact_sales_report.amount is 'Сумма';

        -- Связь с временными отрезками
        alter table olap_v2.fact_sales_report
        add foreign key (time_id) references olap_v2.dim_months(id);

        -- Связь со складами
        alter table olap_v2.fact_sales_report
        add foreign key (storage_id) references olap_v2.dim_storages(id);

        -- Связь с продукцией
        alter table olap_v2.fact_sales_report
        add foreign key (product_id) references olap_v2.dim_products(id);
    end;

    -- Таблица фактов по персоналу
    begin
        drop table if exists olap_v2.fact_personnel;

        create table olap_v2.fact_personnel (
            id bigint primary key, -- Код
            time_id bigint, -- Код временного отрезка
            personnel_id bigint, -- Код сотрудника
            job_id bigint, -- Код должности
            start_date timestamp, -- Начало работы
            stop_date timestamp, -- Окончание работы
            work_hours interval, -- Продолжительность работы
            manual_hours numeric -- Скорректированное время
        );

        comment on table olap_v2.fact_personnel is 'Факты по персоналу';

        comment on column olap_v2.fact_personnel.id is 'Код';
        comment on column olap_v2.fact_personnel.time_id is 'Код временного отрезка';
        comment on column olap_v2.fact_personnel.personnel_id is 'Код сотрудника';
        comment on column olap_v2.fact_personnel.job_id is 'Код должности';
        comment on column olap_v2.fact_personnel.start_date is 'Начало работы';
        comment on column olap_v2.fact_personnel.stop_date is 'Окончание работы';
        comment on column olap_v2.fact_personnel.work_hours is 'Продолжительность работы';
        comment on column olap_v2.fact_personnel.manual_hours is 'Скорректированное время';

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