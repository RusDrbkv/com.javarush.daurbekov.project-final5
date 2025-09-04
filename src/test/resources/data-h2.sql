---------  users ----------------------
delete from USER_ROLE;
delete from CONTACT;
delete from PROFILE;
delete from ACTIVITY;
delete from TASK;
delete from SPRINT;
delete from PROJECT;
delete from USERS;

insert into USERS (ID, EMAIL, PASSWORD, FIRST_NAME, LAST_NAME, DISPLAY_NAME)
values (1, 'user@gmail.com', '{noop}password', 'userFirstName', 'userLastName', 'userDisplayName'),
       (2, 'admin@gmail.com', '{noop}admin', 'adminFirstName', 'adminLastName', 'adminDisplayName'),
       (3, 'guest@gmail.com', '{noop}guest', 'guestFirstName', 'guestLastName', 'guestDisplayName'),
       (4, 'manager@gmail.com', '{noop}manager', 'managerFirstName', 'managerLastName', 'managerDisplayName');

-- 0 DEV
-- 1 ADMIN
-- 2 MANAGER

insert into USER_ROLE (USER_ID, ROLE)
values (1, 0),
       (2, 0),
       (2, 1),
       (4, 2);

insert into PROFILE (ID, LAST_FAILED_LOGIN, LAST_LOGIN, MAIL_NOTIFICATIONS)
values (1, null, null, 49),
       (2, null, null, 14);

insert into PROJECT (ID, CODE, TITLE, DESCRIPTION, TYPE_CODE, STARTPOINT, ENDPOINT, PARENT_ID)
values (1, 'PR1', 'PROJECT-1', 'test project 1', 'task_tracker', null, null, null),
       (2, 'PR2', 'PROJECT-2', 'test project 2', 'task_tracker', null, null, 1);

insert into SPRINT (ID, CODE, TITLE, PROJECT_ID, STARTPOINT, ENDPOINT)
values (1, 'SP1', 'Sprint 1', 1, null, null),
       (2, 'SP2', 'Sprint 2', 1, null, null);

insert into TASK (ID, TITLE, DESCRIPTION, TYPE_CODE, STATUS, PRIORITY, PROJECT_ID, SPRINT_ID, AUTHOR_ID, EXECUTOR_ID, PARENT_ID, STARTPOINT, ENDPOINT)
values (1, 'Task 1', 'Description 1', 'task', 'in_progress', 'normal', 1, 1, 1, 1, null, null, null),
       (2, 'Task 2', 'Description 2', 'bug', 'todo', 'high', 1, 1, 1, 2, null, null, null),
       (3, 'Task 3', 'Description 3', 'story', 'done', 'low', 1, 2, 2, 1, null, null, null);

insert into ACTIVITY (ID, AUTHOR_ID, TASK_ID, UPDATED, STATUS_CODE)
values (1, 1, 1, CURRENT_TIMESTAMP, 'in_progress'),
       (2, 1, 2, CURRENT_TIMESTAMP, 'todo'),
       (3, 2, 3, CURRENT_TIMESTAMP, 'done');

insert into REFERENCE (ID, CODE, TITLE, REF_TYPE, AUX, STARTPOINT, ENDPOINT)
values (1, 'task', 'Task', 'TASK', null, null, null),
       (2, 'bug', 'Bug', 'TASK', null, null, null),
       (3, 'story', 'Story', 'TASK', null, null, null),
       (4, 'epic', 'Epic', 'TASK', null, null, null);
