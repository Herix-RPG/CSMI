CREATE TABLE Keepers (
    KeeperID VARCHAR(5) PRIMARY KEY,
    KeeperName VARCHAR(50),
    KeeperDoB VARCHAR(20),
    KeeperRank VARCHAR(20)
);

CREATE TABLE Species (
    SpeciesID VARCHAR(5) PRIMARY KEY,
    SpeciesType VARCHAR(50),
    SpeciesGroup VARCHAR(50),
    Lifestyle VARCHAR(50),
    ConservationStatus VARCHAR(50)
);

CREATE TABLE Diets (
    DietID VARCHAR(5),
    DietType VARCHAR(50),
    FeedsPerDay INT
);

CREATE TABLE Enclosures (
    EnclosureID VARCHAR(5),
    EnclosureType VARCHAR(50),
    EnclosureLocation VARCHAR(50)
);

CREATE TABLE Animals (
    AnimalID VARCHAR(5) PRIMARY KEY,
    AnimalName VARCHAR(50),
    Gender CHAR(1),
    YearOfArrival INT,
    SpeciesID VARCHAR(5),
    DietID VARCHAR(5),
    KeeperID VARCHAR(5),
    EnclosureID VARCHAR(5)
);

INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank)
VALUES ('K1','Dave','18-06-64','Senior');

INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank)
VALUES ('K2','Kayden','21-01-85','Junior');

INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank)
VALUES ('K3','Suki','09-08-98','Standard');

INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank)
VALUES ('K4','Temi','16-04-00','Senior');

INSERT INTO Animals
(AnimalID, AnimalName, Gender, YearOfArrival, SpeciesID, DietID, KeeperID, EnclosureID)
VALUES
('A3','Geoffrey','M',2018,'S3','D1','K1','E2');

INSERT INTO Animals
(AnimalID, AnimalName, Gender, YearOfArrival, SpeciesID, DietID, KeeperID, EnclosureID)
VALUES
('A4','Oliver','M',2011,'S4','D1','K1','E1');

INSERT INTO Animals
(AnimalID, AnimalName, Gender, YearOfArrival, SpeciesID, DietID, KeeperID, EnclosureID)
VALUES
('A6','Roger','M',2000,'S6','D2','K2','E3');

INSERT INTO Animals
(AnimalID, AnimalName, Gender, YearOfArrival, SpeciesID, DietID, KeeperID, EnclosureID)
VALUES
('A7','Clive','M',2013,'S7','D3','K2','E3');

INSERT INTO Animals
(AnimalID, AnimalName, Gender, YearOfArrival, SpeciesID, DietID, KeeperID, EnclosureID)
VALUES
('A8','Eddie','M',2016,'S8','D2','K2','E4');

INSERT INTO Species
(SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus)
VALUES
('S3','Gorilla','Mammal','Troop','Threatened');

INSERT INTO Species
(SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus)
VALUES
('S4','Orang-utan','Mammal','Solitary','Critically Endangered');

INSERT INTO Species
(SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus)
VALUES
('S6','Rhinoceros','Mammal','Solitary','Critically Endangered');

INSERT INTO Species
(SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus)
VALUES
('S7','Crocodile','Reptile','Social','Vulnerable');

INSERT INTO Species
(SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus)
VALUES
('S8','Elephant','Mammal','Herd','Threatened');

INSERT INTO Diets (DietID, DietType, FeedsPerDay)
VALUES ('D1','Omnivore',6);

INSERT INTO Diets (DietID, DietType, FeedsPerDay)
VALUES ('D2','Herbivore',6);

INSERT INTO Diets (DietID, DietType, FeedsPerDay)
VALUES ('D3','Carnivore',4);

INSERT INTO Enclosures
(EnclosureID, EnclosureType, EnclosureLocation)
VALUES ('E1','Moat','North');

INSERT INTO Enclosures
(EnclosureID, EnclosureType, EnclosureLocation)
VALUES ('E2','Glass','North');

INSERT INTO Enclosures
(EnclosureID, EnclosureType, EnclosureLocation)
VALUES ('E3','Fence','South');

INSERT INTO Enclosures
(EnclosureID, EnclosureType, EnclosureLocation)
VALUES ('E4','Walled','South');

INSERT INTO Enclosures
(EnclosureID, EnclosureType, EnclosureLocation)
VALUES ('E5','Pen','South');

SELECT
    Animals.AnimalName,
    Keepers.KeeperName
FROM Animals
INNER JOIN Keepers
ON Animals.KeeperID = Keepers.KeeperID;

SELECT
    Animals.AnimalName,
    Species.SpeciesType
FROM Animals
INNER JOIN Species
ON Animals.SpeciesID = Species.SpeciesID;

SELECT
    Animals.AnimalName,
    Enclosures.EnclosureType,
    Enclosures.EnclosureLocation
FROM Animals
INNER JOIN Enclosures
ON Animals.EnclosureID = Enclosures.EnclosureID;

SELECT
    Animals.AnimalName,
    Species.SpeciesType,
    Species.ConservationStatus
FROM Animals
INNER JOIN Species
ON Animals.SpeciesID = Species.SpeciesID
WHERE Species.ConservationStatus = 'Endangered';

SELECT
    Animals.AnimalName,
    Keepers.KeeperName
FROM Animals
INNER JOIN Keepers
ON Animals.KeeperID = Keepers.KeeperID
WHERE Keepers.KeeperName = 'Dave';

SELECT
    AnimalName,
    YearOfArrival
FROM Animals
WHERE YearOfArrival > 2010;