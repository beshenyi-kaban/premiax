      ******************************************************************
      * PMXRATE - RATE TABLE STRUCTURE                                  *
      * AGE BANDS ARE 5-YEAR INTERVALS PER ACA STANDARD: 0-14,15-17,    *
      * 18-20,21,22,...,63,64+. THIS COPYBOOK MODELS THE COLLAPSED      *
      * 17-BAND VARIANT USED BY THE GROUP RATING ENGINE.                *
      *                                                                 *
      * BAND TABLE IS LOADED INTO WORKING-STORAGE AT FIRST USE; THE     *
      * LOOKUP IS A LINEAR SCAN BY ASCENDING AGE.                       *
      ******************************************************************
       01  PMX-RATE-TABLE.
           05  RT-PLAN-CD              PIC X(06).
           05  RT-EFF-DATE             PIC 9(08).
           05  RT-AREA-CD              PIC X(03).
           05  RT-TOBACCO-LOAD         PIC S9(3)V9(4) COMP-3.
           05  RT-WELLNESS-CREDIT      PIC S9(3)V9(4) COMP-3.
           05  RT-COMPOSITE-EE         PIC S9(7)V99 COMP-3.
           05  RT-COMPOSITE-ES         PIC S9(7)V99 COMP-3.
           05  RT-COMPOSITE-EC         PIC S9(7)V99 COMP-3.
           05  RT-COMPOSITE-FAM        PIC S9(7)V99 COMP-3.
           05  RT-BAND-COUNT           PIC 9(03).
           05  RT-BANDS OCCURS 1 TO 17 TIMES
                                  DEPENDING ON RT-BAND-COUNT
                                  INDEXED BY RT-IX.
               10  RT-BAND-LOW         PIC 9(03).
               10  RT-BAND-HIGH        PIC 9(03).
               10  RT-BAND-RATE        PIC S9(7)V99 COMP-3.
           05  RT-CHILD-CAP            PIC 9(02).
      *    UP TO N OLDEST CHILDREN ARE BILLED; ADDITIONAL ARE FREE.
      *    INDUSTRY DEFAULT IS 3.
