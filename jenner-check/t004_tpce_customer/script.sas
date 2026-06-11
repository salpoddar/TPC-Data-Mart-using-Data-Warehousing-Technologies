/* TPCE_customer.sas — adapted for Jenner
   Original: SAS Files/TPC E/program/TPCE_customer.sas
   Inline sample data (with duplicate CustIDs) replaces INFILE
   from /folders/myfolders/Lab3/; MyLib replaced with WORK; MODIFY→SET
*/

* TPC_E customer cleaning;
DATA WORK.TPCEcustomer;
INFILE DATALINES DSD DELIMITER=',' MISSOVER;
FORMAT NAME $100.;
FORMAT ADDR1 $50.;
FORMAT ADDR2 $50.;
FORMAT CITY $30.;
FORMAT STATE $20.;
FORMAT ZIP $5.;
FORMAT CustTypeID $10.;
INPUT CustID NAME $ ADDR1 $ ADDR2 $ CITY $ STATE $ ZIP $ CustTypeID $;
DATALINES;
0,Specialty Teleconstructors Inc.,Suite 999,1570 Hordes Drive,Columbia,SC,29260,F
1,Room Plus Inc,Suite 836,6037 Ecuadorian Street,Clinton,MI,49236,C
2,Motts Holdings Corp,Suite 999,1618 Greenland Street,Tallahassee,FL,32304,E
3,Beckman Coulter Inc,,5841 Pervades Drive,Fairfax,VA,22035,E
4,Global Solutions Co,Suite 101,900 Main Street,Denver,CO,80201,C
5,Pharma Dynamics Inc,Suite 202,400 Park Avenue,Chicago,IL,60601,F
1,Room Plus Inc,Suite 836,6037 Ecuadorian Street,Clinton,MI,49236,C
6,Health Sciences Inc,Suite 303,750 Oak Boulevard,Seattle,WA,98101,E
7,Pacific Holdings Co,,100 Harbor View,San Francisco,CA,94102,C
3,Beckman Coulter Inc,,5841 Pervades Drive,Fairfax,VA,22035,E
8,National Systems Inc,Suite 404,200 Capitol Drive,Austin,TX,78701,F
9,Great Lakes Corp,Suite 505,300 Lakeside Road,Cleveland,OH,44114,C
10,Alpha Partners Inc,,500 University Ave,Princeton,NJ,8540,E
11,Tech Works Inc,Suite 606,123 Innovation Way,Boston,MA,02110,C
12,Southern Systems Corp,Suite 707,456 Commerce Street,Atlanta,GA,30301,F
;
RUN;

proc sort DATA = WORK.TPCEcustomer noduprecs;
by CustID;
RUN;

DATA WORK.TPCEcustomer;
SET WORK.TPCEcustomer;

* Trimming strings;
NAME = TRIM(NAME);
ADDR1 = TRIM(ADDR1);
ADDR2 = TRIM(ADDR2);
CITY = TRIM(CITY);
STATE = TRIM(STATE);
ZIP = TRIM(ZIP);
CustTypeID = TRIM(CustTypeID);

* Handling Missing Values;
IF MISSING(ADDR1) THEN ADDR1 = 'Suite 999';
IF Length(ZIP) = 3 THEN ZIP = "00" || ZIP;
IF Length(ZIP) = 4 THEN ZIP = "0" || ZIP;
IF FINDW(NAME,'Inc') > 0 THEN NAME = TRANWRD(NAME,'Inc','Incorporated');
IF FINDW(NAME,'Co') > 0 THEN NAME = TRANWRD(NAME,'Co','Company');
IF FINDW(NAME,'Corp') > 0 THEN NAME = TRANWRD(NAME,'Corp','Corporation');
s='';
NAME = COMPRESS(NAME,".",s);
NAME = COMPRESS(NAME,"-",s);

RUN;

PROC PRINT DATA=WORK.TPCEcustomer;
TITLE 'TPC-E Customer - Deduplicated and Cleaned';
VAR CustID NAME ADDR1 CITY STATE ZIP CustTypeID;
RUN;
