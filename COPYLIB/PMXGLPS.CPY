      ******************************************************************
      * PMXGLPS - GL POSTING JOURNAL ENTRY                              *
      * EVERY POSTED BATCH MUST BALANCE: SUM(DEBITS) = SUM(CREDITS).    *
      * RESIDUAL ROUNDING IS APPLIED TO THE LAST CREDIT LINE.           *
      ******************************************************************
       01  PMX-GL-HEADER.
           05  GLH-BATCH-ID            PIC X(12).
           05  GLH-POST-DT             PIC 9(08).
           05  GLH-CYCLE-YYYYMM        PIC 9(06).
           05  GLH-SOURCE              PIC X(04).
               88  GLH-SRC-BILL        VALUE 'BILL'.
               88  GLH-SRC-RETR        VALUE 'RETR'.
               88  GLH-SRC-COBR        VALUE 'COBR'.
               88  GLH-SRC-CASH        VALUE 'CASH'.
           05  GLH-LINE-COUNT          PIC 9(07).
           05  GLH-DEBIT-TOTAL         PIC S9(13)V99 COMP-3.
           05  GLH-CREDIT-TOTAL        PIC S9(13)V99 COMP-3.
           05  GLH-STATUS              PIC X(01).

       01  PMX-GL-LINE.
           05  GLL-BATCH-ID            PIC X(12).
           05  GLL-LINE-NO             PIC 9(07).
           05  GLL-CO-CD               PIC X(04).
           05  GLL-ACCT-NO             PIC X(10).
           05  GLL-COST-CTR            PIC X(06).
           05  GLL-DR-CR               PIC X(01).
               88  GLL-DEBIT           VALUE 'D'.
               88  GLL-CREDIT          VALUE 'C'.
           05  GLL-AMOUNT              PIC S9(13)V99 COMP-3.
           05  GLL-REF-DOC             PIC X(12).
           05  GLL-DESCR               PIC X(40).
