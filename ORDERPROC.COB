       IDENTIFICATION DIVISION.
       PROGRAM-ID. ORDER-PROCESSOR.
       AUTHOR. DESENVOLVEDOR.
       DATE-WRITTEN. 2025-01-08.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ORDER-INPUT ASSIGN TO "ORDERS.DAT"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT VALID-ORDERS ASSIGN TO "VALID_ORDERS.DAT"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT INVALID-ORDERS ASSIGN TO "INVALID_ORDERS.DAT"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT ORDER-REPORT ASSIGN TO "ORDER_REPORT.RPT"
               ORGANIZATION IS LINE SEQUENTIAL.
       
       DATA DIVISION.
       FILE SECTION.
       FD ORDER-INPUT.
       01 ORDER-RECORD-IN.
           05 ORD-ID-IN          PIC 9(5).
           05 ORD-CUSTOMER-ID-IN PIC 9(5).
           05 ORD-ITEM-CODE-IN   PIC X(10).
           05 ORD-QUANTITY-IN    PIC 9(3).
           05 ORD-PRICE-IN       PIC 9(4)V99.
           05 ORD-STATUS-IN      PIC X(1).
       
       FD VALID-ORDERS.
       01 VALID-ORDER-RECORD     PIC X(80).
       
       FD INVALID-ORDERS.
       01 INVALID-ORDER-RECORD   PIC X(80).
       
       FD ORDER-REPORT.
       01 REPORT-LINE            PIC X(132).
       
       WORKING-STORAGE SECTION.
       01 WS-EOF-ORDER         PIC X VALUE 'N'.
       01 WS-ORDER-COUNT       PIC 9(5) VALUE ZERO.
       01 WS-VALID-COUNT       PIC 9(5) VALUE ZERO.
       01 WS-INVALID-COUNT     PIC 9(5) VALUE ZERO.
       01 WS-TOTAL-AMOUNT      PIC 9(9)V99 VALUE ZERO.
       01 WS-LINE-COUNT        PIC 9(3) VALUE ZERO.
       01 WS-PAGE-NUMBER       PIC 9(3) VALUE ZERO.
       
       01 WS-CURRENT-DATE.
           05 WS-YEAR            PIC 9(4).
           05 WS-MONTH           PIC 9(2).
           05 WS-DAY             PIC 9(2).
       
       01 WS-REPORT-HEADER.
           05 FILLER             PIC X(50) VALUE SPACES.
           05 FILLER             PIC X(30) VALUE "RELATORIO DE PROCESSAMENTO DE PEDIDOS".
           05 FILLER             PIC X(20) VALUE SPACES.
           05 FILLER             PIC X(5) VALUE "PAG ".
           05 RH-PAGE-NUMBER     PIC ZZZ9.
           05 FILLER             PIC X(5) VALUE SPACES.
           05 RH-DATE            PIC 99/99/9999.
       
       01 WS-COLUMN-HEADER.
           05 FILLER             PIC X(5) VALUE "ID".
           05 FILLER             PIC X(5) VALUE "CLIENTE".
           05 FILLER             PIC X(10) VALUE "ITEM".
           05 FILLER             PIC X(10) VALUE "QUANT".
           05 FILLER             PIC X(10) VALUE "PRECO".
           05 FILLER             PIC X(10) VALUE "TOTAL".
           05 FILLER             PIC X(10) VALUE "STATUS".
           05 FILLER             PIC X(40) VALUE "MENSAGEM".
       
       01 WS-DETAIL-LINE.
           05 DL-ORD-ID          PIC 9(5).
           05 FILLER             PIC X(2) VALUE SPACES.
           05 DL-CUSTOMER-ID     PIC 9(5).
           05 FILLER             PIC X(2) VALUE SPACES.
           05 DL-ITEM-CODE       PIC X(10).
           05 FILLER             PIC X(2) VALUE SPACES.
           05 DL-QUANTITY        PIC ZZZ9.
           05 FILLER             PIC X(2) VALUE SPACES.
           05 DL-PRICE           PIC ZZZ9.99.
           05 FILLER             PIC X(2) VALUE SPACES.
           05 DL-TOTAL-AMOUNT    PIC ZZZZZZ9.99.
           05 FILLER             PIC X(2) VALUE SPACES.
           05 DL-STATUS          PIC X(1).
           05 FILLER             PIC X(2) VALUE SPACES.
           05 DL-MESSAGE         PIC X(40).
       
       01 WS-SUMMARY-LINE.
           05 FILLER             PIC X(20) VALUE "TOTAL DE PEDIDOS: ".
           05 SL-ORDER-COUNT     PIC ZZZZ9.
           05 FILLER             PIC X(5) VALUE SPACES.
           05 FILLER             PIC X(20) VALUE "PEDIDOS VALIDOS: ".
           05 SL-VALID-COUNT     PIC ZZZZ9.
           05 FILLER             PIC X(5) VALUE SPACES.
           05 FILLER             PIC X(20) VALUE "PEDIDOS INVALIDOS: ".
           05 SL-INVALID-COUNT   PIC ZZZZ9.
           05 FILLER             PIC X(5) VALUE SPACES.
           05 FILLER             PIC X(20) VALUE "VALOR TOTAL: ".
           05 SL-TOTAL-AMOUNT    PIC ZZZZZZZ9.99.
       
       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM INITIALIZE-PROGRAM.
           PERFORM PROCESS-ORDERS UNTIL WS-EOF-ORDER = 'Y'.
           PERFORM FINALIZE-PROGRAM.
           STOP RUN.
       
       INITIALIZE-PROGRAM.
           OPEN INPUT ORDER-INPUT.
           OPEN OUTPUT VALID-ORDERS.
           OPEN OUTPUT INVALID-ORDERS.
           OPEN OUTPUT ORDER-REPORT.
           
           ACCEPT WS-CURRENT-DATE FROM DATE YYYYMMDD.
           MOVE WS-YEAR TO RH-DATE(7:4).
           MOVE WS-MONTH TO RH-DATE(4:2).
           MOVE WS-DAY TO RH-DATE(1:2).
           
           PERFORM WRITE-REPORT-HEADER.
       
       WRITE-REPORT-HEADER.
           ADD 1 TO WS-PAGE-NUMBER.
           MOVE WS-PAGE-NUMBER TO RH-PAGE-NUMBER.
           MOVE WS-REPORT-HEADER TO REPORT-LINE.
           WRITE REPORT-LINE.
           MOVE SPACES TO REPORT-LINE.
           WRITE REPORT-LINE.
           MOVE WS-COLUMN-HEADER TO REPORT-LINE.
           WRITE REPORT-LINE.
           MOVE SPACES TO REPORT-LINE.
           WRITE REPORT-LINE.
           MOVE ZERO TO WS-LINE-COUNT.
       
       PROCESS-ORDERS.
           READ ORDER-INPUT
               AT END MOVE 'Y' TO WS-EOF-ORDER
               NOT AT END PERFORM VALIDATE-AND-PROCESS-ORDER
           END-READ.
       
       VALIDATE-AND-PROCESS-ORDER.
           ADD 1 TO WS-ORDER-COUNT.
           MOVE ORDER-RECORD-IN TO VALID-ORDER-RECORD.
           MOVE ORDER-RECORD-IN TO INVALID-ORDER-RECORD.
           
           MOVE ORD-ID-IN TO DL-ORD-ID.
           MOVE ORD-CUSTOMER-ID-IN TO DL-CUSTOMER-ID.
           MOVE ORD-ITEM-CODE-IN TO DL-ITEM-CODE.
           MOVE ORD-QUANTITY-IN TO DL-QUANTITY.
           MOVE ORD-PRICE-IN TO DL-PRICE.
           
           COMPUTE DL-TOTAL-AMOUNT = ORD-QUANTITY-IN * ORD-PRICE-IN.
           ADD DL-TOTAL-AMOUNT TO WS-TOTAL-AMOUNT.
           
           MOVE 'V' TO DL-STATUS.
           MOVE SPACES TO DL-MESSAGE.
           
           IF ORD-QUANTITY-IN <= 0
               MOVE 'I' TO DL-STATUS
               MOVE "QUANTIDADE INVALIDA" TO DL-MESSAGE
           END-IF.
           
           IF ORD-PRICE-IN <= 0
               MOVE 'I' TO DL-STATUS
               MOVE "PRECO INVALIDO" TO DL-MESSAGE
           END-IF.
           
           IF DL-STATUS = 'I'
               WRITE INVALID-ORDER-RECORD FROM ORDER-RECORD-IN
               ADD 1 TO WS-INVALID-COUNT
           ELSE
               WRITE VALID-ORDER-RECORD FROM ORDER-RECORD-IN
               ADD 1 TO WS-VALID-COUNT
           END-IF.
           
           PERFORM WRITE-DETAIL-LINE.
       
       WRITE-DETAIL-LINE.
           MOVE WS-DETAIL-LINE TO REPORT-LINE.
           WRITE REPORT-LINE.
           ADD 1 TO WS-LINE-COUNT.
           IF WS-LINE-COUNT >= 50
               PERFORM WRITE-REPORT-HEADER
           END-IF.
       
       FINALIZE-PROGRAM.
           MOVE WS-ORDER-COUNT TO SL-ORDER-COUNT.
           MOVE WS-VALID-COUNT TO SL-VALID-COUNT.
           MOVE WS-INVALID-COUNT TO SL-INVALID-COUNT.
           MOVE WS-TOTAL-AMOUNT TO SL-TOTAL-AMOUNT.
           
           MOVE SPACES TO REPORT-LINE.
           WRITE REPORT-LINE.
           MOVE WS-SUMMARY-LINE TO REPORT-LINE.
           WRITE REPORT-LINE.
           
           CLOSE ORDER-INPUT.
           CLOSE VALID-ORDERS.
           CLOSE INVALID-ORDERS.
           CLOSE ORDER-REPORT.
           
           DISPLAY "PROCESSAMENTO DE PEDIDOS CONCLUIDO."
           DISPLAY "TOTAL DE PEDIDOS: " WS-ORDER-COUNT.
           DISPLAY "PEDIDOS VALIDOS: " WS-VALID-COUNT.
           DISPLAY "PEDIDOS INVALIDOS: " WS-INVALID-COUNT.
           DISPLAY "VALOR TOTAL PROCESSADO: " WS-TOTAL-AMOUNT.


