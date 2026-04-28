use demoss2 ;

create table Games (
	game_id varchar(5) primary key ,
    game_name varchar(100) not null unique ,
    genre varchar(50) not null ,
    developer varchar(100) not null 
);

create table Matches  (
	match_id varchar(5) primary key ,
    game_id varchar(5) ,
	arena_name varchar(50) not null , 
    start_time datetime not null , 
    entry_fee DECIMAL(10, 2) not null ,
    
    foreign key (game_id) references Games(game_id)
);

create table Players (
	player_id varchar(5) primary key ,
    nickname varchar(100) not null ,
    email varchar(100) not null unique , 
    rank_level varchar(50) not null
);

create table Registrations (
	reg_id int primary key auto_increment ,
    match_id varchar(5) not null,
    player_id varchar(5) not null,
    team_name varchar(50) not null , 
    status varchar(20) not null,
    
    unique(match_id , player_id) ,
    foreign key (match_id) references Matches(match_id) on delete cascade, 
    foreign key (player_id) references Players(player_id)
);

-- Thêm dữ liệu
insert into Games(game_id,game_name,genre,developer)
values
('G01' , 'League of Legends' , 'MOBA' , 'Riot '),
('G02' , 'Valorant' , 'FPS' , 'Riot' ), 
('G03' , 'DOTA 2' , 'MOBA' , 'Valve') ,
('G04' , 'CS2' , 'FPS' , 'Valve') ;

insert into	Matches(match_id, game_id,arena_name,start_time ,entry_fee)
values
('S01' , 'G01' , 'Stadium A' , '2025-11-10 18:00:00' , 500000.00 ),
('S02' , 'G02' , 'Studio B' , '2025-11-10 20:00:00' , 300000.00 ),
('S03' , 'G01' , 'Stadium A' , '2025-11-11 09:00:00' , 200000.00),
('S04' , 'G04' , 'Online Server' , '2025-11-12 14:00:00' , 150000.00);

insert into Players(player_id, nickname,email,rank_level)
values
('P01' , 'Faker' , 'faker@t1.com' ,'Challenger'),
('P02' , 'TenZ' , 'tenz@sentinels.com' ,'Radiant'),
('P03' , 'S1mple' , 'simple@navi.com' ,'Global Elite');

insert into Registrations (reg_id,match_id,player_id,team_name,status)
values
(1 , 'S01' , 'P01' , 'T1' , 'Confirmed'),
(2 , 'S02' , 'P02' , 'Sentinels' , 'Confirmed'),
(3 , 'S01' , 'P03' , 'NAVI' , 'Canceled'),
(4 , 'S04' , 'P01' , 'T1' , 'Confirmed'),
(5 , 'S03' , 'P02' , 'MixTeam' , 'Pending');

-- Câu 3
update Matches
set entry_fee = entry_fee * 1.15
where match_id = 'S01';

set sql_safe_updates = 0 ;
-- câu 4
update Players
set rank_level = 'Legendary'
where nickname = 'Faker' ;

-- câu 5
delete from Registrations
where status = 'Canceled';

-- câu 6
alter table Matches
add constraint entry_fee  
check (entry_fee >= 0);

-- câu 7 
alter table Registrations 
modify status varchar(20) default 'Pending' ;

-- câu 8
alter table Players 
add nationality varchar(50) ;

-- câu 9 
select game_name , genre 
from Games 
where genre = 'MOBA';

-- câu 10 
select nickname , email 
from Players 
where nickname like '%e%';

-- câu 11 
select  match_id ,arena_name , start_time
from Matches 
order by start_time desc;

-- câu 12
select * 
from Matches 
order by entry_fee asc
limit 3;

-- câu 13 
select  game_name
from Games
limit 2 offset 1;

-- câu 14
update Matches
set entry_fee = entry_fee * 0.8
where arena_name = 'Online Server' ;

-- câu 15 
update Players 
set nickname = upper(nickname) ;

-- câu 16 
delete from Matches
where entry_fee = 0 ;

-- câu 17
select  r.reg_id , p.nickname , g.game_name  , r.team_name 
from Registrations r
join players p
on r.player_id = p.player_id
join matches m
on m.match_id = r.match_id
join games g
on m.game_id = g.game_id
where r.status = 'Confirmed';

-- câu 18
select * 
from Games g 
left join matches m
on g.game_id = m.game_id;

-- câu 19
select status , count(status) as total_registrations
from Registrations 
group by status;

-- câu 20
select p.player_id , count(r.match_id) as total_matchh
from players p
join registrations r
on p.player_id = r.player_id 
group by p.player_id
having count(r.match_id) >= 2;

-- câu 21
select *
from Matches 
where entry_fee < (
	select avg(m.entry_fee)
    from Matches m
);

-- câu 22
select p.nickname , p.rank_level
from Registrations r
join players p
on r.player_id = p.player_id
join matches m
on m.match_id = r.match_id
join games g
on m.game_id = g.game_id 
where g.game_name = 'League of Legends';

-- câu 23
select * 
from Matches 
where start_time >= '2025-11-01' and start_time < '2025-12-01' ;