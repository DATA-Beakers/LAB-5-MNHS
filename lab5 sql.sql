create database LAB5_MNHS;
 use LAB5_MNHS;
 
 
 CREATE TABLE Patient (
 IID INT PRIMARY KEY,
 CIN VARCHAR(10) UNIQUE NOT NULL,
 FullName VARCHAR(100) NOT NULL,
 Birth DATE,
 Sex ENUM('M', 'F') NOT NULL,
 BloodGroup ENUM('A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+',
 'AB-'),
 Phone VARCHAR(15)
 );
 CREATE TABLE Hospital (
 HID INT PRIMARY KEY,
 Name VARCHAR(100) NOT NULL,
 City VARCHAR(50) NOT NULL,
 Region VARCHAR(50)
 );
 CREATE TABLE Department (
 DEP_ID INT,
 HID INT,
 Name VARCHAR(100) NOT NULL,
 Specialty VARCHAR(100),
 PRIMARY KEY ( DEP_ID),
 FOREIGN KEY (HID) REFERENCES Hospital(HID)
 );
 CREATE TABLE Staff (
 STAFF_ID INT PRIMARY KEY,
 FullName VARCHAR(100) NOT NULL,
 Status ENUM('Active','Retired') DEFAULT 'Active'
 );
 CREATE TABLE Work_in (
 STAFF_ID INT ,
 Dep_ID INT ,
 primary key(STAFF_ID,Dep_ID),
 FOREIGN KEY ( STAFF_ID ) REFERENCES Staff( STAFF_ID ) ,
 FOREIGN KEY ( Dep_ID ) REFERENCES Department( DEP_ID )
 );

 CREATE TABLE ClinicalActivity (
 CAID INT PRIMARY KEY,
 IID INT NOT NULL,
 STAFF_ID INT NOT NULL,
 DEP_ID INT NOT NULL,
 Date DATE NOT NULL,
 Time TIME,
 FOREIGN KEY (IID) REFERENCES Patient(IID),
 FOREIGN KEY (STAFF_ID) REFERENCES Staff(STAFF_ID),
 FOREIGN KEY (DEP_ID) REFERENCES Department(DEP_ID)
 );
 
 CREATE TABLE Appointment (
 CAID INT PRIMARY KEY,
 Reason VARCHAR(100),
 Status ENUM('Scheduled','Completed','Cancelled') DEFAULT
 'Scheduled',
 FOREIGN KEY (CAID) REFERENCES ClinicalActivity(CAID)
 );
 CREATE TABLE Emergency (
 CAID INT PRIMARY KEY,
 TriageLevel INT CHECK (TriageLevel BETWEEN 1 AND 5),
 Outcome ENUM('Discharged','Admitted','Transferred','Deceased'),
 FOREIGN KEY (CAID) REFERENCES ClinicalActivity(CAID)
 );
 CREATE TABLE Insurance (
 InsID INT PRIMARY KEY,
 Type ENUM('CNOPS','CNSS','RAMED','Private','None') NOT NULL
 );
 CREATE TABLE Expense (
 ExpID INT PRIMARY KEY,
 InsID INT,
 CAID INT UNIQUE NOT NULL,
 Total DECIMAL(10,2) NOT NULL CHECK (Total >= 0),
 FOREIGN KEY (InsID) REFERENCES Insurance(InsID),
 FOREIGN KEY (CAID) REFERENCES ClinicalActivity(CAID)
 );
 CREATE TABLE Medication (
 MID INT PRIMARY KEY,
 Name VARCHAR(100) NOT NULL,
 Form VARCHAR(50),
 Strength VARCHAR(50),
 ActiveIngredient VARCHAR(100),
 TherapeuticClass VARCHAR(100),
 Manufacturer VARCHAR(100)
 );
 
 CREATE TABLE Stock (
 HID INT,
 MID INT,
 StockTimestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
 UnitPrice DECIMAL(10,2) CHECK (UnitPrice >= 0),
 Qty INT DEFAULT 0 CHECK (Qty >= 0),
 ReorderLevel INT DEFAULT 10 CHECK (ReorderLevel >= 0),
 PRIMARY KEY (HID, MID, StockTimestamp),
 FOREIGN KEY (HID) REFERENCES Hospital(HID),
 FOREIGN KEY (MID) REFERENCES Medication(MID)
 );
 
 
 CREATE TABLE Prescription (
 PID INT PRIMARY KEY,
 CAID INT UNIQUE NOT NULL,
 DateIssued DATE NOT NULL,
 FOREIGN KEY (CAID) REFERENCES ClinicalActivity(CAID)
 );
 
 CREATE TABLE Includes (
 PID INT,
 MID INT,
 Dosage VARCHAR(100),
 Duration VARCHAR(50),
 PRIMARY KEY (PID, MID),
 FOREIGN KEY (PID) REFERENCES Prescription(PID),
 FOREIGN KEY (MID) REFERENCES Medication(MID)
 );
 CREATE TABLE ContactLocation (
 CLID INT PRIMARY KEY,
 City VARCHAR(50),
 Province VARCHAR(50),
 Street VARCHAR(100),
 Number VARCHAR(10),
 PostalCode VARCHAR(10),
 Phone_Location VARCHAR(15)
 );

 CREATE TABLE have (
 IID INT,
 CLID INT,
 PRIMARY KEY (IID, CLID),
 FOREIGN KEY (IID) REFERENCES Patient(IID),
 FOREIGN KEY (CLID) REFERENCES ContactLocation(CLID)
 );
 
CREATE TABLE Covers (
 InsID INT,
 IID INT,
 PRIMARY KEY (IID, InsID),
 FOREIGN KEY (IID) REFERENCES Patient(IID),
 FOREIGN KEY (InsID) REFERENCES Insurance(InsID)
 );
 
 
 ALTER TABLE Patient ADD Email VARCHAR(79);
 
 


INSERT INTO Patient (IID, CIN, FullName, Birth, Sex, BloodGroup, Phone, Email) VALUES
(1001, 'AA123456', 'Youssef ElMansouri', '1990-05-12', 'M', 'O+', '0612345678', 'youssef.elmansouri@example.com'),
(1002, 'BB234567', 'Fatima Zahra Idrissi', '1985-09-23', 'F', 'A+', '0623456789', 'f.zahra.idrissi@example.com'),
(1005, 'CC345678', 'Mohamed Amrani', '2000-01-15', 'M', 'B-', '0634567890', 'mohamed.amrani@example.com'),
(1008, 'DD456789', 'Khadija Benali', '1995-07-30', 'F', 'AB+', '0645678901', 'khadija.benali@example.com'),
(1010, 'EE567890', 'Nabil ElHassan', '1988-12-05', 'M', 'O-', '0656789012', 'nabil.elhassan@example.com'),
(1020, 'FF678901', 'Sara Boulahya', '1992-03-08', 'F', 'A-', '0667890123', 'sara.boulahya@example.com'),
(1025, 'GG789012', 'Yassine Oukili', '1979-06-20', 'M', 'B+', '0678901234', 'yassine.oukili@example.com');


INSERT INTO Hospital (HID, Name, City, Region) VALUES
(2001, 'Rabat General Hospital', 'Rabat', 'Rabat-Salé-Kénitra'),
(2004, 'Casablanca Medical Center', 'Casablanca', 'Casablanca-Settat'),
(2006, 'Fes University Hospital', 'Fes', 'Fes-Meknes'),
(2009, 'Marrakech Health Center', 'Marrakech', 'Marrakech-Safi'),
(2012, 'Tangier Regional Hospital', 'Tangier', 'Tanger-Tetouan-Al Hoceima'),
(2015, 'Rabat City Clinic', 'Rabat', 'Rabat-Salé-Kénitra'),
(2018, 'Ain Sebaa Health', 'Casablanca', 'Casablanca-Settat');


INSERT INTO Department (DEP_ID, HID, Name, Specialty) VALUES
(3001, 2001, 'Cardiology', 'Heart'),
(3005, 2001, 'Emergency', 'Emergency Care'),
(3010, 2004, 'Pediatrics', 'Child Care'),
(3012, 2004, 'Orthopedics', 'Bones'),
(3020, 2006, 'Neurology', 'Brain'),
(3035, 2015, 'General Medicine', 'General'),
(3038, 2018, 'Pharmacy Dept', 'Pharmacy');


INSERT INTO Staff (STAFF_ID, FullName, Status) VALUES
(4001, 'Dr. Ahmed Fassi', 'Active'),
(4002, 'Dr. Sara ElAlami', 'Active'),
(4005, 'Dr. Rachid Bennis', 'Active'),
(4008, 'Dr. Laila Idrissi', 'Retired'),
(4010, 'Dr. Salma Khalloufi', 'Active'),
(4020, 'Dr. Omar Nejjar', 'Active'),
(4025, 'Dr. Hana Merzouk', 'Active');


INSERT INTO Work_in (STAFF_ID, Dep_ID) VALUES
(4001, 3001),
(4001, 3005),
(4002, 3010),
(4005, 3012),
(4010, 3020),
(4020, 3035),
(4025, 3038);


INSERT INTO ClinicalActivity (CAID, IID, STAFF_ID, DEP_ID, Date, Time) VALUES
(5001, 1001, 4001, 3001, '2025-11-10', '09:00:00'),
(5004, 1002, 4002, 3010, '2025-11-12', '11:30:00'),
(5006, 1005, 4005, 3012, '2025-11-14', '14:00:00'),
(5009, 1008, 4001, 3005, '2025-11-15', '08:45:00'),
(5012, 1010, 4010, 3020, '2025-11-16', '13:15:00'),
(6001, 1001, 4001, 3005, '2025-11-10', '09:30:00'),
(6002, 1002, 4001, 3005, '2025-11-11', '10:00:00'),
(6003, 1005, 4005, 3012, '2025-11-12', '11:00:00'),
(6004, 1008, 4001, 3005, '2025-11-13', '12:00:00');


INSERT INTO Appointment (CAID, Reason, Status) VALUES
(5001, 'Routine checkup', 'Completed'),
(5004, 'Child vaccination', 'Scheduled'),
(5006, 'Bone fracture', 'Completed'),
(5009, 'Heart pain', 'Scheduled'),
(5012, 'Neurology consult', 'Cancelled'),
(6001, 'Emergency visit', 'Completed'),
(6002, 'Follow-up', 'Scheduled');



INSERT INTO Emergency (CAID, TriageLevel, Outcome) VALUES
(5001, 5, 'Admitted'),
(5004, 3, 'Admitted'),
(5006, 2, 'Discharged'),
(5009, 1, 'Transferred'),
(5012, 4, 'Discharged'),
(6001, 2, 'Admitted'),
(6002, 2, 'Admitted');

INSERT INTO Insurance (InsID, Type) VALUES
(6001, 'CNOPS'),
(6003, 'CNSS'),
(6005, 'RAMED'),
(6008, 'Private'),
(6010, 'None'),
(6015, 'Private'),
(6018, 'CNOPS');


INSERT INTO Expense (ExpID, InsID, CAID, Total) VALUES
(7001, 6001, 5001, 1200.50),
(7004, 6003, 5004, 800.00),
(7006, 6005, 5006, 500.75),
(7009, 6008, 5009, 1500.00),
(7012, 6010, 5012, 300.25),
(7015, 6015, 6001, 220.00),
(7018, 6018, 6002, 350.50);


INSERT INTO Medication (MID, Name, Form, Strength, ActiveIngredient, TherapeuticClass, Manufacturer) VALUES
(8001, 'Amoxicillin', 'Capsule', '500mg', 'Amoxicillin', 'Antibiotic', 'PharmaMaroc'),
(8004, 'Paracetamol', 'Tablet', '500mg', 'Paracetamol', 'Analgesic', 'CasablancaPharma'),
(8006, 'Ibuprofen', 'Tablet', '400mg', 'Ibuprofen', 'Anti-inflammatory', 'MediFes'),
(8009, 'Ciprofloxacin', 'Tablet', '500mg', 'Ciprofloxacin', 'Antibiotic', 'RabatPharma'),
(8012, 'Metformin', 'Tablet', '850mg', 'Metformin', 'Antidiabetic', 'MediCas'),
(8015, 'Azithromycin', 'Tablet', '250mg', 'Azithromycin', 'Antibiotic', 'PharmaCas');


INSERT INTO Stock (HID, MID, UnitPrice, Qty, ReorderLevel) VALUES
(2001, 8001, 150.00, 50, 10),
(2001, 8004, 50.00, 100, 20),
(2004, 8006, 120.00, 40, 15),
(2006, 8009, 180.00, 30, 10),
(2006, 8012, 90.00, 25, 5),
(2001, 8009, 170.00, 8, 10),
(2015, 8001, 220.00, 20, 10),
(2015, 8015, 190.00, 5, 10);


INSERT INTO Prescription (PID, CAID, DateIssued) VALUES
(9001, 5001, '2025-11-10'),
(9004, 5004, '2025-11-12'),
(9006, 5006, '2025-11-14'),
(9009, 5009, '2025-11-15'),
(9012, 5012, '2025-11-16'),
(9020, 6001, '2025-11-17'),
(9025, 6002, '2025-11-18');


INSERT INTO Includes (PID, MID, Dosage, Duration) VALUES
(9001, 8001, '1 capsule 3x/day', '7 days'),
(9004, 8004, '1 tablet 2x/day', '5 days'),
(9006, 8006, '1 tablet 3x/day', '10 days'),
(9009, 8009, '1 tablet 2x/day', '7 days'),
(9012, 8012, '1 tablet 1x/day', '30 days'),
(9020, 8001, '1 capsule 3x/day', '5 days'),
(9025, 8004, '1 tablet 2x/day', '7 days');


INSERT INTO ContactLocation (CLID, City, Province, Street, Number, PostalCode, Phone_Location) VALUES
(10001, 'Rabat', 'Rabat-Salé', 'Main Street', '12', '10000', '0611122233'),
(10004, 'Casablanca', 'Casablanca', 'Ocean Ave', '45', '20000', '0622233344'),
(10006, 'Fes', 'Fes', 'Old Medina', '8', '30000', '0633344455'),
(10009, 'Marrakech', 'Marrakech', 'Souk Road', '22', '40000', '0644455566'),
(10012, 'Tangier', 'Tangier', 'Harbor St', '7', '50000', '0655566677'),
(10015, 'Rabat', 'Rabat-Salé', 'Riad St', '3', '10001', '0677123456'),
(10018, 'Casablanca', 'Casablanca', 'Industry Rd', '58', '20001', '0678234567');


INSERT INTO have (IID, CLID) VALUES
(1001, 10001),
(1002, 10004),
(1005, 10006),
(1008, 10009),
(1010, 10012),
(1020, 10015),
(1025, 10018);


INSERT INTO Covers (InsID, IID) VALUES
(6001, 1001),
(6003, 1002),
(6005, 1005),
(6008, 1008),
(6010, 1010),
(6015, 1020),
(6018, 1025);






UPDATE Patient
SET Phone = '‪0622334455‬'
WHERE IID = 1002;



UPDATE Hospital
SET Region = 'Casablanca-Settat'
WHERE HID= 2001;




SELECT A.CAID
FROM Appointment A
WHERE A.status = 'Cancelled';

DELETE FROM Appointment 
WHERE CAID=5015;

SELECT *
FROM Patient 
ORDER BY FullName;

SELECT DISTINCT Type 
  FROM Insurance ;

SELECT *
FROM Staff s
JOIN Work_in wi ON s.STAFF_ID = wi.STAFF_ID
JOIN Department d ON wi.Dep_ID = d.DEP_ID
JOIN Hospital h ON d.HID = h.HID
WHERE h.City = 'Rabat';

SELECT 
	A.CAID,
    A.Reason,
    A.Status,
    C.Date AS AppointmentDate,
    C.Time AS AppointmentTime
FROM Appointment A
JOIN ClinicalActivity C ON A.CAID=C.CAID
WHERE A.Status = 'Scheduled'
	AND C.Date BETWEEN CURDATE() AND DATE_ADD(CURDATE(),INTERVAL 7 DAY);
    
SELECT
  D.NAME,
  COUNT(A.CAID) AS NumberOfAppointments
FROM Department AS D
JOIN ClinicalActivity AS C
  ON D.DEP_ID = C.DEP_ID
JOIN Appointment AS A
  ON C.CAID= A.CAID
GROUP BY D.Name ;

SELECT 
    h.HID,
    AVG(s.UnitPrice) AS AverageUnitPrice
FROM Hospital h
JOIN Stock s ON h.HID = s.HID
GROUP BY h.HID;

SELECT h.HID, h.Name, COUNT(e.CAID) AS EmergencyCount
FROM Hospital h
JOIN Department d ON d.HID = h.HID
JOIN ClinicalActivity c ON c.DEP_ID = d.DEP_ID
JOIN Emergency e ON e.CAID = c.CAID
GROUP BY h.HID, h.Name
HAVING COUNT(e.CAID) > 20;  

SELECT DISTINCT 
    m.MID,
    m.Name AS MedicationName,
    m.Form,
    m.Strength,
    m.ActiveIngredient,
    m.TherapeuticClass,
    m.Manufacturer,
    s.UnitPrice,
    h.Name AS HospitalName
FROM Medication m
JOIN Stock s ON m.MID = s.MID
JOIN Hospital h ON s.HID = h.HID
WHERE m.TherapeuticClass LIKE '%Antibiotic%'
  AND s.UnitPrice < 200;
  
SELECT S1.HID ,S1.MID, S1.UnitPrice
FROM Stock S1
WHERE (SELECT COUNT(*)
FROM Stock S2
WHERE S2.HID=S1.HID AND S2.UnitPrice  >S1.UnitPrice
)<3
ORDER BY S1.HID, S1.UnitPrice DESC;


SELECT
    d.Name AS DepartmentName,
    SUM(a.Status = 'Scheduled') AS ScheduledCount,
    SUM(a.Status = 'Completed') AS CompletedCount,
    SUM(a.Status = 'Cancelled') AS CancelledCount
FROM Department d
JOIN ClinicalActivity ca ON d.DEP_ID = ca.DEP_ID
JOIN Appointment a ON a.CAID = ca.CAID
GROUP BY d.Name;




SELECT p.IID, p.CIN, p.FullName, p.Phone
FROM Patient p
WHERE p.IID NOT IN (
    SELECT ca.IID
    FROM ClinicalActivity ca
    JOIN Appointment a ON ca.CAID = a.CAID
    WHERE a.Status = 'Scheduled'
    AND ca.Date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
);

SELECT
    S.STAFF_ID,
    S.FullName AS StaffName,
    D.HID AS HospitalID,
    COUNT(*) AS StaffAppointments,
    COUNT(*) * 100.0 / H.TotalHospitalAppointments AS PercentageShare
FROM Staff S
JOIN ClinicalActivity C ON S.STAFF_ID = C.STAFF_ID
JOIN Appointment A ON C.CAID = A.CAID
JOIN Department D ON C.DEP_ID = D.DEP_ID
JOIN (
    SELECT D.HID, COUNT(*) AS TotalHospitalAppointments
    FROM ClinicalActivity C
    JOIN Appointment A ON C.CAID = A.CAID
    JOIN Department D ON C.DEP_ID = D.DEP_ID
    GROUP BY D.HID
) H ON D.HID = H.HID
GROUP BY S.STAFF_ID, S.FullName, D.HID, H.TotalHospitalAppointments;

SELECT 
	S.MID ,
    S.HID ,
    H.Name ,
    M.Name
FROM Stock S
JOIN Hospital H on H.HID=S.HID
JOIN Medication M on M.MID=S.MID
WHERE 
	S.Qty <S.reorderLevel
ORDER BY S.MID ,H.HID; 

SELECT H.Name 
FROM Hospital AS H
WHERE NOT EXISTS (
   SELECT *
   FROM Medication AS M
   WHERE M.TherapeuticClass = 'Antibiotic' 
         AND NOT EXISTS (
                 SELECT *
                 FROM Stock AS S
                 WHERE S.HID = H.HID
                         AND S.MID = M.MID
         )
);

SELECT 
    H.HID,
    H.Name AS HospitalName,
    M.TherapeuticClass,
    AVG(S.UnitPrice) AS AvgUnitPrice_Hospital,
    AVG(S.UnitPrice) >
    (
        SELECT AVG(S2.UnitPrice)
        FROM Stock S2
        JOIN Medication M2 ON M2.MID = S2.MID
        WHERE M2.TherapeuticClass = M.TherapeuticClass
    ) AS AboveCityAverage
FROM Stock S
JOIN Hospital H ON H.HID = S.HID
JOIN Medication M ON M.MID = S.MID
GROUP BY 
    H.HID,
    H.Name,
    M.TherapeuticClass
ORDER BY 
    M.TherapeuticClass,
    H.HID;

SELECT
    P.IID AS PatientID,
    P.FullName,
    MIN(C.Date) AS NextAppointmentDate
FROM Patient P
JOIN ClinicalActivity C ON P.IID = C.IID
JOIN Appointment A ON C.CAID = A.CAID
WHERE C.Date >= CURDATE()       
  AND A.Status = 'Scheduled'   
GROUP BY P.IID, P.FullName
ORDER BY NextAppointmentDate;

SELECT p.IID, p.CIN, p.FullName, 
       COUNT(e.CAID) as emergency_visits,
       MAX(ca.Date) as latest_emergency_date
FROM Patient p
JOIN ClinicalActivity ca ON p.IID = ca.IID
JOIN Emergency e ON ca.CAID = e.CAID
GROUP BY p.IID, p.CIN, p.FullName
HAVING COUNT(e.CAID) >= 2 
   AND MAX(ca.Date) >= DATE_SUB(CURDATE(), INTERVAL 14 DAY);
   
SELECT 
    H.HID,
    H.City AS cityName,
    H.Name AS HospitalName,
    COUNT(A.CAID) AS NCA
FROM ClinicalActivity C
JOIN Appointment A ON A.CAID = C.CAID
JOIN Department D ON D.DEP_ID = C.DEP_ID
JOIN Hospital H ON H.HID = D.HID
WHERE 
    A.Status = 'Completed'
    AND C.Date >= DATE_SUB(CURDATE(), INTERVAL 90 DAY)
GROUP BY H.HID, H.City, H.Name
ORDER BY H.City, NCA DESC;

SELECT 
    H.City,
    M.Name AS Medication,
    MIN(S.UnitPrice) AS MinPrice,
    MAX(S.UnitPrice) AS MaxPrice,
    (MAX(S.UnitPrice) - MIN(S.UnitPrice)) / MIN(S.UnitPrice) AS PriceSpread
FROM Stock AS S
JOIN Hospital AS H
    ON S.HID = H.HID
JOIN Medication AS M
    ON S.MID = M.MID
GROUP BY H.City, M.MID, M.Name
HAVING (MAX(S.UnitPrice) - MIN(S.UnitPrice)) / MIN(S.UnitPrice) > 0.3;

SELECT *
FROM Stock
WHERE Qty < 0
   OR UnitPrice <= 0;
   
   
