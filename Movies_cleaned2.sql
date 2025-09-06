--Populated columns having rows with null > .5% of total dataset to keep data integrity
select *
from [Ebruphiyor Portfolio Projects].dbo.movies

select genre,budget
from [Ebruphiyor Portfolio Projects].dbo.movies
where budget is null 

create table #means(
genre varchar(60),
mean_bud int 
)

insert into #means
select genre, avg(budget) as mean_budH
from [Ebruphiyor Portfolio Projects].dbo.movies
where genre in ('Comedy', 'Family', 'Crime', 'Biography', 'Drama', 'Sci-Fi', 
'Animation', 'Thriller', 'Romance', 'History', 'Mystery', 'Action', 'Western', 'Fantasy')
group by genre

select * from #means


select m.genre, m.mean_bud, b.genre, b.budget
from [Ebruphiyor Portfolio Projects].dbo.movies b
join #means m
on m.genre = b.genre
and b.budget is null

update b
set budget = m.mean_bud
from [Ebruphiyor Portfolio Projects].dbo.movies b
join #means m
on m.genre = b.genre
and b.budget is null


select distinct genre, PERCENTILE_CONT(0.5) within group(order by gross) over(partition by genre) as median_value
from [Ebruphiyor Portfolio Projects].dbo.movies
where genre <> 'History'

create table #median(
genre varchar(60),
median_bud int )

insert into #median
select distinct genre, PERCENTILE_CONT(0.5) within group(order by gross) over(partition by genre) as median_value
from [Ebruphiyor Portfolio Projects].dbo.movies
where genre <> 'History'

select * 
from #median

select m.genre, m.median_bud, b.genre, b.gross
from [Ebruphiyor Portfolio Projects].dbo.movies b
join #median m
on m.genre = b.genre
and b.gross is null

update b
set gross = m.median_bud
from [Ebruphiyor Portfolio Projects].dbo.movies b
join #median m
on m.genre = b.genre
and b.gross is null


select distinct company, genre, country
from [Ebruphiyor Portfolio Projects].dbo.movies
where genre = 'Adventure'
and country = 'United States'
and company is null

select * 
from [Ebruphiyor Portfolio Projects].dbo.movies
where company is null

--Deleted rows with null < .5% of total dataset to keep data integrity
delete from [Ebruphiyor Portfolio Projects].dbo.movies
where company is null

select * 
from  [Ebruphiyor Portfolio Projects].dbo.movies

--Seperate the date and location of release into seperate columns with appropriate dtypes
select
SUBSTRING(released,1, (charindex('(', released)-1)),
SUBSTRING(released, (charindex('(', released)+1), len(released)), 
released
from  [Ebruphiyor Portfolio Projects].dbo.movies

alter table [Ebruphiyor Portfolio Projects].dbo.movies
add released_date date,
release_country varchar(60)

update [Ebruphiyor Portfolio Projects].dbo.movies
set released_date = SUBSTRING(released,1, (charindex('(', released)-1))

update [Ebruphiyor Portfolio Projects].dbo.movies
set release_country = SUBSTRING(released, (charindex('(', released)+1), len(released))

select * 
from  [Ebruphiyor Portfolio Projects].dbo.movies

select release_country, trim( ')' from release_country)
from  [Ebruphiyor Portfolio Projects].dbo.movies

update [Ebruphiyor Portfolio Projects].dbo.movies
set release_country = trim( ')' from release_country)

--Drop undesired columns
alter table [Ebruphiyor Portfolio Projects].dbo.movies
drop column year, released

create view movies_transform
as
select * 
from  [Ebruphiyor Portfolio Projects].dbo.movies



















