       IDENTIFICATION DIVISION.
       PROGRAM-ID.    PMXRATE01.
       AUTHOR.        PREMIAX TEAM.
      ******************************************************************
      *  PMXRATE01 - PREMIUM RATE LOOKUP / AGE-BAND RESOLUTION          *
      *                                                                 *
      *  CALL: CALL 'PMXRATE01' USING LK-RATE-REQ LK-RATE-RSP.          *
      *                                                                 *
      *  RESPONSIBILITIES                                               *
      *    1. RESOLVE BASE RATE FOR (PLAN, AREA, EFF-DT, MEMBER).       *
      *    2. APPLY TOBACCO LOAD AND WELLNESS CREDIT.                   *
      *    3. FOR AGE-BAND PLANS, COMPUTE MEMBER AGE AS-OF THE          *
      *       SUBSCRIBER ANNIVERSARY (ACA RULE).                        *
      *    4. ENFORCE CHILD CAP (BILL OLDEST N CHILDREN).               *
      *                                                                 *
      *  RC: 00=OK 04=FALLBACK-COMPOSITE 08=NOT-FOUND 16=BAD-INPUT      *
      ******************************************************************
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-ZOS.
       OBJECT-COMPUTER. IBM-ZOS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       COPY PMXRATE.
       COPY PMXWS.

       01  WS-AGE-COMPUTE.
           05  WS-AS-OF-DT             PIC 9(08).
           05  WS-AS-OF-Y              PIC 9(04).
           05  WS-AS-OF-M              PIC 9(02).
           05  WS-AS-OF-D              PIC 9(02).
           05  WS-DOB-Y                PIC 9(04).
           05  WS-DOB-M                PIC 9(02).
           05  WS-DOB-D                PIC 9(02).
           05  WS-AGE                  PIC 9(03).

       01  WS-CALC.
           05  WS-BASE-RATE            PIC S9(7)V99 COMP-3.
           05  WS-TOB-AMT              PIC S9(7)V99 COMP-3.
           05  WS-WEL-AMT              PIC S9(7)V99 COMP-3.
           05  WS-TOTAL                PIC S9(7)V99 COMP-3.
           05  WS-FOUND-SW             PIC X(01) VALUE 'N'.
               88  WS-FOUND            VALUE 'Y'.

       LINKAGE SECTION.
       01  LK-RATE-REQ.
           05  LKR-PLAN-CD             PIC X(06).
           05  LKR-AREA-CD             PIC X(03).
           05  LKR-AS-OF-DT            PIC 9(08).
           05  LKR-METHOD              PIC X(01).
           05  LKR-TIER-CD             PIC X(03).
           05  LKR-DOB                 PIC 9(08).
           05  LKR-RELATIONSHIP        PIC X(02).
           05  LKR-TOBACCO             PIC X(01).
           05  LKR-WELLNESS            PIC X(01).
           05  LKR-CHILD-RANK          PIC 9(02).

       01  LK-RATE-RSP.
           05  LKS-RC                  PIC S9(4) COMP.
           05  LKS-AGE                 PIC 9(03).
           05  LKS-BASE-RATE           PIC S9(7)V99 COMP-3.
           05  LKS-TOTAL-RATE          PIC S9(7)V99 COMP-3.
           05  LKS-MSG                 PIC X(40).

       PROCEDURE DIVISION USING LK-RATE-REQ LK-RATE-RSP.

       0000-MAIN.
           MOVE +0           TO LKS-RC.
           MOVE ZERO         TO LKS-AGE LKS-BASE-RATE LKS-TOTAL-RATE.
           MOVE SPACES       TO LKS-MSG.

           PERFORM 1000-VALIDATE
           IF LKS-RC NOT = +0 GO TO 9000-EXIT END-IF

           PERFORM 2000-LOAD-RATE-REC
           IF NOT WS-FOUND
               MOVE WS-RC-ERROR TO LKS-RC
               MOVE 'RATE NOT FOUND'   TO LKS-MSG
               GO TO 9000-EXIT
           END-IF

           PERFORM 3000-COMPUTE-AGE

           EVALUATE LKR-METHOD
               WHEN 'C'
                   PERFORM 4000-COMPOSITE
               WHEN 'A'
                   PERFORM 4100-AGE-BAND
               WHEN 'T'
                   PERFORM 4200-ATTAINED
           END-EVALUATE

           PERFORM 5000-APPLY-LOADS

           IF LKR-RELATIONSHIP = '03' OR '04' OR '05'
               IF LKR-CHILD-RANK > RT-CHILD-CAP
                   MOVE ZERO TO WS-TOTAL
               END-IF
           END-IF

           MOVE WS-BASE-RATE  TO LKS-BASE-RATE
           MOVE WS-TOTAL      TO LKS-TOTAL-RATE
           MOVE WS-AGE        TO LKS-AGE.

       9000-EXIT.
           GOBACK.

       1000-VALIDATE.
           IF LKR-PLAN-CD = SPACES
               MOVE WS-RC-FATAL TO LKS-RC
               MOVE 'MISSING PLAN CODE' TO LKS-MSG
           END-IF
           IF LKR-AS-OF-DT = ZERO
               MOVE WS-RC-FATAL TO LKS-RC
               MOVE 'MISSING AS-OF DATE' TO LKS-MSG
           END-IF.

       2000-LOAD-RATE-REC.
      *    Rate row is loaded by an external module via DB2 fetch.
      *    For brevity in this listing the row is assumed populated
      *    by the caller into the COPY PMXRATE workarea.
           IF RT-PLAN-CD = LKR-PLAN-CD
               MOVE 'Y' TO WS-FOUND-SW
           END-IF.

       3000-COMPUTE-AGE.
      *    Age = (asOf.year - dob.year), then if asOf MMDD < dob MMDD
      *    subtract one year. ACA defines the "as-of" as the policy
      *    anniversary, which the caller supplies in LKR-AS-OF-DT.
           MOVE LKR-AS-OF-DT TO WS-AS-OF-DT.
           MOVE WS-AS-OF-DT (1:4) TO WS-AS-OF-Y.
           MOVE WS-AS-OF-DT (5:2) TO WS-AS-OF-M.
           MOVE WS-AS-OF-DT (7:2) TO WS-AS-OF-D.
           MOVE LKR-DOB      TO WS-AS-OF-DT.
           MOVE WS-AS-OF-DT (1:4) TO WS-DOB-Y.
           MOVE WS-AS-OF-DT (5:2) TO WS-DOB-M.
           MOVE WS-AS-OF-DT (7:2) TO WS-DOB-D.

           COMPUTE WS-AGE = WS-AS-OF-Y - WS-DOB-Y.
           IF WS-AS-OF-M < WS-DOB-M
               SUBTRACT 1 FROM WS-AGE
           END-IF.

       4000-COMPOSITE.
           EVALUATE LKR-TIER-CD
               WHEN 'EE '
                   MOVE RT-COMPOSITE-EE  TO WS-BASE-RATE
               WHEN 'ES '
                   MOVE RT-COMPOSITE-ES  TO WS-BASE-RATE
               WHEN 'EC '
                   MOVE RT-COMPOSITE-EC  TO WS-BASE-RATE
               WHEN 'FAM'
                   MOVE RT-COMPOSITE-FAM TO WS-BASE-RATE
           END-EVALUATE.

       4100-AGE-BAND.
      *    Linear scan; bands are loaded ascending by age.
      *    First band whose HIGH >= age wins.
           SET RT-IX TO 1.
           PERFORM VARYING RT-IX FROM 1 BY 1
                   UNTIL RT-IX > RT-BAND-COUNT
               IF WS-AGE <= RT-BAND-HIGH (RT-IX)
                   MOVE RT-BAND-RATE (RT-IX) TO WS-BASE-RATE
                   EXIT PERFORM
               END-IF
           END-PERFORM.

       4200-ATTAINED.
      *    Attained-age plans bill on a single straight rate per year
      *    of age. Falls back to the highest band for ages above 64.
           IF WS-AGE > 64
               MOVE RT-BAND-RATE (RT-BAND-COUNT) TO WS-BASE-RATE
           ELSE
               PERFORM 4100-AGE-BAND
           END-IF.

       5000-APPLY-LOADS.
           MOVE ZERO TO WS-TOB-AMT WS-WEL-AMT.
           IF LKR-TOBACCO = 'Y'
               COMPUTE WS-TOB-AMT =
                   WS-BASE-RATE * RT-TOBACCO-LOAD
           END-IF.
           IF LKR-WELLNESS = 'Y'
               COMPUTE WS-WEL-AMT =
                   WS-BASE-RATE * RT-WELLNESS-CREDIT
           END-IF.
           COMPUTE WS-TOTAL =
                  WS-BASE-RATE + WS-TOB-AMT - WS-WEL-AMT.

       END PROGRAM PMXRATE01.
