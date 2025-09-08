create table "StudentWallets" (
  studentId int,
  balance int
  ); 

alter table "StudentWallets" add constraint pk_StudentWallet primary key (studentId);
alter table "StudentWallets" add constraint fk_Wallet_Students_id foreign key (studentId) references "Students"(id);

CREATE TABLE "TransferLogs" (
    logTime Timestamp DEFAULT now(),
    fromStudentId int,
    toStudentId int,
    status varchar(255)
);

alter table "TransferLogs" add constraint fk_log_fromStudents_id foreign key (fromStudentId) references "Students"(id);
alter table "TransferLogs" add constraint fk_log_toStudents_id foreign key (toStudentId) references "Students"(id);

insert into "StudentWallets" (studentId, balance) values 
  (1, 100),
  (2, 100),
  (3, 100),
  (4, 100),
  (5, 100),
  (6, 100);