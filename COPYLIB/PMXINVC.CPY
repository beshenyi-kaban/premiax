      ******************************************************************
      * PMXINVC - INVOICE / LIST-BILL DETAIL RECORD                     *
      ******************************************************************
       01  PMX-INVOICE-REC.
           05  INV-DOC-NO              PIC X(12).
           05  INV-GROUP-NO            PIC X(08).
           05  INV-CYCLE-YYYYMM        PIC 9(06).
           05  INV-ISSUE-DT            PIC 9(08).
           05  INV-DUE-DT              PIC 9(08).
           05  INV-LINE-COUNT          PIC 9(05).
           05  INV-PREM-TOTAL          PIC S9(11)V99 COMP-3.
           05  INV-RETRO-TOTAL         PIC S9(11)V99 COMP-3.
           05  INV-CREDIT-TOTAL        PIC S9(11)V99 COMP-3.
           05  INV-NET-DUE             PIC S9(11)V99 COMP-3.
           05  INV-PRIOR-BAL           PIC S9(11)V99 COMP-3.
           05  INV-STATUS              PIC X(01).
               88  INV-OPEN            VALUE 'O'.
               88  INV-PAID            VALUE 'P'.
               88  INV-PARTIAL         VALUE 'X'.
               88  INV-VOID            VALUE 'V'.
           05  INV-PAID-AMT            PIC S9(11)V99 COMP-3.
           05  INV-PAID-DT             PIC 9(08).
           05  INV-FILLER              PIC X(40).

       01  PMX-INVOICE-LINE.
           05  ILN-DOC-NO              PIC X(12).
           05  ILN-LINE-NO             PIC 9(05).
           05  ILN-MBR-ID              PIC X(10).
           05  ILN-COVG-FROM           PIC 9(08).
           05  ILN-COVG-THRU           PIC 9(08).
           05  ILN-TIER-CD             PIC X(03).
           05  ILN-PLAN-CD             PIC X(06).
           05  ILN-BASE-RATE           PIC S9(7)V99 COMP-3.
           05  ILN-TOBACCO-AMT         PIC S9(7)V99 COMP-3.
           05  ILN-WELLNESS-AMT        PIC S9(7)V99 COMP-3.
           05  ILN-PROR-FACTOR         PIC S9V9(6) COMP-3.
           05  ILN-LINE-AMT            PIC S9(7)V99 COMP-3.
           05  ILN-RETRO-FLAG          PIC X(01).
           05  ILN-COBRA-FLAG          PIC X(01).
           05  ILN-FILLER              PIC X(20).
