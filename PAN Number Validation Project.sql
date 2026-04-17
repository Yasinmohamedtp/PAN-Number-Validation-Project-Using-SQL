-- PAN Number Validation Project Using SQL ---

Create table stg_pan_numbers_dataset(
	pan_number text
);

select * from stg_pan_numbers_dataset


-- Data Cleaning and Preprocessing --

-- 1.Identify and handle missing data:

select 	
	count(*)
from stg_pan_numbers_dataset
where pan_number = '' or pan_number is null

-- 2.Check for duplicates:

select 
	pan_number,
	count(pan_number) as pan_number_count
from stg_pan_numbers_dataset
group by pan_number
having count(pan_number)>1;

-- 3.Handle leading/trailing spaces:

select * from stg_pan_numbers_dataset where pan_number <> trim(pan_number);


-- 4.Correct letter case:

select * from stg_pan_numbers_dataset where pan_number <> upper(pan_number);


-- Cleaned Pan Numbers 

select distinct upper(pan_number) as pan_number
from stg_pan_numbers_dataset
where 
	pan_number is not null 
	and 
	trim(pan_number) <> '';




--  PAN Number Format Validation --



-- Function to check the adjacent characters
create or replace function fn_check_adjacent_characters(p_str text)
returns boolean
language plpgsql
as $$
begin
	for i in 1 .. (length(p_str)-1)
	loop
		if substring(p_str, i ,1 ) = substring(p_str, i+1 ,1 )
		then 
			return true; -- the characters are adjacent
		end if;
	end loop;
	return false; -- the characters are not adjacent
end;
$$


 -- Function to check sequencial characters are used

create or replace function fn_check_sequencial_characters(p_str text)
returns boolean
language plpgsql
as $$
begin
	for i in 1 .. (length(p_str)-1)
	loop
		if ascii(substring(p_str, i+1 ,1 )) - ascii(substring(p_str, i ,1 )) <>1
		then 
			return false; -- string does not forming sequence
		end if;
	end loop;
	return true; --  the string is forming a sequence
end;
$$




select fn_check_adjacent_characters('WZRRT')

select fn_check_sequencial_characters('WZRRT')
select fn_check_sequencial_characters('ABCDE')



-- Regular expression to validate the pattern or structure of pan number

select 
	*
from stg_pan_numbers_dataset
where pan_number ~ '^[A-Z]{5}[0-9]{4}[A-Z]$';



-- Categorisation --


with cte_cleaned_pan as 
		(select distinct upper(pan_number) as pan_number
			from stg_pan_numbers_dataset
			where 
				pan_number is not null 
				and 
				trim(pan_number) <> ''),
	 cte_valid_pan as 
	 	(select 
			*
		 from cte_cleaned_pan
		 where fn_check_adjacent_characters(pan_number) = false
		 and fn_check_sequencial_characters(substring(pan_number,1,5)) = false
		 and fn_check_sequencial_characters(substring(pan_number,6,4)) = false
		 and pan_number ~ '^[A-Z]{5}[0-9]{4}[A-Z]$')
select 
	cln.pan_number,
	case
		when vld.pan_number is not null then 'Valid Pan'
		else 'Invalid Pan'
	end as status
from cte_cleaned_pan cln
left join cte_valid_pan vld
	on vld.pan_number=cln.pan_number;


-- Creating a summary report --

create or replace view vw_valid_invalid_pan
as
with cte_cleaned_pan as 
		(select distinct upper(pan_number) as pan_number
			from stg_pan_numbers_dataset
			where 
				pan_number is not null 
				and 
				trim(pan_number) <> ''),
	 cte_valid_pan as 
	 	(select 
			*
		 from cte_cleaned_pan
		 where fn_check_adjacent_characters(pan_number) = false
		 and fn_check_sequencial_characters(substring(pan_number,1,5)) = false
		 and fn_check_sequencial_characters(substring(pan_number,6,4)) = false
		 and pan_number ~ '^[A-Z]{5}[0-9]{4}[A-Z]$')
select 
	cln.pan_number,
	case
		when vld.pan_number is not null then 'Valid Pan'
		else 'Invalid Pan'
	end as status
from cte_cleaned_pan cln
left join cte_valid_pan vld
	on vld.pan_number=cln.pan_number;




with cte as 
	(select 
		(select count(*) from stg_pan_numbers_dataset) as Total_Processed_Records,
		count(*) filter(where status='Valid Pan') as Total_Valid_Pan,
		count(*) filter(where status='Invalid Pan') as Total_inValid_Pan
	from vw_valid_invalid_pan)
select 
	Total_Processed_Records,
	Total_Valid_Pan,
	Total_inValid_Pan,
	(Total_Processed_Records - (Total_Valid_Pan+Total_inValid_Pan)) as Total_Missing_Pans
from cte
