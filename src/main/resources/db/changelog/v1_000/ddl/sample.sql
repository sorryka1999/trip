--liquibase formatted sql

create table app_user (
    id              bigserial           primary key,
    phone           varchar(9)          not null    unique,
    register_time   timestamp           not null,
    first_name      varchar(63),
    last_name       varchar(63),
    gender          varchar(6),
    birth_date      date,
    latitude        double precision,
    longitude       double precision,
    otp_code        varchar(6)          not null,
    otp_time        timestamp           not null,
    otp_code_times  smallint            not null,
    otp_check_times smallint            not null,
    is_blocked      boolean             not null,
    is_closed       boolean             not null
);

create table user_role (
    id              bigserial           primary key,
    user_role       varchar(31)         not null,
    user_id         bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  unique_user_role_user_id
        unique (user_role, user_id)
);

create table bank_card (
    id              bigserial           primary key,
    card_name       varchar(63)         not null,
    card_token      varchar(380)        not null,
    card_number     varchar(16)         not null,
    card_expiry     varchar(5)          not null,
    color           bigint              not null,
    otp_expiry_time timestamp           not null,
    otp_check_times smallint            not null,
    is_verified     boolean             not null,
    user_id         bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict
);

create table favorite_sport (
    id              bigserial           primary key,
    sport_name      varchar(63)         not null,
    user_id         bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  unique_favorite_sport
        unique (sport_name, user_id)
);

create table facility (
    id              bigserial           primary key,
    facility_type   varchar(31)         not null,
    create_time     timestamp           not null,
    bank_account    varchar(63)         not null,
    commission      smallint            not null,
    balance         numeric             not null,
    address_uz      varchar(127)        not null,
    address_ru      varchar(127)        not null,
    latitude        double precision    not null,
    longitude       double precision    not null,
    name_uz         varchar(127)        not null,
    name_ru         varchar(127)        not null,
    desc_uz         varchar(510),
    desc_ru         varchar(510),
    time_start      smallint            not null,
    time_end        smallint            not null,
    phone           varchar(9),
    attribute_set   varchar,
    forbidden_set   varchar,
    logo_name       varchar(36),
    image_name      varchar(63),
    avg_rate        double precision,
    lowest_price    double precision,
    highest_price   double precision,
    is_for_women    boolean             not null,
    is_enabled      boolean             not null,
    is_active       boolean             not null,
    provider        bigint              not null,
    constraint  user_fkey
        foreign key (provider)
        references app_user (id) match simple
        on update restrict
        on delete restrict
);

create table facility_client (
    id              bigserial           primary key,
    rate            smallint,
    is_favorite     boolean,
    user_id         bigint              not null,
    facility_id     bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict,
    constraint  unique_facility_client
        unique (facility_id, user_id)
);

create table assistant (
    id              bigserial           primary key,
    user_id         bigint              not null,
    facility_id     bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict,
    constraint  unique_assistant
        unique (facility_id, user_id)
);

create table assistant_permission (
    id              bigserial           primary key,
    permission      varchar(31)         not null,
    assistant_id    bigint              not null,
    constraint  assistant_fkey
        foreign key (assistant_id)
        references assistant (id) match simple
        on update restrict
        on delete restrict,
    constraint  unique_permission
        unique (permission, assistant_id)
);

create table facility_image (
    id              bigserial           primary key,
    image_name      varchar(63)         not null,
    facility_id     bigint              not null,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict
);

create table fitness_ticket (
    id              bigserial           primary key,
    name_uz         varchar(127)        not null,
    name_ru         varchar(127)        not null,
    desc_uz         varchar(510)        not null,
    desc_ru         varchar(510)        not null,
    duration        smallint            not null,
    times           smallint            not null,
    is_unlimited    boolean             not null,
    gender          varchar(6)          not null,
    time_start      smallint            not null,
    time_end        smallint            not null,
    price           numeric             not null,
    disc_rate       smallint,
    disc_start_date date,
    disc_end_date   date,
    is_disc_active  boolean             not null,
    is_active       boolean             not null,
    facility_id     bigint              not null,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict
);

create table fitness_subs (
    id              bigserial           primary key,
    purchase_time   timestamp           not null,
    end_date        date                not null,
    times_left      smallint            not null,
    is_unlimited    boolean             not null,
    price           numeric             not null,
    provider_disc   smallint,
    provider_price  numeric             not null,
    admin_disc      smallint,
    admin_price     numeric             not null,
    is_active       boolean             not null,
    client          bigint              not null,
    facility_id     bigint              not null,
    ticket_id       bigint              not null,
    constraint  client_fkey
        foreign key (client)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  fitness_ticket_fkey
        foreign key (ticket_id)
        references fitness_ticket (id) match simple
        on update restrict
        on delete restrict
);

create table fitness_visit (
    id              bigserial           primary key,
    visit_time      timestamp           not null,
    subs_id         bigint              not null,
    constraint  fitness_subs_fkey
        foreign key (subs_id)
        references fitness_subs (id) match simple
        on update restrict
        on delete restrict
);

create table football_field (
    id              bigserial           primary key,
    name_uz         varchar(127)        not null,
    name_ru         varchar(127)        not null,
    desc_uz         varchar(510)        not null,
    desc_ru         varchar(510)        not null,
    hourly_price    numeric             not null,
    disc_rate       smallint,
    disc_start_date date,
    disc_end_date   date,
    is_disc_active  boolean             not null,
    is_active       boolean             not null,
    facility_id     bigint              not null,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict
);

create table football_field_image (
    id              bigserial           primary key,
    image_name      varchar(63)         not null,
    field_id        bigint              not null,
    constraint  football_field_fkey
        foreign key (field_id)
        references football_field (id) match simple
        on update restrict
        on delete restrict
);

create table football_match (
    id              bigserial           primary key,
    purchase_time   timestamp           not null,
    match_date      date                not null,
    time_start      smallint            not null,
    time_end        smallint            not null,
    price           numeric             not null,
    provider_disc   smallint,
    provider_price  numeric             not null,
    admin_disc      smallint,
    admin_price     numeric             not null,
    is_manual_book  boolean             not null,
    client          bigint              not null,
    facility_id     bigint              not null,
    field_id        bigint              not null,
    constraint  client_fkey
        foreign key (client)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  football_field_fkey
        foreign key (field_id)
        references football_field (id) match simple
        on update restrict
        on delete restrict
);

create table pool_ticket (
    id              bigserial           primary key,
    type            varchar(15)         not null,
    name_uz         varchar(127)        not null,
    name_ru         varchar(127)        not null,
    desc_uz         varchar(510)        not null,
    desc_ru         varchar(510)        not null,
    duration        smallint            not null,
    times           smallint,
    is_unlimited    boolean,
    minutes         smallint,
    gender          varchar(6)          not null,
    time_start      smallint            not null,
    time_end        smallint            not null,
    price           numeric             not null,
    disc_rate       smallint,
    disc_start_date date,
    disc_end_date   date,
    is_disc_active  boolean             not null,
    is_active       boolean             not null,
    facility_id     bigint              not null,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict
);

create table pool_subs (
    id              bigserial           primary key,
    purchase_time   timestamp           not null,
    end_date        date                not null,
    times_left      smallint,
    is_unlimited    boolean,
    minutes_left    smallint,
    price           numeric             not null,
    provider_disc   smallint,
    provider_price  numeric             not null,
    admin_disc      smallint,
    admin_price     numeric             not null,
    is_active       boolean             not null,
    client          bigint              not null,
    facility_id     bigint              not null,
    ticket_id       bigint              not null,
    constraint  client_fkey
        foreign key (client)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  pool_ticket_fkey
        foreign key (ticket_id)
        references pool_ticket (id) match simple
        on update restrict
        on delete restrict
);

create table pool_visit (
    id              bigserial           primary key,
    visit_time      timestamp,
    start_time      timestamp,
    end_time        timestamp,
    subs_id         bigint              not null,
    constraint  pool_subs_fkey
        foreign key (subs_id)
        references pool_subs (id) match simple
        on update restrict
        on delete restrict
);

create table facility_transaction (
    id              bigserial           primary key,
    amount          numeric             not null,
    trans_time      timestamp           not null,
    is_purchase     boolean             not null,
    receipt_file    varchar(63),
    receipt_id      varchar(24),
    price           numeric,
    provider_disc   smallint,
    provider_price  numeric,
    admin_disc      smallint,
    admin_price     numeric,
    commission      smallint,
    profit          numeric,
    facility_id     bigint              not null,
    fitness_ticket  bigint,
    football_field  bigint,
    pool_ticket     bigint,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict,
    constraint  fitness_ticket_fkey
        foreign key (fitness_ticket)
        references fitness_ticket (id) match simple
        on update restrict
        on delete restrict,
    constraint  football_field_fkey
        foreign key (football_field)
        references football_field (id) match simple
        on update restrict
        on delete restrict,
    constraint  pool_ticket_fkey
        foreign key (pool_ticket)
        references pool_ticket (id) match simple
        on update restrict
        on delete restrict
);

create table story_topic (
    id              bigserial           primary key,
    title_uz        varchar(15)         not null,
    title_ru        varchar(15)         not null,
    is_for_provider boolean             not null,
    is_for_client   boolean             not null,
    updated_at      timestamp           not null,
    logo_name       varchar(63)
);

create table story_page (
    id              bigserial           primary key,
    desc_uz         varchar(510)        not null,
    desc_ru         varchar(510)        not null,
    is_internal     boolean             not null,
    facility_id     bigint,
    external_link   varchar(510),
    image_name_uz   varchar(63),
    image_name_ru   varchar(63),
    created_at      timestamp           not null,
    story_topic_id  bigint              not null,
    constraint  story_topic_fkey
        foreign key (story_topic_id)
        references story_topic (id) match simple
        on update restrict
        on delete restrict
);

create table story_view (
    id              bigserial           primary key,
    story_page_id   bigint              not null,
    user_id         bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict
);

create table banner (
    id              bigserial           primary key,
    title_uz        varchar(15)         not null,
    title_ru        varchar(15)         not null,
    desc_uz         varchar(510)        not null,
    desc_ru         varchar(510)        not null,
    is_internal     boolean             not null,
    facility_id     bigint,
    external_link   varchar(510),
    image_name_uz   varchar(63),
    image_name_ru   varchar(63),
    created_at      timestamp           not null,
    is_active       boolean             not null
);

create table meta_data (
    id              bigserial           primary key,
    is_force        boolean             not null,
    mobile_version  varchar(15)         not null,
    is_tech_work    boolean             not null
);

create table assistant_activity (
    id              bigserial           primary key,
    done_at         timestamp           not null,
    activity_uz     varchar             not null,
    activity_ru     varchar             not null,
    user_id         bigint              not null,
    facility_id     bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict,
    constraint  facility_fkey
        foreign key (facility_id)
        references facility (id) match simple
        on update restrict
        on delete restrict
);

create table admin_discount (
    id              bigserial           primary key,
    rate            smallint            not null,
    start_date      date                not null,
    end_date        date                not null,
    facility_type   varchar(31),
    is_active       boolean             not null
);

create table user_device (
    id              bigserial           primary key,
    token           varchar(510)        not null,
    user_id         bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict
);

create table notification (
    id              bigserial           primary key,
    created_at      timestamp           not null,
    title_uz        varchar(63)         not null,
    title_ru        varchar(63)         not null,
    message_uz      varchar(510)        not null,
    message_ru      varchar(510)        not null,
    user_role       varchar(31)         not null,
    is_viewed       boolean             not null,
    user_id         bigint              not null,
    constraint  user_fkey
        foreign key (user_id)
        references app_user (id) match simple
        on update restrict
        on delete restrict
);
