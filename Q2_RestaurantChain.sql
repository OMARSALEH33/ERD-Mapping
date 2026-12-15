CREATE DATABASE RestaurantChainDB;
GO

USE RestaurantChainDB;
GO

CREATE TABLE Restaurants (
    Restaurant_ID INT PRIMARY KEY,
    Restaurant_Name VARCHAR(100) NOT NULL,
    Street VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Opening_Date DATE NOT NULL,
    Head_Chef_ID INT UNIQUE,
    Head_Chef_Start_Date DATE
);

CREATE TABLE Chefs (
    Chef_ID INT PRIMARY KEY,
    FName VARCHAR(50) NOT NULL,
    LName VARCHAR(50) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    Restaurant_ID INT NOT NULL,
    Super_ID INT NULL,
    FOREIGN KEY (Restaurant_ID) REFERENCES Restaurants(Restaurant_ID),
    FOREIGN KEY (Super_ID) REFERENCES Chefs(Chef_ID)
);

ALTER TABLE Restaurants
ADD CONSTRAINT FK_Restaurants_HeadChef
FOREIGN KEY (Head_Chef_ID) REFERENCES Chefs(Chef_ID);

CREATE TABLE Chef_Specialties (
    Chef_ID INT NOT NULL,
    Specialty VARCHAR(50) NOT NULL,
    PRIMARY KEY (Chef_ID, Specialty),
    FOREIGN KEY (Chef_ID) REFERENCES Chefs(Chef_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Tables (
    Restaurant_ID INT NOT NULL,
    Table_Number INT NOT NULL,
    Number_Of_Seats INT NOT NULL,
    Location VARCHAR(20) NOT NULL,
    PRIMARY KEY (Restaurant_ID, Table_Number),
    FOREIGN KEY (Restaurant_ID) REFERENCES Restaurants(Restaurant_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Dishes (
    Dish_Code VARCHAR(20) PRIMARY KEY,
    Dish_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Chef_ID INT NOT NULL,
    FOREIGN KEY (Chef_ID) REFERENCES Chefs(Chef_ID)
);

CREATE TABLE Ingredients (
    Ingredient_ID INT PRIMARY KEY,
    Ingredient_Name VARCHAR(100) NOT NULL,
    Unit VARCHAR(20) NOT NULL
);

CREATE TABLE Restaurant_Dishes (
    Restaurant_ID INT NOT NULL,
    Dish_Code VARCHAR(20) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (Restaurant_ID, Dish_Code),
    FOREIGN KEY (Restaurant_ID) REFERENCES Restaurants(Restaurant_ID),
    FOREIGN KEY (Dish_Code) REFERENCES Dishes(Dish_Code)
);

CREATE TABLE Dish_Ingredients (
    Dish_Code VARCHAR(20) NOT NULL,
    Ingredient_ID INT NOT NULL,
    Quantity DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (Dish_Code, Ingredient_ID),
    FOREIGN KEY (Dish_Code) REFERENCES Dishes(Dish_Code),
    FOREIGN KEY (Ingredient_ID) REFERENCES Ingredients(Ingredient_ID)
);
