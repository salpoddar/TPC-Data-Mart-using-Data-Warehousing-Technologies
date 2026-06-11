/* PECinvoice.sas — adapted for Jenner
   Original: SAS Files/PEC SAS cleaning Files/PECinvoice.sas
   Inline sample data replaces INFILE from /folders/myfolders/lab 3/
   LIBNAME MYLIB replaced with WORK; MODIFY replaced with SET
*/

DATA WORK.PECinvoice;
INFILE DATALINES DSD DELIMITER=',' MISSOVER;
FORMAT salesDate $10.;
FORMAT shipMethod $10.;
FORMAT paymentMethod $10.;
FORMAT orderMethod $10.;
FORMAT orderDate $10.;
INPUT Invoice custID salesDate $ prodid amt qty shipMethod $
      shipCost paymentMethod $ orderMethod $ orderDate $ discounted;
DATALINES;
1,29,07/19/09,25,317,20,air,19.02,cod,email,07/05/09,0
2,29,11/21/05,40,341,193,aiir,17.05,cod,email,11/09/05,0
3,29,7/13/09,13,314,78,trran,21.98,cod,internet,6/15/09,0
4,29,07/12/09,28,152,54,trainn,1.52,cod,email,06/28/09,0
5,33,200805-16,21,355,104,trrain,7.1,cod,phone,05/31/09,0
6,25,04/15/08,30,200,50,truck,12.50,charge,phone,04/10/08,1
7,30,08/22/07,15,450,75,tuck,8.75,charge,internet,07/18/07,0
8,28,28,12,180,30,air,5.00,cod,email,07/10/07,0
12485,99,01/15/09,5,100,10,air,3.00,charge,email,01/10/09,0
10,45,08/5/09,18,220,40,trick,9.00,cod,phone,08/01/09,0
;
RUN;

DATA WORK.PECinvoice;
SET WORK.PECinvoice;

* Correcting specific records;
IF Invoice = 12485 THEN DO;
  custID = 33; salesDate = '04/01/09'; prodid = 21; amt = 355; qty = 104;
  shipMethod = 'train'; shipCost = 7.1; paymentMethod = 'cod';
  orderMethod = 'phone'; orderDate = '05/31/09';
END;

IF salesDate = '28' THEN DO;
  custID = 25563; salesDate = '07/15/05'; prodid = 28; amt = 116; qty = 100;
  shipMethod = 'air'; shipCost = 9.28; paymentMethod = 'charge';
  orderMethod = 'email'; orderDate = '07/10/07';
END;

IF salesDate = '200805-16' THEN salesDate = '05/16/08';

* Correcting sales date format;
salesDate = TRANSLATE(salesDate,'-','/');
day = SCAN(salesDate,2,'-');
month = SCAN(salesDate,1,'-');
year = SCAN(salesDate,3,'-');
num_year = input(year,8.);
IF LENGTH(day)<2 THEN day = ("0"||day);
IF LENGTH(month)<2 THEN month = ("0"||month);
IF num_year<19 THEN year = ("20"||year); ELSE year = ("19"||year);
salesDate = cats(year,"-",month,"-",day);

* Correcting order date format;
orderDate = TRANSLATE(orderDate,'-','/');
day = SCAN(orderDate,2,'-');
month = SCAN(orderDate,1,'-');
year = SCAN(orderDate,3,'-');
num_year = input(year,8.);
IF LENGTH(day)<2 THEN day = ("0"||day);
IF LENGTH(month)<2 THEN month = ("0"||month);
IF num_year<19 THEN year = ("20"||year); ELSE year = ("19"||year);
orderDate = cats(year,"-",month,"-",day);

* Correcting shipping method typos;
IF shipMethod IN ('trran','trrain','trainn') THEN shipMethod = 'train';
IF shipMethod IN ('trick','tuck') THEN shipMethod = 'truck';
IF shipMethod IN ('aiir') THEN shipMethod = 'air';

RUN;

PROC PRINT DATA=WORK.PECinvoice;
TITLE 'PEC Invoice - Cleaned Dates and Shipping Methods';
VAR Invoice custID salesDate prodid amt qty shipMethod paymentMethod orderDate;
RUN;
