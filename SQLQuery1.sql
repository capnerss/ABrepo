create database TartuA

create table Workarea
(
workareaID int not null primary key,
name nvarchar(50),
place nvarchar(30),
phonenumber nvarchar(30),
description nvarchar(100) ,
)

create table Doctor
(
workerID int not null primary key,
name nvarchar(50),
workareaname nvarchar(20),
phonenumber nvarchar(30),
description nvarchar(100) ,
workareaID int not null foreign key references Workarea(workareaID),
)


create table Patsient
(
isikukood int not null primary key,
name nvarchar(50),
birthdate datetime2,
phonenumber nvarchar(30),
aadress nvarchar(50),
description nvarchar(100) ,

)


create table Visit
(
visitID int not null primary key,
visitdate datetime2,
description nvarchar(100) ,
visitdoctor int not null foreign key references Doctor(workerID),
visitpatsient int not null foreign key references Patsient(isikukood),
)




create table Cure
(
cureid int not null primary key,
curename nvarchar(50),
curesubstance nvarchar(50),
amount float(10),
description nvarchar(100) ,
)

create procedure spGetDoctors
as begin
	select name, workareaname from Doctor
end

exec spGetDoctors

INSERT INTO Workarea(workareaID, name, place, phonenumber, description)  
VALUES (1, 'DrHouseDP', '301', '+372 343434', 'terapia');
INSERT INTO Workarea(workareaID, name, place, phonenumber, description)  
VALUES (2, 'DrKertisDP', '301', '+372 343434', 'heropractice');
INSERT INTO Workarea(workareaID, name, place, phonenumber, description)  
VALUES (3, 'DrStoneDP', '301', '+372 343434', 'ambulance');
select * from Workarea

INSERT INTO Doctor(workerID, name,  workareaname, phonenumber, description, workareaID)  
VALUES (1, 'DrStone', 'head', '+372 343434', 'head of dp', 3);

select * from Doctor

INSERT INTO Patsient(isikukood, name,  birthdate, phonenumber,  aadress, description)  
VALUES (372772727, 'Flinstone', GETDATE(), '+372 343234', 'talliin a 1', 'strange');

select * from Patsient

INSERT INTO Visit(visitID, visitdate, description, visitdoctor, visitpatsient)  
VALUES (3727, GETDATE(), 'health check', 1, 372772727);

select * from Visit

select e.description, visitdate, D.name
from Visit as E
join Doctor as D on D.workerID = E.visitdoctor

select e.description, visitdate, P.name
from Visit as E
join Patsient as P on P.isikukood = E.visitpatsient

select d.name, W.name as Departmentname
from Doctor as D
join Workarea as W on w.workareaID = D.workareaID
