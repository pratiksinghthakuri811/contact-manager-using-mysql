create database contactbook;
use contactbook;

create table contacts (
    contact_id int primary key auto_increment,
    name varchar(100),
    phone varchar(20),
    email varchar(100),
    city varchar(50)
);

delimiter //

create procedure add_contact(
    in cname varchar(100),
    in cphone varchar(20),
    in cemail varchar(100),
    in ccity varchar(50)
)
begin
    if cname = '' or cphone = '' then
        select 'name and phone cannot be empty';
    else
        insert into contacts(name, phone, email, city)
        values(cname, cphone, cemail, ccity);

        select last_insert_id() as contact_id,
        'contact added successfully' as message;
    end if;
end //

delimiter ;

delimiter //

create procedure search_contact(
    in searchname varchar(100)
)
begin
    select * from contacts
    where name like concat('%', searchname, '%');
end //

delimiter ;

delimiter //

create procedure update_phone(
    in cid int,
    in newphone varchar(20)
)
begin
    if exists (select * from contacts where contact_id = cid) then

        update contacts
        set phone = newphone
        where contact_id = cid;

        select 'phone updated successfully';

    else
        select 'contact not found';
    end if;
end //

delimiter ;

delimiter //

create procedure delete_contact(
    in cid int
)
begin
    if exists (select * from contacts where contact_id = cid) then

        delete from contacts
        where contact_id = cid;

        select 'contact deleted successfully';

    else
        select 'contact not found';
    end if;
end //

delimiter ;

call add_contact('ram sharma','9841000001','ram@gmail.com','kathmandu');

call search_contact('ram');

call update_phone(1,'9800000000');

call delete_contact(1);