Select * From Products
drop table if exists Shelves
create table Shelves (Id int not null identity(1,1),Tipus VARCHAR(1), Capaciti int, ProductId int NULL, primary key(Id))

alter table Shelves add constraint fkProducts
FOREIGN KEY(ProductId) REFERENCES Products(ProductID)
alter table Shelves add constraint chShelfType check(Tipus in ('a','b'))

declare @i int = 0
while @i < 500 begin
insert into Shelves(Tipus,Capaciti,ProductId) values
('a',0,null), ('b',0,null)
set @i = @i +1
end
select * from Categories
go
create function CatExist(@CatName VARCHAR(50))
returns bit
begin
 declare @results int
 select @results = count(*) From Categories WHERE CategoryName Like '%' + @CatName + '%' 
 if @results = 1 return 1
 return 0
end
go

select * from Categories
select dbo.CatExist('Cond')
select dbo.CatExist('Nig')

go
create or alter proc shelffill(@pName VARCHAR(50),@pDb int, @pCat VARCHAR(50))
as begin
begin tran
begin try
	declare @van int
	select @van = count(*) FROM Products p WHERE p.ProductName = @pName
	if @van > 0 throw 50001, 'Product already exists', 16
	if dbo.CatExist(@pCat) = 0 throw 50002,'Category does not exists',16 
	
	declare @CatId int

	select @CatId = CategoryID from Categories Where CategoryName = @pCat
	declare @polc int, @polctipus VARCHAR(1)
	if @catId = 1 begin
	set @polc  = CEILING(@pDb / 10.0)
	set @polctipus = 'a'
	end
	else begin
	set @polc = CEILING(@pDb / 20.0)
	set @polctipus = 'b'
	end

	print concat('kell', @polc, 'db ', @polctipus )

	insert into Products(ProductName, CategoryID, UnitsInStock)
	values (@pName,@CatId,@pDb)

	declare @respolc int
	select @respolc = count(*) from Shelves Where Tipus = @polctipus and ProductId is null
	if @respolc > @polc throw 50003,'Nincs elég polc',16
	print concat('marad ', @respolc, ' db ', @polctipus, ' polc')
	commit tran
	end try
	begin catch
	rollback tran
	print concat(error_number(),': ', error_message())
	end catch
end

go
begin tran

exec shelffill 'TestProduct', 50, 'Beverages'

-- check what happened
select * from Products where ProductName = 'TestProduct'


rollback tran

go
CREATE TRIGGER insert_shelf ON Products AFTER INSERT
as begin 
declare @inserted int, @pDb int, @catId int, @pid int
select @inserted = count(*), @pDb = min(UnitsInStock), @catId = min(CategoryID), @pid = min(ProductID) from inserted 
if @inserted <> 1 return
	declare @polc int, @polctipus VARCHAR(1), @urespolc int, @limit int
	if @catId = 1 begin
	set @polc  = CEILING(@pDb / 10.0)
	set @limit = 10
	set @polctipus = 'a'
	end
	else begin
	set @polc = CEILING(@pDb / 20.0)
	set @limit = 20
	set @polctipus = 'b'
	end
	select @urespolc = COUNT(*) from Shelves where ProductId is null and Tipus = @polctipus
	if @urespolc < @polc return
	while @pDb > 0 begin
		declare @polcId int, @currDb int
		select top 1 @polcId = id from Shelves where ProductId is null and Tipus = @polctipus
		set @currDb = least(@limit, @pDb)
		set @pDb = @pDb - @currDb
		update Shelves set Capaciti = @currDb, ProductId = @pid where Id = @polcId
	end

end




