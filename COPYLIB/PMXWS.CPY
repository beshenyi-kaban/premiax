      ******************************************************************
      * PMXWS - SHARED WORKING-STORAGE CONSTANTS & WORKAREAS            *
      ******************************************************************
       01  WS-CONSTANTS.
           05  WS-DAYS-IN-MONTH        PIC 9(02) VALUE 30.
           05  WS-MAX-RETRO-DAYS       PIC 9(03) VALUE 090.
           05  WS-COBRA-STD-FACTOR     PIC S9V9(4) COMP-3 VALUE 1.0200.
           05  WS-COBRA-DSB-FACTOR     PIC S9V9(4) COMP-3 VALUE 1.5000.
           05  WS-CHILD-CAP-DEFAULT    PIC 9(02) VALUE 03.

       01  WS-DATE-WORK.
           05  WS-TODAY                PIC 9(08).
           05  WS-TODAY-YYYY           PIC 9(04).
           05  WS-TODAY-MM             PIC 9(02).
           05  WS-TODAY-DD             PIC 9(02).
           05  WS-CYCLE-YYYYMM         PIC 9(06).
           05  WS-CYCLE-FROM           PIC 9(08).
           05  WS-CYCLE-THRU           PIC 9(08).

       01  WS-COUNTERS.
           05  WS-MBR-READ             PIC 9(09) VALUE ZERO.
           05  WS-MBR-BILLED           PIC 9(09) VALUE ZERO.
           05  WS-MBR-SKIPPED          PIC 9(09) VALUE ZERO.
           05  WS-INV-WRITTEN          PIC 9(09) VALUE ZERO.
           05  WS-LINE-WRITTEN         PIC 9(09) VALUE ZERO.
           05  WS-RETRO-COUNT          PIC 9(09) VALUE ZERO.
           05  WS-COBRA-COUNT          PIC 9(09) VALUE ZERO.
           05  WS-ERROR-COUNT          PIC 9(09) VALUE ZERO.

       01  WS-FILE-STATUS.
           05  WS-MBR-FS               PIC X(02).
           05  WS-GRP-FS               PIC X(02).
           05  WS-RATE-FS              PIC X(02).
           05  WS-INV-FS               PIC X(02).
           05  WS-ACH-FS               PIC X(02).
           05  WS-GL-FS                PIC X(02).

       01  WS-RC.
           05  WS-RC-OK                PIC S9(4) COMP VALUE +0.
           05  WS-RC-WARN              PIC S9(4) COMP VALUE +4.
           05  WS-RC-ERROR             PIC S9(4) COMP VALUE +8.
           05  WS-RC-FATAL             PIC S9(4) COMP VALUE +16.
           05  WS-RC                   PIC S9(4) COMP VALUE +0.
