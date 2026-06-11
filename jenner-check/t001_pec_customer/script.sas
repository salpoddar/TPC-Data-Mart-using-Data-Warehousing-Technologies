/* PECcustomer.sas — adapted for Jenner
   Original: SAS Files/PEC SAS cleaning Files/PECcustomer.sas
   Inline sample data replaces INFILE from /folders/myfolders/lab 3/
   LIBNAME MYLIB replaced with WORK
*/

DATA WORK.PECcustomer;
INFILE DATALINES DSD DELIMITER=',' MISSOVER;
FORMAT name $40.;
FORMAT addr1    $50.;
FORMAT city $20.;
FORMAT state $20.;
FORMAT custtype $24.;
INPUT custID name $ addr1 $ city $ state $ zip custtype $;
DATALINES;
1,Haynes ,2920 Auctor St.,Syracuse,DE,56656,USGOVT
2,Rudyard-Knapp ,9261 Nulla St.,Sault Ste. Marie,LA,94298,STATELOCALGOVT
3,Baxter May ,796-2366 Vel Ave,Meriden,FL,58328,COMMERCIAL
4,Maya Brewer ,P O  Box 825,,DE,9656,USGOVT
5,Ace Corp Inc. ,10 Main Dr.,Portland,OR,97201,COMERCIAL
6,Johnson Co. ,5 Oak Rd.,Boston,MA,02108,EDUCATION
7,Smith Inc ,20 Pine Ave.,Dallas,TX,75201,COMMERCIAL
8,Anderson Incorporated ,100 Elm Blvd.,Chicago,IL,60601,EDUCATION
9,Tech Solutions Inc ,200 Market Av.,Denver,CO,80202,COMMERCIAL
10,Global Ventures Inc.,300 River Rd.,Austin,TX,78701,EDUCATION
;
RUN;

DATA WORK.PECcustomer;
SET WORK.PECcustomer;

* Trimming strings;
name = TRIM(name);
addr1 = TRIM(addr1);
city = TRIM(city);
state = TRIM(state);
custtype = TRIM(custtype);

* Handling Missing Values;
IF MISSING(city) THEN DO; city = 'Syracuse'; state = 'DE'; custtype = 'USGOVT'; zip = 56656; END;
IF zip<10000 THEN zip = 98297;

* Handling abbreviations;
addr1 = TRANWRD(addr1,'St.','Street');
addr1 = TRANWRD(addr1,'Ave','Avenue');
addr1 = TRANWRD(addr1,'Av.','Avenue');
addr1 = TRANWRD(addr1,'Rd.','Road');
addr1 = TRANWRD(addr1,'Dr.','Drive');
addr1 = TRANWRD(addr1,'Co.','Corporation');
addr1 = TRANWRD(addr1,'Inc.','Incorporated');
addr1 = TRANWRD(addr1,'Inc','Incorporated');

* Removing periods and commas;
addr1 = TRANWRD(addr1,".","");

* Standardizing customer type;
custtype = TRANWRD(custtype,'STATELOCALGOVT','State/Local Government');
custtype = TRANWRD(custtype,'COMMERCIAL','Commercial');
custtype = TRANWRD(custtype,'COMERCIAL','Commercial');
custtype = TRANWRD(custtype,'EDUCATION','Education');
custtype = TRANWRD(custtype,'USGOVT','US Government');

RUN;

* Adding addr2;
DATA WORK.PECcustomer;
SET WORK.PECcustomer;
addr2 = 'Suite 999';
RUN;

PROC PRINT DATA=WORK.PECcustomer;
TITLE 'PEC Customer - Cleaned';
RUN;
