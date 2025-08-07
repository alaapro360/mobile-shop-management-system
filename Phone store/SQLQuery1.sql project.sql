create Database agentPhons;       /*database create */
select * from sys.tables;

--create tables--
--1--
create table Vender
(
v_id varchar(10) primary key,
v_name varchar(20)  not null,
v_location varchar(20) not null
);
--2--
create table BRANCH
(
BR_name varchar(20) not null,
BR_location varchar(20) not null,
BR_email varchar(35),
BR_phone char(9) unique,
BR_code varchar(10),
constraint BR_pk primary key(BR_email),
constraint v_BR_fk foreign key(BR_code) references vender(v_id)
);
--3--
create table EMPLOYEE(
EM_id int primary key,
F_name varchar(12) not null,
L_name varchar(12) not null,
B_date date not null,
EM_ph varchar(9) unique,
Salary int not null,
EM_code varchar(35),
constraint salary_ch check(Salary <= 300000 ),
constraint BR_EM_fk foreign key(EM_code) references BRANCH(BR_email)
);
alter table EMPLOYEE drop constraint salary_ch check (Salary); 
--4--
create table CUSTOMER(
cu_id varchar(10),
cu_name varchar(10) not null,
cu_ph char(9) unique,
constraint CU_pk primary key(cu_id)
);
--5--
create table PHONE(
serial_id varchar(10) primary key,
company varchar(10) not null,
release_date date, 
category varchar(10),
model varchar(40) not null, 
RAM varchar(10) not null,
f_camera varchar(10),
b_camera varchar(10),
storeg varchar(20) not null,
screen_size varchar(15),
price numeric(6,3) not null,
Br_PH varchar(35),
CU_PH varchar(10),
constraint BR_PH_fk foreign key(Br_PH) references BRANCH(BR_email),
constraint CU_PH_fk foreign key(CU_PH) references  CUSTOMER(cu_id)
);
alter table PHONE add total int ; 
--6--
create table PHONE_COLOR
(
color varchar(30),
ph_color varchar(10) not null,
constraint Co_PH_fk foreign key(ph_color) references PHONE(serial_id) 
);
--7--
create table DEPENDENT(
Dep_name varchar(10) not null,
sex char(1) not null,
Bdate date not null,
relationship varchar(15) not null, 
Essn int not null,
constraint EM_DP_fk foreign key(Essn) references employee(EM_id)
);

--create insert procedure--
--1--
create proc ins_ven
(
@v_id varchar(10),
@v_name varchar(20),
@v_location varchar(20)
)
as 
begin
insert into Vender values (@v_id,
@v_name,
@v_location)
end
go
exec ins_ven'129','huwawe','franch'
exec ins_ven'654','apple','america'
exec ins_ven'123','samsung','canada'
delete from vender where v_id='126';
select * from vender
--2--
create proc ins_brn
(
@BR_name varchar(20),
@BR_location varchar(20),
@BR_email varchar(35),
@BR_phone char(9),
@BR_code varchar(10))
as 
begin
insert into BRANCH values(@BR_name,
@BR_location,
@BR_email,
@BR_phone,
@BR_code)
end
go
exec ins_brn 'APPLE 2', 'taiz', 'apple2_sanaa@gmail.com', '777777870', '129'
exec ins_brn 'SAMSUNG 1', 'Sanaa', 'samsung_sanaa@gmail.com', '777700011','129'
exec ins_brn 'HUAWEI 1', 'Aden', 'huawei_aden@gmail.com', '777660088','129'
alter table BRANCH alter column BR_phone int;
select * from BRANCH;
drop table BRANCH;
--3--
create proc ins_emp
(
@EM_id int,
@F_name varchar(12),
@L_name varchar(12),
@B_date date,
@EM_ph varchar(9),
@Salary int ,
@EM_code varchar(35),
@Bonus decimal (18,2))
as 
begin
insert into EMPLOYEE values(@EM_id ,
@F_name,@L_name,@B_date,@EM_ph,@Salary,@EM_code,@Bonus)
end
go
exec ins_emp 22001133,'khadija','mohammed','1998/04/21','775436548',140000,'huawei_aden@gmail.com',0.07
exec ins_emp 220011,'sara','ali','1999/07/22','773215548',155000,'huawei_aden@gmail.com',0.08
exec ins_emp 22001155,'elham','qais','2000/09/1','773299999',132000,'apple_sanaa@gmail.com',0.09
exec ins_emp 2200115,'eman','lais','2000/08/1','773000999',122000,'apple_sanaa@gmail.com',0.03
exec ins_emp 2200125,'saleh','lais','2000/02/1','788000999',125000,'apple_sanaa@gmail.com',0.04
alter table EMPLOYEE add Bonus decimal (18,2)
drop proc ins_emp
drop table EMPLOYEE;
select * from EMPLOYEE;
--4--
create proc ins_cus
(
@cu_id varchar(10),
@cu_name varchar(10),
@cu_ph char(9))
as 
begin
insert into CUSTOMER values(@cu_id ,@cu_name,@cu_ph )
end
go
----------------------------
exec ins_cus '54','basmalh',778264342
exec ins_cus '50','Alaa',778899766
exec ins_cus '51','Joman',77231766
exec ins_cus '52','Rashad',776543766
exec ins_cus '53','Rahaf',776543777
alter table CUSTOMER alter column cu_ph int;
select * from CUSTOMER;
drop table CUSTOMER;
alter table CUSTOMER alter column cu_ph int;
alter table CUSTOMER add  cu_num int;
--5--
alter proc ins_pho
(
@serial_id varchar(10),
@company varchar(10),
@release_date date, 
@category char,
@model varchar(40), 
@RAM int,
@f_camera varchar(10),
@b_camera varchar(10),
@storeg varchar(20),
@screen_size varchar(15),
@price money,
@Br_PH varchar(35),
@CU_PH varchar(10),
@total int)
as 
begin
insert into PHONE values(@serial_id,@company ,@release_date , @category,@model, @RAM,@f_camera ,@b_camera,@storeg ,@screen_size,@price,@Br_PH,@CU_PH,@total )
end
go
exec ins_pho '7791','Huawei','08/09/2022','A','HuaweiNovaY70',128,'4GB','2+5+48MB','8MB','6.75-inch',700,'huawei_aden@gmail.com','54'
exec ins_pho '8701','Apple','01/02/2023','S','AppleNovaY70',64,'4GB','2+5+48MB','8MB','6.75-inch',750,'apple_sanaa@gmail.com','54'
exec ins_pho '8801','Sumsong','01/02/2023','SA','AppleNovaY70',256,'4GB','2+5+48MB','8MB','6.75-inch',800,'apple_sanaa@gmail.com','53'
exec ins_pho '9801','Apple','09/01/2023','S','ultra25',400,'64GB','39+48MB','16MB','6.75-inch',1200,'apple_sanaa@gmail.com','54'
exec ins_pho '9991','Apple','01/01/2020','A','AppleNovaY70',400,'128GB','39+50MB','64MB','9.75-inch',3200,'apple_sanaa@gmail.com','54',3
exec ins_pho '2219','Apple','05/22/2020','A','AppleNovaY70',254,'128GB','39+50MB','64MB','9.75-inch',300,'apple_sanaa@gmail.com','54',5

alter table PHONE alter column RAM int;
alter table PHONE alter column price money;
alter table PHONE alter column category char;
select * from  PHONE ;
drop table PHONE;
--6--
create proc ins_phoc
(
@color char,
@ph_color varchar(10))
as 
begin
insert into PHONE_COLOR values(@color,@ph_color  )
end
go
exec ins_phoc 'BLACK','7791'
exec ins_phoc 'SKY','8801'
exec ins_phoc 'RED','8701'
exec ins_phoc 'blue','8801'
exec ins_phoc 'white','7791'
update PHONE_COLOR set color='BLACK' where color='B';                
delete from PHONE_COLOR where ph_color=8701;
select * from PHONE_COLOR;
drop table PHONE_COLOR;
alter table PHONE_COLOR alter column  color char;
alter table PHONE_COLOR alter column  color VARCHAR(5);
--7--
create proc ins_dept
(
@Dep_name varchar(10) ,
@sex char(1) ,
@Bdate date,
@relationship varchar(15), 
@Essn int )
as 
begin
insert into DEPENDENT values(@Dep_name,@sex ,@Bdate ,@relationship, @Essn )
end
go
exec ins_dept 'Alaa','F','01/01/2000','daughter',22001155
exec ins_dept 'Eiad','M','02/03/2003','son',220011
exec ins_dept 'sala','f','05/06/2001','daughter',22001155
exec ins_dept 'basam','m','09/01/1999','son',22001133
--------------
drop table DEPENDENT
select * from DEPENDENT;
Alter table DEPENDENT alter column Bdate varchar(20)
drop proc ins_dept
--create rules--
--1--
create rule vender_name as @name in ('samsung','apple','huwawe');
sp_bindrule vender_name , 'vender.v_name';
sp_unbindrule 'vender.v_name';
--2--
create rule custumer_id as @id between 1 and 9;
sp_bindrule  custumer_id,'CUSTOMER.cu_id';
sp_unbindrule 'CUSTOMER.cu_id'; áÍÐÝ Çá rule
--3--
create rule relase_D as @dayofrelase = getdate();
sp_bindrule relase_D ,'PHONE.release_date';
sp_unbindrule 'PHONE.release_date'; áÍÐÝ Çá rule

--create users--
create login Loolay with password ='000';
create user lolay_Y from login Loolay;
grant select on DEPENDENT to lolay_Y;
revoke select on DEPENDENT from lolay_A;
--alter user lolay_Y with name=lolay_L;
--grant select on DEPENDENT to lolay_L;
--alter login Loolay with name = lolo;
--alter login Loolay with password ='210';
GRANT select ON DEPENDENT TO lolay_Y;
Grant select,update(EM_id) on EMPLOYEE to lolay_Y;
Grant all ON CUSTOMER to lolay_Y;
GRANT SELECT ON PHONE TO Public;
revoke update ON DEPENDENT FROM lolay_Y;
GRANT update ON DEPENDENT TO public;
------------------------DDL-------------
select p.serial_id,Category,v_id,v_name
from PHONE P inner join vender v
on v.v_id=p.serial_id
order by p.serial_id ;
--create batches--
--batch work bounes--
if exists (select * from EMPLOYEE where F_name='Ahmed')
begin
update EMPLOYEE set Salary=Salary+(Salary/100*30)
end
else
print 'not bounes'
select * from EMPLOYEE
GO
---------------------------------------
select F_name , Salary , 'Replay'=case
when Salary>=25000 then
'more'
Else
'less'
End 
from EMPLOYEE
-------------------------------
WHILE (SELECT AVG(salary)+1 FROM EMPLOYEE)<300000
BEGIN
UPDATE EMPLOYEE
SET salary = salary + 1
IF (SELECT max(salary) +1 FROM EMPLOYEE) >377000
BREAK
ELSE
CONTINUE
END
--------------------------------------
DECLARE @count INT
SET @count=(SELECT COUNT(*) FROM EMPLOYEE)
IF (@count>5)
PRINT 'COUNT IS MORE THAN 5 EMPLOYEES'
ELSE
PRINT 'COUNT IS LESS THAN 5 EMPLOYEES'
------------------------------------
DECLARE @employee_name varchar(10) ,
@employee_salary money --int or money
set @employee_name=(select F_name from EMPLOYEE where EM_id=2200125)
set @employee_salary=(select Salary from EMPLOYEE where EM_id=2200125)
print 'my name is..'+(@employee_name)
print 'the salary is..'+str(@employee_salary)
-------------------------
select Dep_name , 'Gender'=CASE sex
WHEN 'm' THEN 'Male'
WHEN 'f' THEN 'Female' 
ELSE '....'
END
from DEPENDENT
--------------------------
--create fuctions--
create function employee_salary(@salary int)
returns int
as 
begin 
return (@salary*12)
end
select dbo.employee_salary(120000) as 'salary in one year';
-------------------------------------------
create  FUNCTION em ( @em  int )
RETURNS table
AS 
RETURN
(SELECT EM_id,F_name,Salary FROM EMPLOYEE  WHERE
EM_id=@em AND F_name like'%s%' and Salary between 300000 and 155000)
SELECT * from em (220011)
drop FUNCTION em;
select * from EMPLOYEE
----------------------------------------------------------
create function work (@work int)
returns @table table
(id int,names varchar(20)not null,age int not null)
as 
begin
insert @table
select Essn ,Dep_name, DATEDIFF (YYYY,(select Bdate from DEPENDENT where Essn=@work),GETDATE()) from DEPENDENT
where Essn=@work
return 
end
select* from dbo.work(220011)
--------------------------------
create FUNCTION emp1 ( @EY int  )
RETURNS table
 AS 
 RETURN
 ( SELECT UPPER(F_name) 
AS 'FIRST NAME IN CAPITAL LETTERS',    -- ÇáãæÙÝíä ÇÚÑÖ ÇáÇÓã ÇáÃæá ÈÍÑæÝ ßÈíÑÉ æÇáÇÓã ÇáÃÎíÑ ÈÍÑæÝ ÕÛíÑÉ   
LOWER(L_name) AS 
'LAST NAME IN SMALL LETTERS' FROM EMPLOYEE)

SELECT * from dbo.emp1 (22001133)
---------------------------------
create FUNCTION emp2( @PM int  )
RETURNS table
 AS 
RETURN
( SELECT * FROM DEPENDENT  WHERE DATEPART(YY,Bdate) > 2000)

SELECT * from dbo.emp2 (220011)
-----------------------------------
SELECT UPPER(cu_name) 
AS 
' NAME IN CAPITAL LETTERS',       
LOWER(cu_name) AS 
' NAME IN SMALL LETTERS' FROM CUSTOMER
------------------------------------------
--create trigger--
create trigger DB_ctreat_trig
on all server 
after create_database
as
Begin 
print 'DB IS CREATED'
End
create database  Store;
--------------------------
create trigger trig_cuins
on CUSTOMER
after insert 
as 
begin
select * from CUSTOMER
end
--------------------------
create trigger trig_2
on EMPLOYEE 
after UPDATE 
as
begin
select * from deleted
select * from inserted
end
update EMPLOYEE  set F_name='sara' where EM_id=220011
--------------------------------------------------------
create trigger trig_3
on database 
for drop_table
as
print 'table is deleted or removed'
--------------------------------------------------
create trigger trig_4
on database
for create_table 
as
print'The table created successfully'
----------------------
create  trigger  TA_create_trig
on all server 
after create_table
as
Begin 
print 'TABLE IS CREATED'
End
-------------------------------
create table stock (
 name_stock varchar(10) ,
 num_stock   int
);
drop table stock;
select * from stock;
---------------------------------
alter proc inser_triger
as
begin
insert into stock values ('phone1',101)
end
execute inser_triger;
--------------
create trigger insert_table_trig
on CUSTOMER
after insert
as
begin
print 'table is inserted'
select * FROM  CUSTOMER
End
---------------------------------
create trigger update_table_trig
on CUSTOMER
after update
as
Begin
print 'Table is updated'
select * from inserted
select * from deleted
End
SELECT * FROM CUSTOMER
---------------------------------
create proc delate table 
(@id int )
as begin 
delete  where id=@id
print 'the table is deleted'
select * from deleted 
end
---------------------------------
create trigger de_tab
on EMPLOYEE 
after delete
as
begin
print 'object has deleted'
select * from deleted
end
----------------------------------
CREATE TRIGGER ADD_EMP_TRG
 ON EMPLOYEE
 FOR INSERT                            /*ÇäÔÇÁ ÊÑíÌÑ áãäÚ ÇÏÎÇá ÕÝ ÌÏíÏ Ýí ÍÇáÉ ßÇä ÚÏÏ ÇáãæÙÝíä ÇßÈÑ ãä Çæ íÓÇæí 7*/
 AS BEGIN IF(SELECT COUNT(EM_id) FROM EMPLOYEE)>=7             
 BEGIN 
 ROLLBACK TRANSACTION 
 PRINT 'INSERT IS NOT ALLOWED' 
 END 
 END
 -----------------------------
 ALTER TABLE EMPLOYEE ADD ACTIVE BIT  NOT NULL DEFAULT  
 CREATE TRIGGER INSTEAD_OF_DEL_EMP
 ON EMPLOYEE 
 INSTEAD OF DELETE 
 AS DECLARE @EMPID INT  /*ÇäÔÇÁ ÊÑíÌÑ áÊÍÏíË ÇáÍÇáÉ Çáì (0) ÈÏáÇ ãä ÍÐÝ ÈíÇäÇÊ ÇáãæÙÝ ãä ÇáÌÏæá ÚäÏ ÊäÝíÐ ÃãÑ ÍÐÝ*/
 SELECT @EMPID = EM_id FROM DELETED 
 UPDATE EMPLOYEE 
 SET ACTIVE = 'FALSE' 
 WHERE EM_id = @EMPID 
 DELETE FROM EMPLOYEE WHERE EM_id = 22001133
 SELECT * FROM EMPLOYEE
 -------------------------------------
alter TRIGGER DELETE_EMP_TRG 
ON EMPLOYEE 
FOR DELETE 
AS                                      -- ãäÚ ÇáÍÐÝ
BEGIN 
PRINT 'YOU DON’T HAVE PERMISSION TO DELETE EMPLOYEE' 
ROLLBACK TRANSACTION 
END
DELETE FROM EMPLOYEE WHERE EM_id = 220011
--EXAMPLE FOR TRIGGER
create table alaa
(
a_id int,
a_name varchar(20)
)
drop table alaa

--create procedures--
create procedure p_phone (@pp int)
 as 
 begin 
 select model from PHONE
 where price=@pp
 end
  execute p_phone 800
 ---------------------------------------------------
create proc  em_br (@emo int)
as 
begin
(select F_name ,L_name, B_date ,F_name,EMPLOYEE.EM_code from EMPLOYEE left  join BRANCH
on EMPLOYEE.EM_id = BRANCH.BR_code
where EM_id=@emo)
end
exec  em_br 220011 
-------------------------------------------
alter proc SALARY_EMP (@EP_id int output)
as
declare
@Salary int,
@Bonus decimal (18,2)
begin
set @Salary=(select Salary from EMPLOYEE where EM_id= @EP_id);
set @Bonus=(select Bonus from EMPLOYEE where EM_id= @EP_id);
if exists (select * from EMPLOYEE where EM_id= @EP_id)
update EMPLOYEE set Salary=@Salary + Salary*Bonus
where @EP_id=EM_id
else
print 'employee is not valid';
end
exec  SALARY_EMP 2200125
select * from EMPLOYEE
----------------------------------------------------------
alter proc customer_phone (@ram_id int)
as 
begin 
if exists (select * from PHONE where RAM=@ram_id)
select PHONE.company, PHONE.serial_id from PHONE left join CUSTOMER 
on CUSTOMER.cu_name= PHONE.serial_id
where RAM=@ram_id
else 
print 'The customer is not valid or dosnot have phone number'
end
exec customer_phone 64
select * from CUSTOMER
------------------------
CREATE proc EMP_DEPT_COUNT     
 AS 
 BEGIN 
 SELECT COUNT(EM_id)AS 'NO OF EMP' 
 FROM EMPLOYEE                                                  
 SELECT COUNT(cu_id)AS 'NO OF DEPT' 
 FROM CUSTOMER   
 END
 SP_HELPTEXT EMP_DEPT_COUNT 
 EXEC EMP_DEPT_COUNT
 ----------------------
 alter PROCEDURE empcus
 @Did varchar(10) , @DNAME varchar(20)                                             
 AS 
 BEGIN    
 IF EXISTS (SELECT * FROM vender  WHERE v_name = @DNAME)    
 PRINT 'vender NAME IS VALID ..well done'   
 ELSE    
 update  vender set v_id=@Did , v_name=@DNAME
 END 
EXEC empcus '177' , 'Apple' 
select * from VENDER 
-------------------------------------------- 
--create PROCEDURE FINDEMPLOYE @essn INT , @F_nam varchar OUTPUT
-- As
-- BEGIN                                                                        
--  IF EXISTS(SELECT * FROM EMPLOYEE WHERE EM_id = @essn)     
--  BEGIN        
--  SET @F_nam = (SELECT F_name FROM EMPLOYEE                     
--  WHERE EM_id = @essn)       
--  RETURN 1     
--  END     
--   ELSE        
--   RETURN 0 
--   END     
   ---------------------------------
--alter PROCEDURE EMPDEND @essn varchar(10)
-- AS 
-- BEGIN  
-- DECLARE @F_nam varchar(12) 
-- DECLARE @RETURN INT  
-- EXEC @RETURN = FINDEMPLOYE @essn , @F_nam OUTPUT   
-- IF (@RETURN = 0)      
-- PRINT 'EMPLOYEE IS NOT FOUND'   
-- ELSE       
-- IF(@F_nam IS NULL)     
-- PRINT 'EMP HAVE NO depedment'   
-- ELSE        
-- SELECT * FROM EMPLOYEE  WHERE F_name =  @F_nam
-- END 
-- exec EMPDEND 22001155
 -------------------------------------
 CREATE PROCEDURE FINDPRICE @ram INT , @pric money OUTPUT
 as
  BEGIN                                                                        /*Calling  a procedure from another one*/
  IF EXISTS(SELECT * FROM PHONE WHERE RAM = @ram)     
  BEGIN        
  SET @pric = (SELECT price FROM PHONE                     
  WHERE RAM = @ram)       
  RETURN 1     
  END     
   ELSE        
   RETURN 0 
   END      
----------------------------------- 
alter PROCEDURE RAMPRICE @ram INT 
 AS 
 BEGIN  
 DECLARE @pric INT  
 DECLARE @RETURN INT  
 EXEC @RETURN = FINDPRICE @ram , @pric OUTPUT   
 IF (@RETURN = 0)      
 PRINT 'PRICE IS NOT FOUND'   
 ELSE       
 IF(@pric IS NULL)     
 PRINT 'RAM HAVE NO price'   
 ELSE        
 SELECT * FROM PHONE  WHERE price = @pric  
 END
 EXEC RAMPRICE 64
 ------------------
create procedure cus_out 
@custype varchar(30),
@numofcus int=0 output
as
begin
select * from CUSTOMER   /* íÚÑÖ ÕÝ ãä ÇáÌÏæá ß ÇÓÊÚáÇã  */
where cu_name like @custype
set @numofcus=@@ROWCOUNT
end
go
 declare @rows int
 exec cus_out 'mona', @numofcus=@rows output;
 select @rows as 'the number of users';
 -------------------------------------
 create table category (cat_id int ,cat_name varchar(10),cat_stack int ,
constraint v_cat_fk foreign key (cat_name) references vender (v_id));
select * from category;
drop table category
insert into category values(1,'123',20);
insert into category values(2,'129',30);
insert into category values(3,'654',40);

alter proc store (@id int)
as
begin
update category set cat_stack=cat_stack-1
where cat_id=@id and cat_stack>=1
select * from category;

end
exec store 2
-------------------------------------------
create table bill (num varchar(10) constraint ph_pri_fk foreign key (num) references PHONE (serial_id),total int,
price money);
insert into bill values ('7791',1200,700)
insert into bill values ('7791',120,700)
create proc discounti 
as
begin
declare @discount decimal(5,2)
set @discount=0.10
begin
update bill set price=price-(price*@discount) where num like '%7791'
update bill set total=total-(total*@discount) where num like '%7791'
end
end
exec discounti
select * from bill
select * from PHONE
-----------------------------------------
alter proc discounty 
as
begin
declare @discount decimal(5,2)
set @discount=0.10
begin
update PHONE set price=price-(price*@discount) where release_date like '%2020-05-22'
update PHONE set total=total-(total*@discount) where release_date like '%2020-05-22'
select * from PHONE
end
end
exec discounty
select * from PHONE
-----------------------------------------
 --create view--
create view  Alaa_v as 
select cu_id ,cu_name from CUSTOMER;
insert into Alaa_v values(11,'elan'); 
insert into Alaa_v values(2,'huda'); 
insert into Alaa_v values(3,'doaa');  
insert into Alaa_v values(4,'hassan');  
update Alaa_v set cu_name ='elan' where cu_name='noor';
delete from Alaa_v where cu_id=1234;
alter view Alaa_v as select cu_id from  CUSTOMER; 
select * from Alaa_v;
drop view Alaa_v;
-----------------------------
CREATE TABLE sales
(
    person_id  INT
    PRIMARY KEY , 
    first_name NVARCHAR(100) NOT NULL, 
    last_name  NVARCHAR(100) NOT NULL
);
------------------------
CREATE TABLE deals
(
    deal_id   INT
    PRIMARY KEY , 
    person_id INT NOT NULL, 
    deal_note NVARCHAR(100), 
    FOREIGN KEY(person_id) REFERENCES sales
	(person_id)
);
select * from  sales
insert into sales (person_id,first_name, last_name)
values(1,'John','Doe'),(3,'tuny','tom');
----------------------------
insert into deals(deal_id,person_id, deal_note)
values(9,1,'Deal for John Doe'),(7,3,'Deal for tuny tom');
-----------------------------
CREATE PROC usp_report_error
AS	
    SELECT   
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_SEVERITY() AS ErrorSeverity  
        ,ERROR_STATE() AS ErrorState  
        ,ERROR_LINE () AS ErrorLine  
        ,ERROR_PROCEDURE() AS ErrorProcedure  
        ,ERROR_MESSAGE() AS ErrorMessage;  
GO
EXEC usp_report_error;
------try... catch------
CREATE PROC usp_delete_person(
    @person_id INT
) AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        -- delete the person
        DELETE FROM sales 
        WHERE person_id = @person_id;
        -- if DELETE succeeds, commit the transaction
        COMMIT TRANSACTION;  
    END TRY
    BEGIN CATCH
        -- report exception
        EXEC usp_report_error;
        
        -- Test if the transaction is uncommittable.  
        IF (XACT_STATE()) = -1  
        BEGIN  
            PRINT  N'The transaction is in an uncommittable state.' +  
                    'Rolling back transaction.'  
            ROLLBACK TRANSACTION;  
        END;  
        
        -- Test if the transaction is committable.  
        IF (XACT_STATE()) = 1
        BEGIN  
            PRINT N'The transaction is committable.' +  
                'Committing transaction.'  
            COMMIT TRANSACTION;     
        END;  
    END CATCH
END;
GO
exec usp_delete_person 1;
-------------TRANSCATION--------------
begin try
select 'before',EM_id , F_name , Salary from EMPLOYEE
where EM_id=220011;
begin 
tran updating_emp
update EMPLOYEE 
set Salary=Salary+100
where EM_id=220011
select 'during',EM_id , F_name , Salary from EMPLOYEE As specific
where EM_id=220011;
end try
begin catch
--rollback tran
print error_message();
select 'after' ,EM_id , F_name , Salary from EMPLOYEE
where EM_id=220011;
end catch
--------------------------------------
select 'before',EM_id , F_name , Salary from EMPLOYEE
where EM_id=220011;
begin 
tran updatetran
update EMPLOYEE 
set Salary=Salary+100
where EM_id=220011
select 'during',EM_id , F_name , Salary from EMPLOYEE
where EM_id=220011;
--commit
--rollback tran
select 'after' ,EM_id , F_name , Salary from EMPLOYEE
where EM_id=220011;
-----------------------
begin try
insert into PHONE_COLOR values('m',779);
select 'l`m in try block and yor are inserted succsuflly';
end try
begin catch
select 'Error ... I`m in catch block you are insert wrong values';
select ERROR_MESSAGE() AS ErrorMessage;
end catch
----2----
alter proc show_employee @id varchar(20)
as
begin
begin try
select * from EMPLOYEE 
where EM_id=@id 
end try
begin catch
print 'sorry *_* Error'
end catch 
end
exec show_employee 
