-- Bài 1:

create table Class(
	class_id int primary key auto_increment,
    class_name varchar(5) not null,
    school_year int not null
);

create table Student(
	student_id int primary key auto_increment,
    full_name varchar(100) not null,
    dob date not null,
    class_id int,
    foreign key (class_id) references Class(class_id)
);

-- Bài 2:

create table Student(
	student_id int primary key auto_increment,
    full_name varchar(100) not null
);

create table Subject(
	subject_id int primary key auto_increment,
    subject_name varchar(100) not null,
    credits int not null check (credits > 0)
);

-- Bài 3:

create table Enrollment(
	student_id int not null,
	subject_id int not null,
    primary key (student_id, subject_id),
    foreign key (student_id) references Student(student_id),
    foreign key (subject_id) references Subject(subject_id)
);
