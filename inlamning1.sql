-- Omran Bder - YH26
-- Inlämning 1: Databas för en liten bokhandel

-- ==========================================
-- 1. SKAPA DATABASEN
-- ==========================================
DROP DATABASE IF EXISTS liten_bokhandel;
CREATE DATABASE liten_bokhandel;
USE liten_bokhandel;

-- ==========================================
-- 2. SKAPA TABELLER
-- ==========================================

-- Tabell för kunder
CREATE TABLE Kunder (
    KundID INT AUTO_INCREMENT PRIMARY KEY,
    Namn VARCHAR(100) NOT NULL,
    Epost VARCHAR(150) NOT NULL UNIQUE,
    Telefon VARCHAR(20),
    Adress VARCHAR(200) NOT NULL
);

-- Tabell för böcker
CREATE TABLE Bocker (
    ISBN VARCHAR(13) PRIMARY KEY,
    Titel VARCHAR(200) NOT NULL,
    Forfattare VARCHAR(100) NOT NULL,
    Pris DECIMAL(10, 2) NOT NULL,
    Lagerstatus INT NOT NULL DEFAULT 0
);

-- Tabell för beställningar
CREATE TABLE Bestallningar (
    Ordernummer INT AUTO_INCREMENT PRIMARY KEY,
    KundID INT NOT NULL,
    Datum DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Totalbelopp DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (KundID) REFERENCES Kunder(KundID)
);

-- Tabell för orderrader (kopplar ihop Bestallningar och Bocker)
CREATE TABLE Orderrader (
    OrderradID INT AUTO_INCREMENT PRIMARY KEY,
    Ordernummer INT NOT NULL,
    ISBN VARCHAR(13) NOT NULL,
    Antal INT NOT NULL,
    PrisVidKop DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (Ordernummer) REFERENCES Bestallningar(Ordernummer),
    FOREIGN KEY (ISBN) REFERENCES Bocker(ISBN)
);

-- ==========================================
-- 3. LÄGG IN TESTDATA
-- ==========================================

INSERT INTO Kunder (Namn, Epost, Telefon, Adress) VALUES
('Anna Andersson', 'anna@exempel.se', '070-1112233', 'Storgatan 1, Stockholm'),
('Erik Svensson', 'erik@exempel.se', '073-4445566', 'Kungsgatan 5, Göteborg');

INSERT INTO Bocker (ISBN, Titel, Forfattare, Pris, Lagerstatus) VALUES
('9789100181234', 'Databaser för nybörjare', 'Johan Berg', 349.00, 12),
('9789127145678', 'Pippi Långstrump', 'Astrid Lindgren', 149.00, 25),
('9789113098765', 'Män som hatar kvinnor', 'Stieg Larsson', 199.00, 8);

INSERT INTO Bestallningar (KundID, Datum, Totalbelopp) VALUES
(1, '2026-11-28 14:30:00', 498.00),
(2, '2026-11-29 10:15:00', 398.00);

INSERT INTO Orderrader (Ordernummer, ISBN, Antal, PrisVidKop) VALUES
(1, '9789100181234', 1, 349.00),
(1, '9789127145678', 1, 149.00),
(2, '9789113098765', 2, 199.00);

-- ==========================================
-- 4. ENKEL SELECT-FRÅGA FÖR ATT VISA DATA
-- ==========================================

-- Visar alla böcker i bokhandeln
SELECT * FROM Bocker;

-- Visar alla beställningar med kundnamn och boktitel
SELECT 
    b.Ordernummer,
    k.Namn AS Kund,
    bok.Titel AS Bok,
    o.Antal,
    o.PrisVidKop,
    b.Totalbelopp
FROM Bestallningar b
JOIN Kunder k ON b.KundID = k.KundID
JOIN Orderrader o ON b.Ordernummer = o.Ordernummer
JOIN Bocker bok ON o.ISBN = bok.ISBN;
