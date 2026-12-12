create database if not exists library_db character set utf8mb4 collate utf8mb4_unicode_ci;
use library_db;

create table roles (
    role_id int auto_increment primary key,
    role_name varchar(50) not null unique
) engine=innodb default charset=utf8mb4 collate=utf8mb4_unicode_ci;

create table users (
    user_id int auto_increment primary key,
    username varchar(50) not null unique,
    email varchar(100) not null unique,
    password_hash varchar(255) not null,
    role_id int not null,
    created_at timestamp not null default current_timestamp,
    constraint fk_users_role 
        foreign key (role_id) references roles(role_id)
        on update cascade
) engine=innodb default charset=utf8mb4 collate=utf8mb4_unicode_ci;

create table books (
    book_id int auto_increment primary key,
    title varchar(255) not null,
    author varchar(255) not null,
    isbn varchar(20),
    year smallint unsigned,
    description text,
    created_at timestamp not null default current_timestamp
) engine=innodb default charset=utf8mb4 collate=utf8mb4_unicode_ci;

create table reservations (
    reservation_id int auto_increment primary key,
    user_id int not null,
    book_id int not null,
    reserved_at timestamp not null default current_timestamp,
    status enum('active', 'cancelled', 'fulfilled') not null default 'active',
    constraint fk_reservations_user 
        foreign key (user_id) references users(user_id)
        on update cascade,
    constraint fk_reservations_book 
        foreign key (book_id) references books(book_id)
        on update cascade
) engine=innodb default charset=utf8mb4 collate=utf8mb4_unicode_ci;

create table loans (
    loan_id int auto_increment primary key,
    user_id int not null,
    book_id int not null,
    reservation_id int null,
    loan_date timestamp not null default current_timestamp,
    due_date datetime not null,
    returned_at datetime null default null,
    constraint fk_loans_user 
        foreign key (user_id) references users(user_id)
        on update cascade,
    constraint fk_loans_book 
        foreign key (book_id) references books(book_id)
        on update cascade,
    constraint fk_loans_reservation 
        foreign key (reservation_id) references reservations(reservation_id)
        on update cascade
) engine=innodb default charset=utf8mb4 collate=utf8mb4_unicode_ci;

insert into roles (role_id, role_name) values (1, 'member'), (2, 'librarian');