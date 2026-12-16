CREATE OR REPLACE PROCEDURE DMS.RE_Doctor_cost
(
    A_From   VARCHAR2,
    A_To     VARCHAR2,
    A_Branch VARCHAR2,
    A_DocID  VARCHAR2,
    A_cl     OUT SYS_REFCURSOR
)
IS
BEGIN
    OPEN A_cl FOR
        SELECT
            COST,
            TREATMENT_AMOUNT,
            TREATMENT_DESC_ENG,
            BILL_NO,
            PF_SEQ,
            PAY_DATE,
            PARTIAL_PAY,
            EMP_NAME,
            (TREATMENT_AMOUNT * COST) AS NETVALUE
        FROM APPOINTMENT_TREAT
        LEFT JOIN BILL
            ON APPOINTMENT_TREAT.APPT_SEQ = BILL.APPT_SEQ
        LEFT JOIN TREATMENTS
            ON APPOINTMENT_TREAT.TREATMEANT_ID = TREATMENTS.TREATMENT_ID
        LEFT JOIN EMPLOYEE
            ON APPOINTMENT_TREAT.DOC_ID = EMPLOYEE.EMP_ID
        WHERE
            (
                INSTR(',' || A_DocID || ',', ',-1,') > 0
                OR INSTR(',' || A_DocID || ',', ',' || TO_CHAR(APPOINTMENT_TREAT.DOC_ID) || ',') > 0
            )
            AND
            (
                INSTR(',' || A_Branch || ',', ',-1,') > 0
                OR INSTR(',' || A_Branch || ',', ',' || TO_CHAR(BILL.BRANCH_NO) || ',') > 0
            )
            AND PAY_DATE BETWEEN TO_DATE(A_From, 'DD-MM-YYYY HH24:MI:SS')
                             AND TO_DATE(A_To, 'DD-MM-YYYY HH24:MI:SS') + (1 - 1 / 24 / 60 / 60)
            AND BILL.TOTAL_COST != 0
            AND PAID_DONE != 'N'
        ORDER BY PF_SEQ ASC;
END RE_Doctor_cost;
/
