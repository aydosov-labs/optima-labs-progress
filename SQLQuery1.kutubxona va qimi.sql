CREATE DATABASE Universitet_kutubxonasi;
GO
USE Universitet_kutubxonasi;
GO
CREATE TABLE Fakultetlar (fakultet_id INT PRIMARY KEY,nomi varchar(50))
CREATE TABLE Oquvchilar (oquvchilar_id INT PRIMARY KEY,fakultet_id INT,FOREIGN KEY (fakultet_id) REFERENCES Fakultetlar(fakultet_id),ism_sh VARCHAR(100),rol VARCHAR(50),guruh VARCHAR(50),telefon NVARCHAR(50))
CREATE TABLE Bibliotekar (xodim_id INT PRIMARY KEY,ism_sh VARCHAR(50),lavozimi VARCHAR(50))
CREATE TABLE Kategoriyalar (kategoriya_id INT PRIMARY KEY,nomi VARCHAR(50))
CREATE TABLE Mualiflar (mualif_id INT PRIMARY KEY,ism_sh VARCHAR(50),davlati VARCHAR(50))
CREATE TABLE Kitoblar (kitob_id INT PRIMARY KEY,nomi VARCHAR(50),isbn VARCHAR(50),nashr_yilli INT,kategoriya_id INT,FOREIGN KEY (kategoriya_id) REFERENCES Kategoriyalar(kategoriya_id))
CREATE TABLE Kitob_mualiflari (kitob_id INT,FOREIGN KEY (kitob_id) REFERENCES Kitoblar(kitob_id),mualif_id INT,FOREIGN KEY (mualif_id) REFERENCES Mualiflar(mualif_id))
CREATE TABLE Kitob_nusxalari(nusxa_id INT PRIMARY KEY ,kitob_id INT,FOREIGN KEY (kitob_id) REFERENCES Kitoblar(kitob_id),holati VARCHAR(50),inventar_raqami NVARCHAR(50))
CREATE TABLE Kitob_aylanmasi (ijara_id INT PRIMARY KEY,nusxa_id INT,FOREIGN KEY (nusxa_id) REFERENCES Kitob_nusxalari(nusxa_id),xodim_id INT,FOREIGN KEY (xodim_id) REFERENCES Bibliotekar(xodim_id),olingan_sana DATE,qaytarish_mudati DATE,qaytarilgan_sana DATE,jarima DECIMAL(18,2),oquvchilar_id INT,FOREIGN KEY (oquvchilar_id) REFERENCES Oquvchilar(oquvchilar_id))
GO
INSERT INTO Fakultetlar (fakultet_id,nomi) VALUES (57200,'Menejment')
INSERT INTO Oquvchilar (oquvchilar_id,fakultet_id,ism_sh,rol,guruh,telefon) VALUES (3,57200,'Abdurahmonov Shaxriyor','Talaba','60-25','+998905674832')
INSERT INTO Bibliotekar (xodim_id,ism_sh,lavozimi) VALUES (456,'Maxmudov Nurqanat','Kitobchi')
INSERT INTO Kategoriyalar (kategoriya_id,nomi) VALUES (45,'Qurulishda Axborot Txnologiyalari')
INSERT INTO Mualiflar (mualif_id,ism_sh,davlati) VALUES (14,'Mahmudov Jamshid','Navoyi')
INSERT INTO Kitoblar (kitob_id,nomi,isbn,nashr_yilli,kategoriya_id) values (34,'Ilm yoli','978-9943-25-410-7',2018,45)
INSERT INTO Kitob_mualiflari (kitob_id,mualif_id) VALUES (34,14)
INSERT INTO Kitob_nusxalari (nusxa_id,kitob_id,holati,inventar_raqami) VALUES (890,34,'Dabdala','230-09-600')
INSERT INTO Kitob_aylanmasi (ijara_id,nusxa_id,xodim_id,olingan_sana,jarima,oquvchilar_id) VALUES (907,890,456,'2021-04-24',7000000,3)
GO
UPDATE Oquvchilar
SET ism_sh='turaboyev Muxamadali' 
WHERE Oquvchilar_id=3


