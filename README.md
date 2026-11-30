Omran Bder - YH26

# Inlämning 1: Databas för en liten bokhandel

## Beskrivning av databasen
Jag har skapat en databas för en liten bokhandel. Databasen håller koll på vilka böcker som finns i butiken, vilka kunder som handlar och vilka beställningar som görs.

## ER-diagram
![ER-diagram för liten bokhandel](images/er-diagram.png)

## Tabeller och nycklar

### 1. Kunder
Sparar uppgifter om kunderna.
* **KundID (PK):** Unikt ID för varje kund.
* **Namn:** Kundens namn.
* **Epost:** Kundens mejladress.
* **Telefon:** Kundens telefonnummer.
* **Adress:** Kundens adress.

### 2. Bocker
Sparar alla böcker som bokhandeln säljer.
* **ISBN (PK):** Unikt boknummer som identifierar boken.
* **Titel:** Vad boken heter.
* **Forfattare:** Vem som skrivit boken.
* **Pris:** Vad boken kostar.
* **Lagerstatus:** Hur många böcker som finns kvar i lager.

### 3. Bestallningar
Sparar information om själva ordern.
* **Ordernummer (PK):** Unikt nummer för varje beställning.
* **KundID (FK):** Kopplar beställningen till rätt kund i tabellen Kunder.
* **Datum:** Datumet då beställningen gjordes.
* **Totalbelopp:** Totala summan för hela beställningen.

### 4. Orderrader
Kopplar ihop beställningar och böcker så att en order kan innehålla flera olika böcker.
* **OrderradID (PK):** Unikt ID för varje rad i en beställning.
* **Ordernummer (FK):** Visar vilken beställning raden tillhör.
* **ISBN (FK):** Visar vilken bok som har beställts.
* **Antal:** Hur många exemplar av boken kunden köpte.
* **PrisVidKop:** Priset som boken kostade när köpet gjordes.

## Relationer
* **Kunder och Bestallningar (1:N):** En kund kan göra många beställningar, men en beställning tillhör bara en kund.
* **Bestallningar och Orderrader (1:N):** En beställning kan ha en eller flera orderrader.
* **Bocker och Orderrader (1:N):** Samma bok kan vara med på många olika orderrader i olika beställningar.

## Mina designval (Motivering)
* **Varför jag har tabellen Orderrader:** En beställning kan innehålla flera böcker och en bok kan köpas i många beställningar. För att lösa det på ett bra sätt i databasen behöver man en kopplingstabell i mitten (Orderrader).
* **Varför KundID är primärnyckel:** Två olika kunder kan heta samma sak, så det är säkrare att ge varje kund ett eget unikt nummer (KundID).
* **Varför ISBN är primärnyckel:** Alla böcker har redan ett eget unikt ISBN-nummer, så det passar bra att använda det direkt.
* **Varför jag sparar PrisVidKop:** Om bokhandeln höjer priset på en bok i framtiden ska det inte ändra priset på gamla kvitton och beställningar som redan är gjorda.
* **Datatyper:** Jag använder `DECIMAL` för priser istället för vanliga flyttal så att det inte blir fel med ören, och `NOT NULL` på viktiga fält så att man inte råkar spara en kund utan namn eller en bok utan titel.
