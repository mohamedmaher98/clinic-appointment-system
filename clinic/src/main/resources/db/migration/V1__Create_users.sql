create table users(

id bigserial primary key,
user_name varchar not null unique,
role varchar(15) not null check(role in ('DOCTOR','RECEPTIONIST')) ,
password_hash varchar  not null,
created_at timestamp default now(),
active boolean default true
)