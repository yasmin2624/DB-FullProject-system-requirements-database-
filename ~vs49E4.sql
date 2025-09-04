------------------------------part 02 of Exam ------------------------------------------
--1.displays Full name of an employee who has more than 3 letters in his/her First Name
select Fname + ' ' + Lname AS FullName
from Employee
where len(Fname) >3

--2.display the total number of Programming books available in the library
select count (*) AS [NO OF PROGRAMMING BOOKS]
from Book B
join Category C on B.Cat_id = C.Id and C.Cat_name = 'Programming' 

--3.display the number of books published by(HarperCollins) 
select count (*) AS [NO_OF_BOOKS]
from Book B
join Publisher P on B.Publisher_id = P.Id and P.Name = 'HarperCollins'

--4.display the User SSN and name, date of borrowing and due date of the User whose due date is before July 2022
select U.SSN , U.User_Name ,B.Borrow_date , B.Due_date
from Users U 
join Borrowing B on B.User_ssn = U.SSN 
where B.Due_Date < '2022-07-01'

--5.display book title, author name and display format' [Book Title] is written by [Author Name]
select '['+ B.Title+'] is written by [' + (select A.Name from Author A where A.Id = BA.Author_id) +']' as [Description in the required format]
from Book B 
join Book_Author BA on BA.Book_id = B.Id

--6.display the name of users who have letter 'A' in their names
select User_Name AS Names
from Users
where User_Name like '%A%'

--7.display user SSN who makes the most borrowing
select top 1 User_ssn
from Borrowing
Group By User_ssn
Order By count (*) desc

--8.displays the total amount of money that each user paid for borrowing books
select User_ssn ,sum(Amount) as Total_Amount
from Borrowing 
Group By User_ssn 

--9.displays the category which has the book that has the minimum amount of money for borrowing
select c.Cat_name 
from category c
where c.Id = (
select B.Cat_id from Book B
join Borrowing W on W.Book_id =B.Id
where W.Amount = (select min (W.Amount) from Borrowing W )
) 

--10. displays the email of an employee if it's not found,display address if it's not found, display date of birthday
select coalesce (Email , Address ,convert(varchar, DOB)) AS ContactInfo
from Employee

--11. list the category and number of books in each category 'Count Of Books'
select c.Cat_name AS Category, count(B.Id) AS [Count Of Books]
from Category c
join Book B on c.Id = B.Cat_id
Group By c.Cat_Name

--12.display books id which is not found in floor num = 1 and shelf-code = A1
select B.Id
from Book B
join Shelf S on B.Shelf_code = S.Code
where B.Shelf_code != 'A1' and S.Floor_num !=1

--13.displays the floor number , Number of Blocks and number of employees working on that floor.
select F.Number [Number of floor] , F.Num_blocks ,count (E.Id) AS [number of employees ]
from Floor F
join Employee E on E.Floor_no = F.Number 
Group By F.Number, F.Num_blocks

--14.Display Book Title and User Name to designate Borrowing that occurred within the period ‘3/1/2022’ and ‘10/1/2022’
select Bt.Title 
from Borrowing B
join Book Bt on Bt.Id = B.Book_id
join Users U on U.SSN = B.User_ssn
where B.Borrow_date between '2022-03-01' and '2022-10-01'

--15.Display Employee Full Name and Name Of his/her Supervisor as Supervisor Name.
select E.Fname + ' ' + E.Lname [Full Name] ,
(select S.Fname + ' ' + S.Lname from Employee S where S.id = E.Super_id ) as [Supervisor Name]
from Employee E

--16.Employee name and his/her salary but if there is no salary display Employee bonus
select Fname + ' ' + Lname [Full Name] ,
coalesce (Salary , Bouns , 'Not Found')
from Employee 

--17.Display max and min salary for Employees
select min(Salary) [Min Salary] , max(Salary) [Max Salary ]
from Employee


--18.function that take Number and display if it is even or odd 
go
Create or Alter Function dbo.DisplayEvenOrodd (@num int)
returns Varchar(10)
as
Begin 
declare @case varchar(10)
if @num =0 set @case = 'Zero'
else if @num % 2 =0 set @case ='Even'
else 
  set @case = 'Odd'

 return @case
End
go
select  dbo.DisplayEvenOrOdd(10) AS Result

--19.function that take category name and display Title of books in that category 
go 
Create or Alter Function dbo.displayTitleByCategory ( @category Varchar (max) )
returns table 
As
return (
select B.Title [Tital of Books]
from Book B
join Category C on C.Id = B.Cat_id
where C.Cat_name = @category )
go
select  * from dbo.displayTitleByCategory('Mathematics')

--20.function that takes the phone of the user and displays Book Title , user-name, amount of money and due-date
go 
Create or Alter Function dbo.TakesThePhone ( @UserPhone Varchar (max) )
returns table 
As
return (
select U.User_Name , B.Title , W.Due_date ,W.Amount
from Users U
join  Borrowing W on W.User_ssn = U.SSN
join Book B on W.Book_id = B.Id
where U.SSN in (select User_ssn from User_phones where Phone_num =  @UserPhone )
)
go 
SELECT * FROM dbo.TakesThePhone('0102354545');

--21. a function that take user name and check if it's duplicated return Message
go
Create or Alter Function dbo.CheckUserNameDuplication (@UserName Varchar(Max))
returns Varchar(MAX)
as
Begin 
declare @Count int 
declare @result Varchar (max) 

select @Count = Count(*) from Users where User_Name = @UserName
if @Count =0 set @result = @UserName + ' is Not Found'
else if @Count =1 set @result = @UserName + 'is not duplicated'
else set @result =@UserName + ' is Repeated ' + cast (@Count as varchar) +'times'

return @result
End 
go
SELECT dbo.CheckUserNameDuplication('Ahmed');


--22. scalar function that takes date and Format to return Date
go
Create or Alter Function dbo.FormatDate(@InputDate DATETIME,@Format VARCHAR(50))
returns Varchar(MAX)
as
Begin 
return format(@InputDate, @Format)
End 
go
SELECT dbo.FormatDate(GETDATE(), 'dd/MM/yyyy') 

--23.Create a stored procedure to show the number of books per Category
go
create or Alter proc dbo.CountBookByCategory
 with Encryption
As
Begin
select C.Cat_name [Category] , count (B.Id) [Number of Books ]
from Category C
left join Book B on C.Id = B.Cat_id 
Group by C.Cat_name

End 
go 
EXEC dbo.CountBookByCategory

--24.a stored procedure that will be used in case there is an old manager who has left the floor and a new one becomes his replacement. 
Create Or Alter Procedure Sp_UpdateManagerSimple  @OldManagerId int, @NewManagerId int, @FloorNumber int
With Encryption
As
Begin
Declare @CurrentManager int

Select @CurrentManager = Emp_id 
From Floor 
Where Floor_num = @FloorNumber

If @CurrentManager = @OldManagerId
 Begin
Update Floor
Set Emp_id = @NewManagerId
Where Floor_num = @FloorNumber
Print 'Manager updated successfully.'
 End
Else
 Begin
Print 'The old manager is not currently.'
 End
End
Exec Sp_UpdateManagerSimple 5, 12, 6


--25.a view AlexAndCairoEmp that displays Employee data for users who live in Alex or Cairo
go 
create or Alter View AlexAndCairoEmp
AS
select * from Employee E
Where E.Address Like '%Alex%' or E.Address Like '%Cairo%' --(in ??!!)
go
select * from AlexAndCairoEmp

--26.view "V2" That displays number of books per shelf
go 
create or Alter View V2
AS
select count (B.Id) [Number of Books] , S.Code [Shelf]
from Book B 
join Shelf S on S.Code = B.Shelf_code 
Group By S.Code
go
select * from V2

--27.a view "V3" That display the shelf code that have maximum number of books using the previous view "V2"
go 
create or Alter View V3
As
select * from V2 
where [Number of Books]= (select max ([Number of Books]) from V2)
go 
select * from V3

--28.Create a table named ‘ReturnedBooks’ then create A trigger that instead of inserting the data of returned book 
--checks if the return date is the due date or not if not so the user must pay a fee and it will be 20% of the amount that was paid before. 
Create Table ReturnedBooks (
    User_SSN int,
    Book_Id int,
    Due_Date Date,
    Return_Date Date,
    Fees int
)
go
create or Alter Trigger Trg_ReturnedBooks 
on  ReturnedBooks 
With Encryption
instead of Insert 
AS
Begin 
Insert into ReturnedBooks  (User_SSN , Book_Id , Due_Date , Return_Date , Fees)
Select i.User_ssn,i.Book_id, i.Due_date,i.Return_date,
IIF(i.Return_date > i.Due_date, B.Amount * 0.2, 0)AS Fees
from inserted i
join Borrowing B on B.User_ssn =i.User_SSN ;
End

Insert into ReturnedBooks (User_SSN, Book_Id, Due_Date, Return_Date)
VALUES (2, 2, '2021-02-27', '2021-02-28');
SELECT * FROM ReturnedBooks;

--29.the Floor table
--01.insert new Floor With Number of blocks 2
Insert Into Floor (Number,Num_blocks,MG_ID,Hiring_Date) Values(7,2,20,GetDate())
--02. Mr.Omar Amr(SSN=5) moved to be the manager of the new Floor (id = 6),
update Floor Set MG_ID = 5 where Number =6
--03.they give Mr. Ali Mohamed(his SSN =12) His position
select Number from Floor where MG_ID =5 and Number !=6
update Floor set MG_ID = 12 where Number = 4 

--30.Create view name (v_2006_check)
go --01
Create or Alter View v_2006_check 
AS
select * from Floor
where Hiring_Date Between '2022-03-01' and '2022-05-31'
go--02
create or Alter Trigger trg_v_2006_check
On v_2006_check
With Encryption
instead of Insert 
AS
Begin 
declare @InvalidCount int 
Select @InvalidCount = Count(*) 
From inserted
Where Hiring_Date Not Between '2022-03-01' and '2022-05-31'

IF @InvalidCount > 0
Print 'Hiring Date must be between 1st March and 31st May 2022. Insertion cancelled.'
Return
   
INSERT INTO Floor (MG_Id,Number, Num_blocks, Hiring_Date)
SELECT MG_ID,Number, Num_blocks, Hiring_Date
FROM inserted
END
--03
INSERT INTO v_2006_check VALUES (2, 6, 2, '2023-08-07') --Hiring Date must be between 1st March and 31st May 2022. Insertion cancelled.

INSERT INTO v_2006_check VALUES (4, 7, 1, '2022-08-04') --Hiring Date must be between 1st March and 31st May 2022. Insertion cancelled.

--INSERT INTO v_2006_check VALUES (4, 7, 1, '2022-04-08')  -- done


--31.Create a trigger to prevent anyone from Modifying or Delete or Insert in 
--the Employee table ( Display a message for user to tell him that he can’t take any action with this Table)
go
create or Alter Trigger  trg_ActionsOnEmployee
On Employee
instead of Insert, Update, Delete
As
Begin
    Print 'You cannot Do this operation from the Employee table.'
End

--32.Testing Referential Integrity 
/*
A. Add a new User Phone Number with User_SSN = 50 in User_Phones Table
Error,bec User_SSN = 50 does not exist in the Users table

B. Modify the employee id 20 in the employee table to 21
Error, If this employee (ID 20) is linked to other tables as a Foreign Key, the modification will referential

C. Delete the employee with id 1
Error ,The deletion is prevented because there is a foreign key associated with it

D. Delete the employee with id 12
If linked as a foreign key → Error will appear

E. Create an index on column (Salary) that allows you to cluster the data in table Employee
If there is already a clustered index on the table, an error will appear because the table does not accept more than one clustered index

*/

--33.Try to Create Login With Your Name And give yourself access + screenshot
create schema exam

alter schema exam
 transfer Employee
 
alter schema exam
 transfer Floor



