      ******************************************************************
      * PMXACH  - NACHA ACH FILE LAYOUTS (PPD/CCD)                      *
      * 94-BYTE FIXED RECORDS. ENTRY HASH = SUM OF FIRST 8 DIGITS OF    *
      * EACH RDFI ROUTING NUMBER, MOD 10**10.                           *
      ******************************************************************
       01  ACH-FILE-HEADER.
           05  AFH-REC-TYPE            PIC X(01) VALUE '1'.
           05  AFH-PRIORITY            PIC X(02) VALUE '01'.
           05  AFH-IMMED-DEST          PIC X(10).
           05  AFH-IMMED-ORIG          PIC X(10).
           05  AFH-FILE-DATE           PIC 9(06).
           05  AFH-FILE-TIME           PIC 9(04).
           05  AFH-FILE-IDM            PIC X(01).
           05  AFH-REC-SIZE            PIC 9(03) VALUE 094.
           05  AFH-BLOCK-FACTOR        PIC 9(02) VALUE 10.
           05  AFH-FORMAT-CD           PIC X(01) VALUE '1'.
           05  AFH-IMMED-DEST-NM       PIC X(23).
           05  AFH-IMMED-ORIG-NM       PIC X(23).
           05  AFH-REF-CODE            PIC X(08).

       01  ACH-BATCH-HEADER.
           05  ABH-REC-TYPE            PIC X(01) VALUE '5'.
           05  ABH-SVC-CLASS           PIC 9(03).
           05  ABH-COMPANY-NAME        PIC X(16).
           05  ABH-DISCRETIONARY       PIC X(20).
           05  ABH-COMPANY-ID          PIC X(10).
           05  ABH-SEC-CODE            PIC X(03).
           05  ABH-ENTRY-DESCR         PIC X(10).
           05  ABH-DESCR-DATE          PIC X(06).
           05  ABH-EFFECTIVE-DT        PIC 9(06).
           05  ABH-SETTLE-DT           PIC X(03) VALUE SPACES.
           05  ABH-ORIG-STATUS         PIC X(01) VALUE '1'.
           05  ABH-ORIG-DFI            PIC 9(08).
           05  ABH-BATCH-NO            PIC 9(07).

       01  ACH-ENTRY-DETAIL.
           05  AED-REC-TYPE            PIC X(01) VALUE '6'.
           05  AED-TXN-CODE            PIC 9(02).
           05  AED-RDFI-RT             PIC 9(08).
           05  AED-CHECK-DIGIT         PIC 9(01).
           05  AED-DDA                 PIC X(17).
           05  AED-AMOUNT              PIC 9(10).
           05  AED-INDIV-ID            PIC X(15).
           05  AED-INDIV-NAME          PIC X(22).
           05  AED-DISCRETIONARY       PIC X(02).
           05  AED-ADDENDA-IND         PIC X(01).
           05  AED-TRACE               PIC 9(15).

       01  ACH-BATCH-CONTROL.
           05  ABC-REC-TYPE            PIC X(01) VALUE '8'.
           05  ABC-SVC-CLASS           PIC 9(03).
           05  ABC-ENTRY-COUNT         PIC 9(06).
           05  ABC-ENTRY-HASH          PIC 9(10).
           05  ABC-DEBIT-TOTAL         PIC 9(12).
           05  ABC-CREDIT-TOTAL        PIC 9(12).
           05  ABC-COMPANY-ID          PIC X(10).
           05  ABC-MSG-AUTH            PIC X(19).
           05  ABC-FILLER              PIC X(06).
           05  ABC-ORIG-DFI            PIC 9(08).
           05  ABC-BATCH-NO            PIC 9(07).
