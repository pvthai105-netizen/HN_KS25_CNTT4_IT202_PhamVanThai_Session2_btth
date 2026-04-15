create database book_management;
use book_management;
create table BOOK(
	bookID char(5) primary key,
    nameBook varchar(200) not null,
    quantity int check(quantity >= 0),
    rent decimal(10,2) default 5000
);

create table BORROW_BOOKS(
	borrowID int auto_increment primary key,
    bookID char(5) not null,
    borrowDate datetime default current_timestamp,
    foreign key (bookID) references BOOk(bookID)
);



select * from BOOK;
-- thêm cột ngày nhập 
alter table BOOK
add NgayNhap datetime default current_timestamp;


