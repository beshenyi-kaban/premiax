      ******************************************************************
      * PMXMEMB - MEMBER / SUBSCRIBER MASTER RECORD                     *
      * VSAM KSDS, KEY = MBR-ID (10), AIX ON GROUP-NO + SSN-LAST4       *
      * RECFM=FB LRECL=400. ALL MONETARY VALUES STORED IN CENTS.        *
      ******************************************************************
       01  PMX-MEMBER-REC.
           05  MBR-ID                  PIC X(10).
           05  MBR-GROUP-NO            PIC X(08).
           05  MBR-SUBSCRIBER-FLAG     PIC X(01).
               88  MBR-IS-SUBSCRIBER   VALUE 'S'.
               88  MBR-IS-DEPENDENT    VALUE 'D'.
           05  MBR-RELATIONSHIP        PIC X(02).
               88  MBR-REL-EE          VALUE '01'.
               88  MBR-REL-SPOUSE      VALUE '02'.
               88  MBR-REL-CHILD       VALUE '03' '04' '05'.
           05  MBR-NAME-LAST           PIC X(25).
           05  MBR-NAME-FIRST          PIC X(15).
           05  MBR-NAME-MI             PIC X(01).
           05  MBR-SSN                 PIC X(09).
           05  MBR-DOB                 PIC 9(08).
           05  MBR-GENDER              PIC X(01).
           05  MBR-EFF-DATE            PIC 9(08).
           05  MBR-TERM-DATE           PIC 9(08).
           05  MBR-TIER-CD             PIC X(03).
               88  MBR-TIER-EE         VALUE 'EE '.
               88  MBR-TIER-ES         VALUE 'ES '.
               88  MBR-TIER-EC         VALUE 'EC '.
               88  MBR-TIER-FAM        VALUE 'FAM'.
           05  MBR-PLAN-CD             PIC X(06).
           05  MBR-COBRA-FLAG          PIC X(01).
               88  MBR-IS-COBRA        VALUE 'Y'.
           05  MBR-COBRA-EVT-DT        PIC 9(08).
           05  MBR-TOBACCO-FLAG        PIC X(01).
           05  MBR-WELLNESS-FLAG       PIC X(01).
      *    PREMIUM AMOUNTS - DOLLARS AND CENTS, IMPLIED 2-DEC.
           05  MBR-PREM-CURRENT        PIC S9(7)V99 COMP-3.
           05  MBR-PREM-YTD            PIC S9(9)V99 COMP-3.
           05  MBR-EE-CONTRIB          PIC S9(7)V99 COMP-3.
           05  MBR-ER-CONTRIB          PIC S9(7)V99 COMP-3.
           05  MBR-SUBSIDY-PCT         PIC S9(3)V99 COMP-3.
           05  MBR-PAID-THRU-DT        PIC 9(08).
           05  MBR-LAST-BILL-DT        PIC 9(08).
           05  MBR-AGE-AT-EFF          PIC 9(03).
           05  MBR-FILLER              PIC X(40).
