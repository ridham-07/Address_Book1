create database Address_Book

-- Create the Country table
CREATE TABLE Country (
    CountryID INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    CountryName VARCHAR(100) UNIQUE NOT NULL,
    CountryCode VARCHAR(50) NOT NULL,
    CreationDate DATETIME DEFAULT GETDATE(),
    UserID INT NOT NULL FOREIGN KEY REFERENCES [User](UserID)
);

-- Create the State table
CREATE TABLE State (
    StateID INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    CountryID INT NOT NULL FOREIGN KEY REFERENCES Country(CountryID),
    StateName VARCHAR(100) UNIQUE NOT NULL,
    StateCode VARCHAR(50) NOT NULL,
    CreationDate DATETIME DEFAULT GETDATE(),
    UserID INT NOT NULL FOREIGN KEY REFERENCES [User](UserID)
);

-- Create the City table
CREATE TABLE City (
    CityID INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    StateID INT NOT NULL FOREIGN KEY REFERENCES State(StateID),
    CountryID INT NOT NULL FOREIGN KEY REFERENCES Country(CountryID),
    CityName VARCHAR(100) UNIQUE NOT NULL,
    STDCode VARCHAR(50) NULL,
    PinCode VARCHAR(6) NULL,
    CreationDate DATETIME DEFAULT GETDATE(),
    UserID INT NOT NULL FOREIGN KEY REFERENCES [User](UserID)
);

-- Create the User table
CREATE TABLE [User] (
    UserID INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    UserName VARCHAR(100) NOT NULL, 
    MobileNo VARCHAR(50) NOT NULL,
    EmailID VARCHAR(100) NOT NULL,
    CreationDate DATETIME DEFAULT GETDATE()
);

------- SP of Country Table

-- by id
-- GetCountryByID with joins
CREATE PROCEDURE SP_GetCountryByID
@CountryID INT
AS
BEGIN
    SELECT c.CountryID, c.CountryName, c.CountryCode, c.CreationDate, 
           u.UserID, u.UserName, u.MobileNo, u.EmailID
    FROM Country c
    INNER JOIN [User] u ON c.UserID = u.UserID
    WHERE c.CountryID = @CountryID;
END;

-- GetAllCountries with joins
CREATE PROCEDURE SP_GetAllCountries
AS
BEGIN
    SELECT c.CountryID, c.CountryName, c.CountryCode, c.CreationDate, 
           u.UserID, u.UserName, u.MobileNo, u.EmailID
    FROM Country c
    INNER JOIN [User] u ON c.UserID = u.UserID;
END;

--insert
CREATE PROCEDURE SP_InsertCountry
@CountryName VARCHAR(100),
@CountryCode VARCHAR(50),
@UserID INT
AS
BEGIN
    INSERT INTO Country (CountryName, CountryCode, UserID)
    VALUES (@CountryName, @CountryCode, @UserID);
END;

--update
CREATE PROCEDURE UpdateCountry
@CountryID INT,
@CountryName VARCHAR(100),
@CountryCode VARCHAR(50)
AS
BEGIN
    UPDATE Country
    SET CountryName = @CountryName, CountryCode = @CountryCode
    WHERE CountryID = @CountryID;
END;

--delete
CREATE PROCEDURE SP_DeleteCountry
@CountryID INT
AS
BEGIN
    DELETE FROM Country WHERE CountryID = @CountryID;
END;

------- SP of State table
-- by id
CREATE PROCEDURE SP_GetStateByID
@StateID INT
AS
BEGIN
    SELECT * FROM State WHERE StateID = @StateID;
END;

--all
CREATE PROCEDURE SP_GetAllStates
AS
BEGIN
    SELECT * FROM State;
END;

--insert
CREATE PROCEDURE SP_InsertState
@CountryID INT,
@StateName VARCHAR(100),
@StateCode VARCHAR(50),
@UserID INT
AS
BEGIN
    INSERT INTO State (CountryID, StateName, StateCode, UserID)
    VALUES (@CountryID, @StateName, @StateCode, @UserID);
END;

--update
CREATE PROCEDURE SP_UpdateState
@StateID INT,
@StateName VARCHAR(100),
@StateCode VARCHAR(50)
AS
BEGIN
    UPDATE State
    SET StateName = @StateName, StateCode = @StateCode
    WHERE StateID = @StateID;
END;

--delete
CREATE PROCEDURE SP_DeleteState
@StateID INT
AS
BEGIN
    DELETE FROM State WHERE StateID = @StateID;
END;


------- SP of city table

--by id
CREATE PROCEDURE SP_GetCityByID
@CityID INT
AS
BEGIN
    SELECT * FROM City WHERE CityID = @CityID;
END;

--all
CREATE PROCEDURE SP_GetAllCities
AS
BEGIN
    SELECT * FROM City;
END;

--insert
CREATE PROCEDURE SP_InsertCity
@StateID INT,
@CountryID INT,
@CityName VARCHAR(100),
@STDCode VARCHAR(50),
@PinCode VARCHAR(6),
@UserID INT
AS
BEGIN
    INSERT INTO City (StateID, CountryID, CityName, STDCode, PinCode, UserID)
    VALUES (@StateID, @CountryID, @CityName, @STDCode, @PinCode, @UserID);
END;

--update
CREATE PROCEDURE SP_UpdateCity
@CityID INT,
@CityName VARCHAR(100),
@STDCode VARCHAR(50),
@PinCode VARCHAR(6)
AS
BEGIN
    UPDATE City
    SET CityName = @CityName, STDCode = @STDCode, PinCode = @PinCode
    WHERE CityID = @CityID;
END;

--delete
CREATE PROCEDURE SP_DeleteCity
@CityID INT
AS
BEGIN
    DELETE FROM City WHERE CityID = @CityID;
END;

--SP of user table
--by id
CREATE PROCEDURE SP_GetUserByID
@UserID INT
AS
BEGIN
    SELECT * FROM [User] WHERE UserID = @UserID;
END;

--all
CREATE PROCEDURE SP_GetAllUsers
AS
BEGIN
    SELECT * FROM [User];
END;

--insert
CREATE PROCEDURE SP_InsertUser
@UserName VARCHAR(100),
@MobileNo VARCHAR(50),
@EmailID VARCHAR(100)
AS
BEGIN
    INSERT INTO [User] (UserName, MobileNo, EmailID)
    VALUES (@UserName, @MobileNo, @EmailID);
END;

--update
CREATE PROCEDURE SP_UpdateUser
@UserID INT,
@UserName VARCHAR(100),
@MobileNo VARCHAR(50),
@EmailID VARCHAR(100)
AS
BEGIN
    UPDATE [User]
    SET UserName = @UserName, MobileNo = @MobileNo, EmailID = @EmailID
    WHERE UserID = @UserID;
END;

--delete
CREATE PROCEDURE SP_DeleteUser
@UserID INT
AS
BEGIN
    DELETE FROM [User] WHERE UserID = @UserID;
END;


INSERT INTO [dbo].[User] (UserName, MobileNo, EmailID, CreationDate)
VALUES 
('Rahul Sharma', '9876543210', 'rahul.sharma@gmail.com', GETDATE()),
('Priya Agarwal', '9823456789', 'priya.agarwal@yahoo.com', GETDATE()),
('Arjun Verma', '9898123456', 'arjun.verma@outlook.com', GETDATE()),
('Neha Patel', '9876509876', 'neha.patel@rediffmail.com', GETDATE()),
('Vishal Kumar', '9812345678', 'vishal.kumar@indiatimes.com', GETDATE()),
('Sneha Nair', '9934567890', 'sneha.nair@hotmail.com', GETDATE()),
('Ananya Mishra', '9845098765', 'ananya.mishra@gmail.com', GETDATE()),
('Karan Singh', '9876123450', 'karan.singh@yahoo.com', GETDATE()),
('Ravi Chopra', '9812765432', 'ravi.chopra@outlook.com', GETDATE()),
('Meera Iyer', '9898989898', 'meera.iyer@rediffmail.com', GETDATE());




INSERT INTO [dbo].[Country] (CountryName, CountryCode, UserID, CreationDate)
VALUES 
('India', 'IN', 1, GETDATE()),
('United States', 'US', 2, GETDATE()),
('United Kingdom', 'UK', 3, GETDATE()),
('Canada', 'CA', 4, GETDATE()),
('Australia', 'AU', 5, GETDATE());




INSERT INTO [dbo].[State] (CountryID, StateName, StateCode, UserID, CreationDate)
VALUES 
(1, 'Gujarat', 'GJ', 1, GETDATE()),
(1, 'Maharashtra', 'MH', 2, GETDATE()),
(1, 'Karnataka', 'KA', 3, GETDATE()),
(1, 'Tamil Nadu', 'TN', 4, GETDATE()),
(1, 'Uttar Pradesh', 'UP', 5, GETDATE()),
(1, 'Rajasthan', 'RJ', 6, GETDATE()),
(1, 'West Bengal', 'WB', 7, GETDATE()),
(1, 'Madhya Pradesh', 'MP', 8, GETDATE()),
(1, 'Bihar', 'BR', 9, GETDATE()),
(1, 'Punjab', 'PB', 10, GETDATE());




INSERT INTO [dbo].[City] (StateID, CountryID, CityName, STDCode, PinCode, UserID, CreationDate)
VALUES 
(1, 1, 'Ahmedabad', '079', '380001', 1, GETDATE()),
(2, 1, 'Mumbai', '022', '400001', 2, GETDATE()),
(3, 1, 'Bengaluru', '080', '560001', 3, GETDATE()),
(4, 1, 'Chennai', '044', '600001', 4, GETDATE()),
(5, 1, 'Lucknow', '0522', '226001', 5, GETDATE()),
(6, 1, 'Jaipur', '0141', '302001', 6, GETDATE()),
(7, 1, 'Kolkata', '033', '700001', 7, GETDATE()),
(8, 1, 'Bhopal', '0755', '462001', 8, GETDATE()),
(9, 1, 'Patna', '0612', '800001', 9, GETDATE()),
(10, 1, 'Chandigarh', '0172', '160001', 10, GETDATE());
