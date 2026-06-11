/* PECproduct.sas — adapted for Jenner
   Original: SAS Files/PEC SAS cleaning Files/PECproduct.sas
   Inline sample data replaces INFILE from /folders/myfolders/lab 3/
   LIBNAME MYLIB replaced with WORK; MODIFY replaced with SET
*/

DATA WORK.PECproduct;
INFILE DATALINES DSD DELIMITER=',' MISSOVER;
FORMAT prodDescription $40.;
FORMAT supplierName $10.;
INPUT prodid prodDescription $ price1 price2 unitCost supplierName $ productTypeID;
DATALINES;
1,Enumerator Polishing Equip,164.97,142.53,,PEC,3
2,Planetesimal Manufacturing Equip,347.28,307,,PEC,2
3,Tailor Jacks,509.78,429.74,399.66,TPC West,15
4,Miniaturizing Manufacturing Equip,456.24,379.59,,PEC,2
5,Sorting Machine,120.00,99.00,85.00,TPC East,1
6,Cleaning Supplies Kit,45.50,39.00,30.00,,5
7,Paper Shredder,89.99,79.00,60.00,,6
8,Widget Polishing Equip,200.00,175.00,150.00,TPC West,3
9,Industrial Cleaning Equip,500.00,450.00,400.00,PEC,3
28,Laser Scanner,300.00,250.00,200.00,PEC,5
;
RUN;

* Adding supplier address detail columns;
DATA WORK.PECproduct;
SET WORK.PECproduct;

LENGTH Supplier_ID $20;
LENGTH Supplier_addr1 $30;
LENGTH Supplier_addr2 $10;
LENGTH Supplier_City $20;
LENGTH Supplier_State $5;
LENGTH Supplier_Zip $10;

* Fixing product description abbreviations;
IF SUBSTR(prodDescription, LENGTH(prodDescription)-4) = 'Equip' THEN
  prodDescription = SUBSTR(prodDescription,1,LENGTH(prodDescription)-5)||" Equipment";

IF supplierName = "" THEN supplierName = "PEC";

* Updating supplier addresses;
IF supplierName = "PEC" THEN DO;
  Supplier_ID ="9001";
  Supplier_addr1="29843 Klingon Road";
  Supplier_addr2="Dept #2";
  Supplier_City="Naperville";
  Supplier_State="IL";
  Supplier_Zip="60563";
END;

IF supplierName = "TPC West" THEN DO;
  Supplier_ID ="9002";
  Supplier_addr1="21 E Bullard Avenue";
  Supplier_addr2="1";
  Supplier_City="Stratford";
  Supplier_State="NY";
  Supplier_Zip="13470";
END;

IF supplierName = "TPC East" THEN DO;
  Supplier_ID ="9003";
  Supplier_addr1="20021 Barnes Road";
  Supplier_addr2="1";
  Supplier_City="Fresno";
  Supplier_State="CA";
  Supplier_Zip="93650";
END;

* Correcting product type id;
IF prodid = 28 THEN productTypeID = 3;

RUN;

PROC PRINT DATA=WORK.PECproduct;
TITLE 'PEC Product - Cleaned with Supplier Details';
RUN;
