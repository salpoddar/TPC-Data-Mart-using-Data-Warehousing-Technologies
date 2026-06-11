/* TPCE_supplier.sas — adapted for Jenner
   Original: SAS Files/TPC E/program/TPCE_supplier.sas
   Inline sample data replaces INFILE from /folders/myfolders/Lab3/
   MyLib replaced with WORK; MODIFY replaced with SET
*/

* TPC_E supplier cleaning;
DATA WORK.TPCEsupplier;
INFILE DATALINES DSD DELIMITER=',' MISSOVER;
FORMAT NAME $100.;
FORMAT ADDR1 $50.;
FORMAT ADDR2 $50.;
FORMAT CITY $40.;
FORMAT STATE $10.;
INPUT SupplierID NAME $ ADDR1 $ ADDR2 $ CITY $ STATE $ ZIP;
DATALINES;
1,Specialty Teleconstructors Inc.,Attn : Zylina Cox,2161 Chalmers Street,Salinas,CA,93905
2,Sinclair Broadcast Group Inc,Attn : Carla Shelby,6037 Ecuadorian Street,Clinton,MI,49236
3,Black Hills Corp,Attn : Edena Gilbert,1618 Greenland Street,Tallahassee,FL,32304
4,Immunex Corp,Attn : Elbert Glad,5841 Pervades Drive,Fairfax,VA,22035
5,National Grid Inc.,Attn : Tom Walsh,400 Park Avenue,New York,NY,10022
6,Pacific Gas Electric Inc,Attn : Lisa Brown,245 Market Street,San Francisco,CA,94105
7,MedTech Solutions Inc.,Attn : James Liu,888 Innovation Blvd,Boston,MA,02110
8,Apex Industries Inc,Attn : Sarah Kim,100 Commerce Way,Houston,TX,77001
9,Delta Systems Inc.,Attn : Robert Chen,200 Technology Drive,Austin,TX,78701
10,Horizon Healthcare Inc,Attn : Mary Jones,500 Medical Center,Chicago,IL,60601
;
RUN;

proc sort DATA = WORK.TPCEsupplier noduprecs;
by SupplierID;
RUN;

DATA WORK.TPCEsupplier;
SET WORK.TPCEsupplier;

* Trimming strings;
NAME = TRIM(NAME);
ADDR1 = TRIM(ADDR1);
ADDR2 = TRIM(ADDR2);
CITY = TRIM(CITY);
STATE = TRIM(STATE);
IF FINDW(NAME,'Inc') > 0 THEN NAME = TRANWRD(NAME,'Inc','Incorporated');
s='';
NAME = COMPRESS(NAME,".",s);

RUN;

PROC PRINT DATA=WORK.TPCEsupplier;
TITLE 'TPC-E Supplier - Cleaned';
VAR SupplierID NAME CITY STATE ZIP;
RUN;
