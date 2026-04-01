--liquibase formatted sql

create table area (
    id              bigserial           primary key,
    area_name       varchar(63)         not null,
    latitude        double precision    not null,
    longitude       double precision    not null
);
