create table user_1(id serial primary key,first_name varchar(100) not null
, last_name varchar(100) not null,email varchar(255) unique not null,password varchar
(100), tel char(9), address varchar(50));

create table post_1(id serial primary k
ey,title varchar(30),content text not null,slug va
rchar(40),user_id int,constraint fk_post_1_user_1 
foreign key(user_id) references user_1(id) on dele
te cascade);

create table comment_1(id serial primary key, content text not null, post_id int not null,user_id
 int,create_at timestamp default current_timestamp,constraint fk_comment_1_post_1 foreign key(post_id) refer
ences post_1(id) on delete cascade,constraint fk_comment_1_user_1 foreign key(user_id) references user_1(id)
 on delete cascade);





