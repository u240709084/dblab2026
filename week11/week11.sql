select * from denormalized;

load data 
infile "C:\\ProgramData\\MySQL\\MySQL Server 8.0\ \Uploads\\denormalized.csv"
into table denormalized
columns terminated by ";" ;

#show variables like "secure_file_priv" ;
#12:41:06	load data  infile "C:\Users\ASUS\Downloads\denormalized.csv" into table denormalized columns terminated by ";"	Error Code: 1290. The MySQL server is running with the --secure-file-priv option so it cannot execute this statement	0.000 sec

select distinct movie_id, title, ranking, rating, year, votes, duration,oscars, budget
from denormalized;

insert into movies
select distinct movie_id, title, ranking, rating, year, votes, duration,oscars, budget
from denormalized;

select * from movies

