-- Lab Experiment 08:
-- Creating,deleting and managing users
-- grant and revoke privileges to users
-- ----------------------------------------------------------------------------------
-- STUDENT NAME: 
-- USN: 
-- SECTION:
-- ----------------------------------------------------------------------------------
SELECT USER(),
       @@hostname AS Host_Name,
       VERSION() AS MySQL_Version,
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command and comment the output by /* Output */.

/*'root@localhost', 'RVU-PC-026', '8.4.6', '2025-11-03 06:26:19'*/

-- ----------------------------------------------------------------------------------
-- Task 1 : Creating a user

-- creating 5 different users with 5 different passwords

CREATE USER 'user1'@'localhost' IDENTIFIED BY 'Password1!';
CREATE USER 'user2'@'localhost' IDENTIFIED BY 'Password2!';
CREATE USER 'user3'@'localhost' IDENTIFIED BY 'Password3!';
CREATE USER 'user4'@'localhost' IDENTIFIED BY 'Password4!';
CREATE USER 'user5'@'localhost' IDENTIFIED BY 'Password5!';


-- Task 2 : Alter / Changing the password

ALTER USER 'user1'@'localhost' IDENTIFIED BY 'NewPassword1!';
ALTER USER 'user2'@'localhost' IDENTIFIED BY 'NewPassword2!';
ALTER USER 'user3'@'localhost' IDENTIFIED BY 'NewPassword3!';
ALTER USER 'user4'@'localhost' IDENTIFIED BY 'NewPassword4!';
ALTER USER 'user5'@'localhost' IDENTIFIED BY 'NewPassword5!';


-- Task 3 : Privileges

GRANT SELECT, INSERT, UPDATE ON your_database.* TO 'user1'@'localhost';
GRANT SELECT ON your_database.* TO 'user2'@'localhost';
GRANT ALL PRIVILEGES ON your_database.* TO 'user3'@'localhost';
GRANT DELETE ON your_database.* TO 'user4'@'localhost';
GRANT SELECT, EXECUTE ON your_database.* TO 'user5'@'localhost';


-- Task 4 : Switch the user from root to another (NOT DONE)

mysql -u user1 -p


-- Task 5 : Revoking all permissions (grant must exist for that user for revoke to work)

REVOKE SELECT, INSERT, UPDATE ON your_database.* FROM 'user1'@'localhost';
REVOKE SELECT ON your_database.* FROM 'user2'@'localhost';
REVOKE ALL PRIVILEGES ON your_database.* FROM 'user3'@'localhost';
REVOKE DELETE ON your_database.* FROM 'user4'@'localhost';
REVOKE SELECT, EXECUTE ON your_database.* FROM 'user5'@'localhost';



-- Task 6 : Drop user

DROP USER 'user1'@'localhost';
DROP USER 'user2'@'localhost';
DROP USER 'user3'@'localhost';
DROP USER 'user4'@'localhost';
DROP USER 'user5'@'localhost';
