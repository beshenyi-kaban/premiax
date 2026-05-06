      ******************************************************************
      * PMXGRUP - GROUP MASTER (EMPLOYER)                               *
      * VSAM KSDS, KEY = GRP-NO (8). RATING METHOD CONTROLS WHICH       *
      * RATE TABLE IS CONSULTED IN PMXRATE01.                           *
      ******************************************************************
       01  PMX-GROUP-REC.
           05  GRP-NO                  PIC X(08).
           05  GRP-NAME                PIC X(40).
           05  GRP-SITUS-STATE         PIC X(02).
           05  GRP-EFF-DATE            PIC 9(08).
           05  GRP-RENEW-DATE          PIC 9(08).
           05  GRP-RATING-METHOD       PIC X(01).
               88  GRP-RATE-COMPOSITE  VALUE 'C'.
               88  GRP-RATE-AGEBAND    VALUE 'A'.
               88  GRP-RATE-ATTAINED   VALUE 'T'.
           05  GRP-BILLING-CYCLE       PIC X(01).
               88  GRP-CYC-MONTHLY     VALUE 'M'.
               88  GRP-CYC-SEMIMONTH   VALUE 'S'.
           05  GRP-DUE-DOM             PIC 9(02).
           05  GRP-GRACE-DAYS          PIC 9(03).
           05  GRP-COBRA-FACTOR        PIC S9(3)V9(4) COMP-3.
           05  GRP-PROR-METHOD         PIC X(02).
               88  GRP-PROR-30THS      VALUE '30'.
               88  GRP-PROR-ACTUAL     VALUE 'AC'.
           05  GRP-DUNNING-LEVEL-MAX   PIC 9(02).
           05  GRP-AGENT-NO            PIC X(06).
           05  GRP-COMMISSION-PCT      PIC S9(3)V99 COMP-3.
           05  GRP-AR-BALANCE          PIC S9(11)V99 COMP-3.
           05  GRP-LAST-PAID-DT        PIC 9(08).
           05  GRP-STATUS              PIC X(01).
               88  GRP-ACTIVE          VALUE 'A'.
               88  GRP-LAPSED          VALUE 'L'.
               88  GRP-TERMINATED      VALUE 'T'.
           05  GRP-FILLER              PIC X(60).
