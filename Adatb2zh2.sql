--1..
drop table if exists Shelves
CREATE TABLE shelves (
    Id INT not null identity(1,1),
    tipus CHAR(1),
    units INT,
    ProductId INT NULL,
    primary key(Id)
);

alter table shelves add constraint fkProducts FOREIGN KEY(ProductId) REFERENCES Products(ProductID)
alter table shelves add constraint chkShelfType check (tipus in ('a','b'))

declare @i int = 0
while @i < 500 begin
insert into shelves(tipus, units, ProductId) values ('a', 0, null), ('b', 0, null)
set @i = @i +1 
end

go
create function existsCat (@catName varchar(50)) returns bit
begin
declare @results int
select @results = count(*) from Categories where CategoryName like '%' + @catName + '%'
if @results = 1 return 1
return 0
end
go

select * from Categories
select dbo.existsCat('Con')
select dbo.existsCat('Nig')
select dbo.existsCat('Seafood')

go

create proc raktarnigger (@pName varchar(100), @pStock int, @pCat varchar(50))
as begin
begin tran
begin try
   declare @van int
   select @van = count(*) from Products where productname = @pName
   if @van > 0 throw 50001, 'vótmá', 16
   if dbo.existsCat(@pCat) = 0 throw 50002, 'cat error', 16
   declare @catId int
   select @catId = CategoryID from Categories where CategoryName = @pCat
   declare @polc int, @polcipus char(1)
   if @catId = 1 begin
   set @polc = CEILING( @pStock / 10.0)
   set @polcipus = 'a'
   end
   else begin
   set @polc = CEILING( @pStock / 20.0)
   set @polcipus = 'b'
   end
   print concat('kell ', @polc ,' db ', @polcipus, ' polc')

   insert into Products (ProductName, CategoryID, UnitsInStock) values (@pName, @catId, @pStock)

   declare @ürespolc int
   select @ürespolc = count(*) from shelves where tipus = @polcipus and ProductId is null
   print concat('marad még ',@ürespolc ,' db ', @polcipus , 'polc')
   commit tran
   end try
   begin catch
   rollback tran
   print concat (error_number(), ': ', error_message())
   end catch
end