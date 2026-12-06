-- GFMS: SINGLE PACKAGE FOR ALL SIX GFMS MODULES

CREATE OR REPLACE PACKAGE GFMS AS

PROCEDURE INSERT_MEMBERSHIP_PLAN
(
    P_PLAN_NAME IN VARCHAR2,
    P_DURATION  IN VARCHAR2,
    P_PRICE     IN VARCHAR2
);

PROCEDURE UPDATE_MEMBERSHIP_PLAN
(
    P_PLAN_ID   IN VARCHAR2,
    P_PLAN_NAME IN VARCHAR2,
    P_DURATION  IN VARCHAR2,
    P_PRICE     IN VARCHAR2
);

PROCEDURE DELETE_MEMBERSHIP_PLAN
(
    P_PLAN_ID IN VARCHAR2
);

PROCEDURE SEARCH_MEMBERSHIP_PLANS
(
    P_PLAN_ID          IN VARCHAR2 DEFAULT NULL,
    P_PLAN_NAME        IN VARCHAR2 DEFAULT NULL,
    P_DURATION_MONTHS  IN VARCHAR2 DEFAULT NULL,
    P_PRICE            IN VARCHAR2 DEFAULT NULL,
    P_STATUS           IN VARCHAR2 DEFAULT NULL
);

PROCEDURE SEARCH_MEMBERS_GM
(
    P_MEMBER_ID             IN VARCHAR2 DEFAULT NULL,
    P_FIRST_NAME            IN VARCHAR2 DEFAULT NULL,
    P_LAST_NAME             IN VARCHAR2 DEFAULT NULL,
    P_PHONE                 IN VARCHAR2 DEFAULT NULL,
    P_EMAIL                 IN VARCHAR2 DEFAULT NULL,
    P_PLAN_ID               IN VARCHAR2 DEFAULT NULL,
    P_MEMBERSHIP_START_DATE IN VARCHAR2 DEFAULT NULL,
    P_MEMBERSHIP_END_DATE   IN VARCHAR2 DEFAULT NULL,
    P_STATUS                IN VARCHAR2 DEFAULT NULL
);

PROCEDURE SEARCH_TRAINERS_GM
(
    P_TRAINER_ID     IN VARCHAR2 DEFAULT NULL,
    P_FIRST_NAME     IN VARCHAR2 DEFAULT NULL,
    P_LAST_NAME      IN VARCHAR2 DEFAULT NULL,
    P_SPECIALIZATION IN VARCHAR2 DEFAULT NULL,
    P_PHONE          IN VARCHAR2 DEFAULT NULL,
    P_STATUS         IN VARCHAR2 DEFAULT NULL
);

PROCEDURE SEARCH_CLASS_SCHEDULE_GM
(
    P_CLASS_ID            IN VARCHAR2 DEFAULT NULL,
    P_CLASS_NAME          IN VARCHAR2 DEFAULT NULL,
    P_TRAINER_ID          IN VARCHAR2 DEFAULT NULL,
    P_TRAINER_NAME        IN VARCHAR2 DEFAULT NULL,
    P_SPECIALIZATION      IN VARCHAR2 DEFAULT NULL,
    P_CLASS_DATE          IN VARCHAR2 DEFAULT NULL,
    P_START_TIME          IN VARCHAR2 DEFAULT NULL,
    P_END_TIME            IN VARCHAR2 DEFAULT NULL,
    P_CAPACITY            IN VARCHAR2 DEFAULT NULL,
    P_AVAILABLE_CAPACITY  IN VARCHAR2 DEFAULT NULL,
    P_STATUS              IN VARCHAR2 DEFAULT NULL
);

PROCEDURE SEARCH_BOOKINGS_GM
(
    P_BOOKING_ID   IN VARCHAR2 DEFAULT NULL,
    P_CLASS_ID     IN VARCHAR2 DEFAULT NULL,
    P_MEMBER_ID    IN VARCHAR2 DEFAULT NULL,
    P_MEMBER_NAME  IN VARCHAR2 DEFAULT NULL,
    P_BOOKING_DATE IN VARCHAR2 DEFAULT NULL,
    P_STATUS       IN VARCHAR2 DEFAULT NULL
);

PROCEDURE SEARCH_PAYMENTS_GM
(
    P_PAYMENT_ID   IN VARCHAR2 DEFAULT NULL,
    P_MEMBER_ID    IN VARCHAR2 DEFAULT NULL,
    P_FIRST_NAME   IN VARCHAR2 DEFAULT NULL,
    P_LAST_NAME    IN VARCHAR2 DEFAULT NULL,
    P_MEMBER_NAME  IN VARCHAR2 DEFAULT NULL,
    P_PLAN_ID      IN VARCHAR2 DEFAULT NULL,
    P_PAYMENT_DATE IN VARCHAR2 DEFAULT NULL,
    P_AMOUNT_PAID  IN VARCHAR2 DEFAULT NULL,
    P_PAYMENT_MODE IN VARCHAR2 DEFAULT NULL,
    P_STATUS       IN VARCHAR2 DEFAULT NULL
);

PROCEDURE DISPLAY_MEMBERSHIP_PLANS;

PROCEDURE DISPLAY_MEMBERS_GM;

PROCEDURE DISPLAY_TRAINERS_GM;

PROCEDURE DISPLAY_CLASS_SCHEDULE_GM;

PROCEDURE DISPLAY_BOOKINGS_GM;

PROCEDURE DISPLAY_PAYMENTS_GM;

PROCEDURE INSERT_MEMBER_GM
(
    P_FIRST_NAME            IN VARCHAR2 DEFAULT NULL,
    P_LAST_NAME             IN VARCHAR2 DEFAULT NULL,
    P_PHONE                 IN VARCHAR2 DEFAULT NULL,
    P_EMAIL                 IN VARCHAR2 DEFAULT NULL,
    P_PLAN_ID               IN VARCHAR2 DEFAULT NULL,
    P_MEMBERSHIP_START_DATE IN DATE DEFAULT NULL,
    P_PAYMENT_MODE          IN VARCHAR2 DEFAULT NULL
);

PROCEDURE UPDATE_MEMBER_GM
(
    P_MEMBER_ID             IN NUMBER DEFAULT NULL,
    P_FIRST_NAME            IN VARCHAR2 DEFAULT NULL,
    P_LAST_NAME             IN VARCHAR2 DEFAULT NULL,
    P_PHONE                 IN VARCHAR2 DEFAULT NULL,
    P_EMAIL                 IN VARCHAR2 DEFAULT NULL,
    P_PLAN_ID               IN NUMBER DEFAULT NULL,
    P_MEMBERSHIP_START_DATE IN DATE DEFAULT NULL,
    P_MEMBERSHIP_END_DATE   IN DATE DEFAULT NULL,
    P_STATUS                IN VARCHAR2 DEFAULT NULL
);

PROCEDURE DELETE_MEMBER_GM
(
    P_MEMBER_ID IN NUMBER DEFAULT NULL
);

PROCEDURE EXPIRE_MEMBERSHIPS_GM;

PROCEDURE INSERT_TRAINER_GM
(
    P_FIRST_NAME      IN VARCHAR2 DEFAULT NULL,
    P_LAST_NAME       IN VARCHAR2 DEFAULT NULL,
    P_SPECIALIZATION  IN VARCHAR2 DEFAULT NULL,
    P_PHONE           IN VARCHAR2 DEFAULT NULL
);

PROCEDURE UPDATE_TRAINER_GM
(
    P_TRAINER_ID     IN NUMBER DEFAULT NULL,
    P_FIRST_NAME     IN VARCHAR2 DEFAULT NULL,
    P_LAST_NAME      IN VARCHAR2 DEFAULT NULL,
    P_SPECIALIZATION IN VARCHAR2 DEFAULT NULL,
    P_PHONE          IN VARCHAR2 DEFAULT NULL,
    P_NEW_TRAINER_ID IN NUMBER DEFAULT NULL,
    P_STATUS         IN VARCHAR2 DEFAULT NULL
);

PROCEDURE DELETE_TRAINER_GM
(
    P_TRAINER_ID IN VARCHAR2 DEFAULT NULL
);

PROCEDURE INSERT_CLASS_SCHEDULE_GM
(
    P_CLASS_NAME IN VARCHAR2 DEFAULT NULL,
    P_TRAINER_ID IN VARCHAR2 DEFAULT NULL,
    P_CLASS_DATE IN VARCHAR2 DEFAULT NULL,
    P_START_TIME IN VARCHAR2 DEFAULT NULL,
    P_END_TIME   IN VARCHAR2 DEFAULT NULL,
    P_CAPACITY   IN VARCHAR2 DEFAULT NULL
);

PROCEDURE UPDATE_CLASS_SCHEDULE_GM
(
    P_CLASS_ID       IN VARCHAR2 DEFAULT NULL,
    P_CLASS_NAME     IN VARCHAR2 DEFAULT '##NOT_PROVIDED##',
    P_TRAINER_ID     IN VARCHAR2 DEFAULT NULL,
    P_CLASS_DATE     IN VARCHAR2 DEFAULT NULL,
    P_START_TIME     IN VARCHAR2 DEFAULT NULL,
    P_END_TIME       IN VARCHAR2 DEFAULT NULL,
    P_CAPACITY       IN VARCHAR2 DEFAULT NULL,
    P_NEW_CLASS_ID   IN VARCHAR2 DEFAULT NULL,
    P_STATUS         IN VARCHAR2 DEFAULT NULL
);

PROCEDURE DELETE_CLASS_SCHEDULE_GM
(
    P_CLASS_ID IN VARCHAR2 DEFAULT NULL
);

PROCEDURE INSERT_BOOKING_GM
(
    P_CLASS_ID  IN NUMBER DEFAULT NULL,
    P_MEMBER_ID IN NUMBER DEFAULT NULL
);

PROCEDURE UPDATE_BOOKING_GM
(
    P_BOOKING_ID IN NUMBER DEFAULT NULL,
    P_STATUS     IN VARCHAR2 DEFAULT NULL
);

PROCEDURE DELETE_BOOKING_GM
(
    P_BOOKING_ID IN VARCHAR2 DEFAULT NULL
);

PROCEDURE UPDATE_PAYMENT_GM
(
    P_PAYMENT_ID   IN NUMBER DEFAULT NULL,
    P_PAYMENT_MODE IN VARCHAR2 DEFAULT NULL,
    P_STATUS       IN VARCHAR2 DEFAULT '<<STATUS_NOT_PROVIDED>>'
);

PROCEDURE DELETE_PAYMENT_GM
(
    P_PAYMENT_ID IN VARCHAR2 DEFAULT NULL
);

PROCEDURE COMPLETE_PASSED_CLASSES_GM;

PROCEDURE RENEW_MEMBERSHIP_GM
(
    P_MEMBER_ID   IN VARCHAR2 DEFAULT NULL,
    P_PLAN_ID     IN VARCHAR2 DEFAULT NULL,
    P_PAYMENT_MODE IN VARCHAR2 DEFAULT NULL
);


END GFMS;
/

CREATE OR REPLACE PACKAGE BODY GFMS AS

PROCEDURE INSERT_MEMBERSHIP_PLAN
(
    P_PLAN_NAME IN VARCHAR2,
    P_DURATION  IN VARCHAR2,
    P_PRICE     IN VARCHAR2
)
AS
    V_PLAN_ID       NUMBER;
    V_PLAN_NAME     MEMBERSHIP_PLANS_GM.PLAN_NAME%TYPE;
    V_DURATION      NUMBER;
    V_PRICE         VARCHAR2(30);
    V_PRICE_NUMBER  NUMBER;
    V_COUNT         NUMBER;
    V_MISSING       VARCHAR2(1000);
    V_ERROR_MESSAGE VARCHAR2(4000);

BEGIN
    --------------------------------------------------
    -- VALIDATION 1: CHECK REQUIRED PARAMETERS
    --------------------------------------------------

    V_MISSING := NULL;

    IF TRIM(P_PLAN_NAME) IS NULL THEN
        V_MISSING := V_MISSING || 'PLAN NAME, ';
    END IF;

    IF TRIM(P_DURATION) IS NULL THEN
        V_MISSING := V_MISSING || 'DURATION, ';
    END IF;

    IF TRIM(P_PRICE) IS NULL THEN
        V_MISSING := V_MISSING || 'PRICE, ';
    END IF;

    IF V_MISSING IS NOT NULL THEN
        V_MISSING := RTRIM(V_MISSING, ', ');

        RAISE_APPLICATION_ERROR(
            -20001,
            'THE FOLLOWING REQUIRED FIELDS ARE MISSING: '
            || V_MISSING
            || '. PLEASE FILL ALL THE DETAILS.'
        );
    END IF;

    --------------------------------------------------
    -- VALIDATION 2: PLAN NAME
    --------------------------------------------------

    IF NOT REGEXP_LIKE(
        TRIM(P_PLAN_NAME),
        '^[A-Za-z]+( [A-Za-z]+)*$'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'INVALID PLAN NAME. USE ONLY ALPHABETS AND SINGLE SPACES.'
        );
    END IF;

    IF LENGTH(TRIM(P_PLAN_NAME)) > 100 THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'PLAN NAME EXCEEDS THE ALLOWED LENGTH.'
        );
    END IF;

    V_PLAN_NAME := INITCAP(LOWER(TRIM(P_PLAN_NAME)));

    --------------------------------------------------
    -- VALIDATION 3: DURATION
    --------------------------------------------------

    IF NOT REGEXP_LIKE(TRIM(P_DURATION), '^-?[0-9]+$') THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'INVALID DURATION. ENTER WHOLE NUMBERS ONLY.'
        );
    END IF;

    V_DURATION := TO_NUMBER(TRIM(P_DURATION));

    IF V_DURATION < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'INVALID DURATION. DURATION MUST BE A POSITIVE WHOLE NUMBER.'
        );
    END IF;

    IF V_DURATION = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'INVALID DURATION. DURATION MUST BE GREATER THAN ZERO.'
        );
    END IF;

    --------------------------------------------------
    -- VALIDATION 4: PRICE
    --------------------------------------------------

    IF NOT REGEXP_LIKE(
        TRIM(P_PRICE),
        '^-?[0-9]+([.][0-9]{1,2})?$'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'INVALID PRICE. ENTER A VALID NUMBER WITH MAXIMUM TWO DECIMAL PLACES.'
        );
    END IF;

    V_PRICE_NUMBER := TO_NUMBER(TRIM(P_PRICE));

    IF V_PRICE_NUMBER < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'INVALID PRICE. PRICE MUST BE A POSITIVE NUMBER.'
        );
    END IF;

    IF V_PRICE_NUMBER = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'INVALID PRICE. PRICE MUST BE GREATER THAN ZERO.'
        );
    END IF;

    -- ALWAYS STORE PRICE WITH TWO DECIMAL PLACES
    -- WITHOUT RS SUFFIX

    V_PRICE := TO_CHAR(
        V_PRICE_NUMBER,
        'FM999999999999990.00'
    );

    --------------------------------------------------
    -- VALIDATION 5: DUPLICATE PLAN NAME
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERSHIP_PLANS_GM
    WHERE UPPER(TRIM(PLAN_NAME)) = UPPER(V_PLAN_NAME);

    IF V_COUNT > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20015,
            'PLAN NAME ' || UPPER(V_PLAN_NAME) || ' ALREADY EXISTS.'
        );
    END IF;

    --------------------------------------------------
    -- GENERATE PLAN ID AUTOMATICALLY
    --------------------------------------------------

    V_PLAN_ID := PLAN_ID_SEQ.NEXTVAL;

    --------------------------------------------------
    -- INSERT MEMBERSHIP PLAN
    --------------------------------------------------

    INSERT INTO MEMBERSHIP_PLANS_GM
    (
        PLAN_ID,
        PLAN_NAME,
        DURATION_MONTHS,
        PRICE,
        STATUS
    )
    VALUES
    (
        V_PLAN_ID,
        V_PLAN_NAME,
        V_DURATION,
        V_PRICE,
        'Active'
    );

    --------------------------------------------------
    -- SUCCESS MESSAGE WITH INSERTED VALUES
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('           INSERT SUCCESSFUL');
    DBMS_OUTPUT.PUT_LINE('========================================');

    DBMS_OUTPUT.PUT_LINE('PLAN ID          : ' || V_PLAN_ID);
    DBMS_OUTPUT.PUT_LINE('PLAN NAME        : ' || V_PLAN_NAME);
    DBMS_OUTPUT.PUT_LINE('DURATION         : ' || V_DURATION || ' MONTHS');
    DBMS_OUTPUT.PUT_LINE('PRICE (RS)       : ' || V_PRICE);
    DBMS_OUTPUT.PUT_LINE('STATUS           : ACTIVE');

    DBMS_OUTPUT.PUT_LINE('========================================');

EXCEPTION
    WHEN OTHERS THEN

        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            V_ERROR_MESSAGE :=
                SUBSTR(SQLERRM, INSTR(SQLERRM, ':') + 2);

        ELSIF SQLCODE = -1 THEN
            V_ERROR_MESSAGE :=
                'PLAN ID OR PLAN NAME ALREADY EXISTS.';

        ELSIF SQLCODE = -6502 THEN
            V_ERROR_MESSAGE :=
                'INPUT VALUE EXCEEDS THE ALLOWED SIZE OR PRECISION.';

        ELSIF SQLCODE = -1722 THEN
            V_ERROR_MESSAGE :=
                'INVALID NUMERIC INPUT. ENTER VALID NUMBERS.';

        ELSIF SQLCODE = -12899 THEN
            V_ERROR_MESSAGE :=
                'INPUT VALUE EXCEEDS THE COLUMN SIZE.';

        ELSE
            V_ERROR_MESSAGE :=
                'UNABLE TO INSERT MEMBERSHIP PLAN. PLEASE CHECK THE INPUT VALUES.';
        END IF;

        DBMS_OUTPUT.PUT_LINE('=====================================================================================');
        DBMS_OUTPUT.PUT_LINE('           INSERT FAILED');
        DBMS_OUTPUT.PUT_LINE('=====================================================================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || V_ERROR_MESSAGE);
        DBMS_OUTPUT.PUT_LINE('=====================================================================================');

END;

PROCEDURE UPDATE_MEMBERSHIP_PLAN
(
    P_PLAN_ID   IN VARCHAR2,
    P_PLAN_NAME IN VARCHAR2,
    P_DURATION  IN VARCHAR2,
    P_PRICE     IN VARCHAR2
)
AS
    V_PLAN_ID       NUMBER;
    V_PLAN_NAME     MEMBERSHIP_PLANS_GM.PLAN_NAME%TYPE;
    V_DURATION      NUMBER;
    V_PRICE         VARCHAR2(30);
    V_PRICE_NUMBER  NUMBER;
    V_COUNT         NUMBER;
    V_STATUS        MEMBERSHIP_PLANS_GM.STATUS%TYPE;

    V_OLD_PLAN_NAME MEMBERSHIP_PLANS_GM.PLAN_NAME%TYPE;
    V_OLD_DURATION  MEMBERSHIP_PLANS_GM.DURATION_MONTHS%TYPE;
    V_OLD_PRICE     MEMBERSHIP_PLANS_GM.PRICE%TYPE;

    V_MISSING       VARCHAR2(1000);
    V_ERROR_MESSAGE VARCHAR2(4000);
    V_DETAILS_COUNT NUMBER := 0;

BEGIN

    -- CHECK REQUIRED FIELDS

    V_MISSING := NULL;

    IF TRIM(P_PLAN_ID) IS NULL THEN
        V_MISSING := V_MISSING || 'PLAN ID, ';
    END IF;

    IF TRIM(P_PLAN_NAME) IS NULL THEN
        V_MISSING := V_MISSING || 'PLAN NAME, ';
    END IF;

    IF TRIM(P_DURATION) IS NULL THEN
        V_MISSING := V_MISSING || 'DURATION, ';
    END IF;

    IF TRIM(P_PRICE) IS NULL THEN
        V_MISSING := V_MISSING || 'PRICE, ';
    END IF;

    IF V_MISSING IS NOT NULL THEN
        V_MISSING := RTRIM(V_MISSING, ', ');

        RAISE_APPLICATION_ERROR(
            -20001,
            'THE FOLLOWING REQUIRED FIELDS ARE MISSING: '
            || V_MISSING || '. PLEASE FILL ALL THE DETAILS.'
        );
    END IF;


    -- VALIDATE PLAN ID

    IF NOT REGEXP_LIKE(TRIM(P_PLAN_ID), '^-?[0-9]+$') THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'INVALID PLAN ID. ENTER WHOLE NUMBERS ONLY.'
        );
    END IF;

    IF LENGTH(TRIM(P_PLAN_ID)) > 10 THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'PLAN ID EXCEEDS THE ALLOWED LENGTH.'
        );
    END IF;

    V_PLAN_ID := TO_NUMBER(TRIM(P_PLAN_ID));

    IF V_PLAN_ID < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'INVALID PLAN ID. PLAN ID MUST BE A POSITIVE WHOLE NUMBER.'
        );
    END IF;

    IF V_PLAN_ID = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'INVALID PLAN ID. PLAN ID MUST BE GREATER THAN ZERO.'
        );
    END IF;


    -- CHECK WHETHER PLAN ID EXISTS

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERSHIP_PLANS_GM
    WHERE PLAN_ID = V_PLAN_ID;

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20016,
            'MEMBERSHIP PLAN ID ' || V_PLAN_ID || ' DOES NOT EXIST.'
        );
    END IF;


    -- FETCH EXISTING STATUS AND OLD VALUES

    SELECT STATUS,
           PLAN_NAME,
           DURATION_MONTHS,
           PRICE
    INTO V_STATUS,
         V_OLD_PLAN_NAME,
         V_OLD_DURATION,
         V_OLD_PRICE
    FROM MEMBERSHIP_PLANS_GM
    WHERE PLAN_ID = V_PLAN_ID;


    -- NORMALIZE STATUS INTO CAMEL CASE

    V_STATUS := INITCAP(LOWER(TRIM(V_STATUS)));


    -- PREVENT UPDATING INACTIVE MEMBERSHIP PLANS

    IF V_STATUS = 'Inactive' THEN
        RAISE_APPLICATION_ERROR(
            -20018,
            'THIS MEMBERSHIP PLAN IS INACTIVE. INACTIVE MEMBERSHIP PLANS CANNOT BE UPDATED.'
        );
    END IF;


    -- VALIDATE PLAN NAME

    IF NOT REGEXP_LIKE(
        TRIM(P_PLAN_NAME),
        '^[A-Za-z]+( [A-Za-z]+)*$'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'INVALID PLAN NAME. USE ONLY ALPHABETS AND SINGLE SPACES.'
        );
    END IF;

    IF LENGTH(TRIM(P_PLAN_NAME)) > 100 THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'PLAN NAME EXCEEDS THE ALLOWED LENGTH.'
        );
    END IF;

    V_PLAN_NAME := INITCAP(LOWER(TRIM(P_PLAN_NAME)));


    -- VALIDATE DURATION

    IF NOT REGEXP_LIKE(TRIM(P_DURATION), '^-?[0-9]+$') THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'INVALID DURATION. ENTER WHOLE NUMBERS ONLY.'
        );
    END IF;

    V_DURATION := TO_NUMBER(TRIM(P_DURATION));

    IF V_DURATION < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'INVALID DURATION. DURATION MUST BE A POSITIVE WHOLE NUMBER.'
        );
    END IF;

    IF V_DURATION = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'INVALID DURATION. DURATION MUST BE GREATER THAN ZERO.'
        );
    END IF;


    -- VALIDATE PRICE

    IF NOT REGEXP_LIKE(
        TRIM(P_PRICE),
        '^-?[0-9]+([.][0-9]{1,2})?$'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'INVALID PRICE. ENTER A VALID NUMBER WITH MAXIMUM TWO DECIMAL PLACES.'
        );
    END IF;

    V_PRICE_NUMBER := TO_NUMBER(TRIM(P_PRICE));

    IF V_PRICE_NUMBER < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'INVALID PRICE. PRICE MUST BE A POSITIVE NUMBER.'
        );
    END IF;

    IF V_PRICE_NUMBER = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'INVALID PRICE. PRICE MUST BE GREATER THAN ZERO.'
        );
    END IF;

    V_PRICE := TO_CHAR(
        V_PRICE_NUMBER,
        'FM999999999999990.00'
    );


    -- CHECK DUPLICATE PLAN NAME

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERSHIP_PLANS_GM
    WHERE UPPER(TRIM(PLAN_NAME)) = UPPER(V_PLAN_NAME)
      AND PLAN_ID <> V_PLAN_ID;

    IF V_COUNT > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20015,
            'PLAN NAME ' || UPPER(V_PLAN_NAME) || ' ALREADY EXISTS.'
        );
    END IF;


    -- CHECK WHETHER ALL ENTERED VALUES ARE SAME

    IF UPPER(TRIM(V_OLD_PLAN_NAME)) = UPPER(V_PLAN_NAME)
       AND V_OLD_DURATION = V_DURATION
       AND TRIM(V_OLD_PRICE) = V_PRICE
    THEN
        RAISE_APPLICATION_ERROR(
            -20017,
            'NO CHANGES DETECTED. ALL ENTERED VALUES ARE ALREADY AVAILABLE FOR THIS MEMBERSHIP PLAN.'
        );
    END IF;


    -- UPDATE MEMBERSHIP PLAN
    -- STATUS IS NOT MODIFIED

    UPDATE MEMBERSHIP_PLANS_GM
    SET PLAN_NAME = V_PLAN_NAME,
        DURATION_MONTHS = V_DURATION,
        PRICE = V_PRICE
    WHERE PLAN_ID = V_PLAN_ID;


    -- DISPLAY SUCCESS MESSAGE WITH OLD AND NEW VALUES

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('           UPDATE SUCCESSFUL');
    DBMS_OUTPUT.PUT_LINE('========================================');

    DBMS_OUTPUT.PUT_LINE('OLD VALUES:');
    DBMS_OUTPUT.PUT_LINE('PLAN ID          : ' || V_PLAN_ID);
    DBMS_OUTPUT.PUT_LINE('PLAN NAME        : ' || V_OLD_PLAN_NAME);
    DBMS_OUTPUT.PUT_LINE('DURATION         : ' || V_OLD_DURATION || ' MONTHS');
    DBMS_OUTPUT.PUT_LINE('PRICE (RS)       : ' || V_OLD_PRICE);
    DBMS_OUTPUT.PUT_LINE('STATUS           : ' || V_STATUS);

    DBMS_OUTPUT.PUT_LINE('----------------------------------------');

    DBMS_OUTPUT.PUT_LINE('NEW VALUES:');
    DBMS_OUTPUT.PUT_LINE('PLAN ID          : ' || V_PLAN_ID);
    DBMS_OUTPUT.PUT_LINE('PLAN NAME        : ' || V_PLAN_NAME);
    DBMS_OUTPUT.PUT_LINE('DURATION         : ' || V_DURATION || ' MONTHS');
    DBMS_OUTPUT.PUT_LINE('PRICE (RS)       : ' || V_PRICE);
    DBMS_OUTPUT.PUT_LINE('STATUS           : ' || V_STATUS);

    DBMS_OUTPUT.PUT_LINE('========================================');


EXCEPTION
    WHEN OTHERS THEN

        -- IDENTIFY ERROR MESSAGE

        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            V_ERROR_MESSAGE :=
                SUBSTR(SQLERRM, INSTR(SQLERRM, ':') + 2);

        ELSIF SQLCODE = -1 THEN
            V_ERROR_MESSAGE := 'PLAN NAME ALREADY EXISTS.';

        ELSIF SQLCODE = -6502 THEN
            V_ERROR_MESSAGE :=
                'INPUT VALUE EXCEEDS THE ALLOWED SIZE OR PRECISION.';

        ELSIF SQLCODE = -1722 THEN
            V_ERROR_MESSAGE :=
                'INVALID NUMERIC INPUT. ENTER VALID NUMBERS.';

        ELSIF SQLCODE = -12899 THEN
            V_ERROR_MESSAGE :=
                'INPUT VALUE EXCEEDS THE COLUMN SIZE.';

        ELSE
            V_ERROR_MESSAGE :=
                'UNABLE TO UPDATE MEMBERSHIP PLAN. PLEASE CHECK THE INPUT VALUES.';
        END IF;


        -- DISPLAY FAILURE MESSAGE

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('           UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || V_ERROR_MESSAGE);
        DBMS_OUTPUT.PUT_LINE('========================================');


        -- DISPLAY ACTIVE MEMBERSHIP PLANS ONLY

        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
        '+-----------+----------------------------+--------------------+-------------------+--------------+');

        DBMS_OUTPUT.PUT_LINE(
        '| PLAN_ID   | PLAN_NAME                  | DURATION_MONTHS    | PRICE (RS)        | STATUS       |');

        DBMS_OUTPUT.PUT_LINE(
        '+-----------+----------------------------+--------------------+-------------------+--------------+');

        V_DETAILS_COUNT := 0;

        FOR R IN
        (
            SELECT PLAN_ID,
                   PLAN_NAME,
                   DURATION_MONTHS,
                   PRICE,
                   STATUS
            FROM MEMBERSHIP_PLANS_GM
            WHERE UPPER(TRIM(STATUS)) = 'ACTIVE'
            ORDER BY PLAN_ID
        )
        LOOP
            V_DETAILS_COUNT := V_DETAILS_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| '||LPAD(TO_CHAR(R.PLAN_ID),9)||' | '||
                RPAD(SUBSTR(R.PLAN_NAME,1,26),26)||' | '||
                LPAD(TO_CHAR(R.DURATION_MONTHS),18)||' | '||
                RPAD(SUBSTR(R.PRICE,1,17),17)||' | '||
                RPAD(R.STATUS,12)||' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+-----------+----------------------------+--------------------+-------------------+--------------+');

        IF V_DETAILS_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO AVAILABLE DETAILS FOUND.');
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE RECORDS: ' || V_DETAILS_COUNT
        );

        DBMS_OUTPUT.PUT_LINE('========================================');

END;

PROCEDURE DELETE_MEMBERSHIP_PLAN
(
    P_PLAN_ID IN VARCHAR2
)
AS
    V_PLAN_ID         NUMBER;
    V_COUNT           NUMBER;
    V_STATUS          MEMBERSHIP_PLANS_GM.STATUS%TYPE;
    V_CANCELLED_COUNT NUMBER;
    V_ERROR_MESSAGE   VARCHAR2(4000);

    -- PROCEDURE TO DISPLAY AVAILABLE MEMBERSHIP PLANS

    PROCEDURE DISPLAY_AVAILABLE_DETAILS
    AS
        V_FOUND NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');
        DBMS_OUTPUT.PUT_LINE(' ');

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+----------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| PLAN ID    | PLAN NAME            | DURATION | PRICE        | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+----------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT PLAN_ID,
                   PLAN_NAME,
                   DURATION_MONTHS,
                   PRICE,
                   STATUS
            FROM MEMBERSHIP_PLANS_GM
            ORDER BY PLAN_ID
        )
        LOOP
            V_FOUND := V_FOUND + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.PLAN_ID), 10) ||
                ' | ' || RPAD(SUBSTR(R.PLAN_NAME, 1, 20), 20) ||
                ' | ' || LPAD(TO_CHAR(R.DURATION_MONTHS), 8) ||
                ' | ' || LPAD(R.PRICE, 12) ||
                ' | ' || RPAD(R.STATUS, 10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+----------+--------------+------------+'
        );

        IF V_FOUND = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO AVAILABLE DETAILS FOUND.');
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL MEMBERSHIP PLANS: ' || V_FOUND
        );

    END DISPLAY_AVAILABLE_DETAILS;


BEGIN

    -- VALIDATE REQUIRED PLAN ID

    IF TRIM(P_PLAN_ID) IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'THE FOLLOWING REQUIRED FIELDS ARE MISSING: PLAN ID. PLEASE FILL ALL THE DETAILS.'
        );
    END IF;


    -- VALIDATE PLAN ID FORMAT

    IF NOT REGEXP_LIKE(TRIM(P_PLAN_ID), '^-?[0-9]+$') THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'INVALID PLAN ID. ENTER WHOLE NUMBERS ONLY.'
        );
    END IF;


    -- VALIDATE PLAN ID LENGTH

    IF LENGTH(TRIM(P_PLAN_ID)) > 10 THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'PLAN ID EXCEEDS THE ALLOWED LENGTH.'
        );
    END IF;


    V_PLAN_ID := TO_NUMBER(TRIM(P_PLAN_ID));


    -- VALIDATE NEGATIVE PLAN ID

    IF V_PLAN_ID < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'INVALID PLAN ID. PLAN ID MUST BE A POSITIVE WHOLE NUMBER.'
        );
    END IF;


    -- VALIDATE ZERO PLAN ID

    IF V_PLAN_ID = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'INVALID PLAN ID. PLAN ID MUST BE GREATER THAN ZERO.'
        );
    END IF;


    -- CHECK WHETHER PLAN EXISTS

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERSHIP_PLANS_GM
    WHERE PLAN_ID = V_PLAN_ID;

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'MEMBERSHIP PLAN ID ' || V_PLAN_ID || ' DOES NOT EXIST.'
        );
    END IF;


    -- GET CURRENT PLAN STATUS

    SELECT STATUS
    INTO V_STATUS
    FROM MEMBERSHIP_PLANS_GM
    WHERE PLAN_ID = V_PLAN_ID
    FOR UPDATE;


    -- CHECK WHETHER PLAN IS ALREADY INACTIVE

    IF UPPER(TRIM(V_STATUS)) = 'INACTIVE' THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'PLAN ID ' || V_PLAN_ID || ' IS ALREADY INACTIVE.'
        );
    END IF;


    -- DEACTIVATE MEMBERSHIP PLAN

    UPDATE MEMBERSHIP_PLANS_GM
    SET STATUS = 'Inactive'
    WHERE PLAN_ID = V_PLAN_ID;


    -- CANCEL ACTIVE MEMBERS ASSIGNED TO THIS PLAN

    UPDATE MEMBERS_GM
    SET STATUS = 'Cancelled'
    WHERE PLAN_ID = V_PLAN_ID
      AND STATUS = 'Active';


    -- GET NUMBER OF CANCELLED MEMBERS

    V_CANCELLED_COUNT := SQL%ROWCOUNT;


    -- DISPLAY SUCCESS MESSAGE

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('           DELETE SUCCESSFUL');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('PLAN ID           : ' || V_PLAN_ID);
    DBMS_OUTPUT.PUT_LINE('OLD PLAN STATUS   : ' || V_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW PLAN STATUS   : Inactive');
    DBMS_OUTPUT.PUT_LINE('MEMBERS CANCELLED : ' || V_CANCELLED_COUNT);
    DBMS_OUTPUT.PUT_LINE('========================================');


EXCEPTION
    WHEN OTHERS THEN

        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            V_ERROR_MESSAGE :=
                SUBSTR(SQLERRM, INSTR(SQLERRM, ':') + 2);

        ELSIF SQLCODE = -6502 THEN
            V_ERROR_MESSAGE :=
                'INPUT VALUE EXCEEDS THE ALLOWED SIZE OR PRECISION.';

        ELSIF SQLCODE = -1722 THEN
            V_ERROR_MESSAGE :=
                'INVALID NUMERIC INPUT. ENTER VALID NUMBERS.';

        ELSE
            V_ERROR_MESSAGE :=
                'UNABLE TO DEACTIVATE MEMBERSHIP PLAN. PLEASE CHECK THE INPUT VALUES.';
        END IF;


        DBMS_OUTPUT.PUT_LINE('=============================================================');
        DBMS_OUTPUT.PUT_LINE('           DELETE FAILED');
        DBMS_OUTPUT.PUT_LINE('=============================================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || V_ERROR_MESSAGE);
        DBMS_OUTPUT.PUT_LINE('=============================================================');

        -- DISPLAY AVAILABLE DETAILS AFTER ERROR

        DISPLAY_AVAILABLE_DETAILS;

END;

PROCEDURE SEARCH_MEMBERSHIP_PLANS
(
    P_PLAN_ID          IN VARCHAR2,
    P_PLAN_NAME        IN VARCHAR2,
    P_DURATION_MONTHS  IN VARCHAR2,
    P_PRICE            IN VARCHAR2,
    P_STATUS           IN VARCHAR2
)
AS
    V_COUNT          NUMBER := 0;
    V_AVAILABLE      NUMBER := 0;
    V_STATUS         VARCHAR2(20);
    V_INVALID_INPUT  BOOLEAN := FALSE;
    V_SEARCH_FILTER  BOOLEAN := FALSE;

BEGIN

    --------------------------------------------------
    -- 1. CHECK WHETHER ANY SEARCH PARAMETER IS GIVEN
    --------------------------------------------------

    IF NULLIF(TRIM(P_PLAN_ID),'') IS NOT NULL
       OR NULLIF(TRIM(P_PLAN_NAME),'') IS NOT NULL
       OR NULLIF(TRIM(P_DURATION_MONTHS),'') IS NOT NULL
       OR NULLIF(TRIM(P_PRICE),'') IS NOT NULL
       OR NULLIF(TRIM(P_STATUS),'') IS NOT NULL THEN

        V_SEARCH_FILTER := TRUE;

    END IF;


    --------------------------------------------------
    -- 2. DEFAULT STATUS
    --------------------------------------------------

    IF NULLIF(TRIM(P_STATUS),'') IS NOT NULL THEN

        V_STATUS := UPPER(TRIM(P_STATUS));

    ELSIF V_SEARCH_FILTER = FALSE THEN

        V_STATUS := 'ACTIVE';

    ELSE

        V_STATUS := NULL;

    END IF;


    --------------------------------------------------
    -- 3. CHECK INVALID SEARCH INPUTS
    --------------------------------------------------

    IF NULLIF(TRIM(P_PLAN_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_PLAN_ID),'^[0-9]+$')
           OR TRIM(P_PLAN_ID) = '0' THEN

            V_INVALID_INPUT := TRUE;

        END IF;

    END IF;


    IF NULLIF(TRIM(P_DURATION_MONTHS),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_DURATION_MONTHS),'^[0-9]+$')
           OR TRIM(P_DURATION_MONTHS) = '0' THEN

            V_INVALID_INPUT := TRUE;

        END IF;

    END IF;


    IF NULLIF(TRIM(P_PRICE),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_PRICE),
            '^[0-9]+(\.[0-9]{1,2})?$'
        ) THEN

            V_INVALID_INPUT := TRUE;

        END IF;

    END IF;


    --------------------------------------------------
    -- 4. COUNT MATCHING MEMBERSHIP PLANS
    --------------------------------------------------

    IF V_INVALID_INPUT = FALSE THEN

        SELECT COUNT(*)
        INTO V_COUNT
        FROM MEMBERSHIP_PLANS_GM
        WHERE (
                V_STATUS IS NULL
                OR UPPER(TRIM(STATUS)) = V_STATUS
              )

          AND (
                NULLIF(TRIM(P_PLAN_ID),'') IS NULL
                OR TO_CHAR(PLAN_ID) LIKE '%'||TRIM(P_PLAN_ID)||'%'
              )

          AND (
                NULLIF(TRIM(P_PLAN_NAME),'') IS NULL
                OR UPPER(PLAN_NAME) LIKE '%'||
                   UPPER(TRIM(P_PLAN_NAME))||'%'
              )

          AND (
                NULLIF(TRIM(P_DURATION_MONTHS),'') IS NULL
                OR TO_CHAR(DURATION_MONTHS) LIKE
                   '%'||TRIM(P_DURATION_MONTHS)||'%'
              )

          AND (
                NULLIF(TRIM(P_PRICE),'') IS NULL
                OR REGEXP_REPLACE(TRIM(PRICE),'[^0-9.]','')
                   LIKE '%'||TRIM(P_PRICE)||'%'
              );

    END IF;


    --------------------------------------------------
    -- 5. DISPLAY AVAILABLE DETAILS IF NO MATCH
    -- AVAILABLE DETAILS: ACTIVE RECORDS ONLY
    --------------------------------------------------

    IF V_COUNT = 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            'NO MATCHING MEMBERSHIP PLAN FOUND'
        );

        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+------------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| PLAN_ID    | PLAN_NAME            | DURATION_MONTHS  | PRICE (RS)   | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+------------------+--------------+------------+'
        );

        FOR R IN (
            SELECT PLAN_ID, PLAN_NAME, DURATION_MONTHS, PRICE, STATUS
            FROM MEMBERSHIP_PLANS_GM
            WHERE UPPER(TRIM(STATUS)) = 'ACTIVE'
            ORDER BY PLAN_ID
        ) LOOP

            V_AVAILABLE := V_AVAILABLE + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| '||RPAD(TO_CHAR(R.PLAN_ID),10)||' | '||
                RPAD(SUBSTR(R.PLAN_NAME,1,20),20)||' | '||
                LPAD(TO_CHAR(R.DURATION_MONTHS),16)||' | '||
                LPAD(
                    REGEXP_REPLACE(TRIM(R.PRICE),'RS$','',1,0,'i'),
                    12
                )||' | '||
                RPAD(R.STATUS,10)||' |'
            );

        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+------------------+--------------+------------+'
        );

        IF V_AVAILABLE = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'NO AVAILABLE DETAILS FOUND.'
            );
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE RECORDS: '||V_AVAILABLE
        );

        RETURN;

    END IF;


    --------------------------------------------------
    -- 6. DISPLAY MATCHING MEMBERSHIP PLANS
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('MATCHING MEMBERSHIP PLANS:');

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------------+------------------+--------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| PLAN_ID    | PLAN_NAME            | DURATION_MONTHS  | PRICE (RS)   | STATUS     |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------------+------------------+--------------+------------+'
    );

    FOR R IN (
        SELECT PLAN_ID, PLAN_NAME, DURATION_MONTHS, PRICE, STATUS
        FROM MEMBERSHIP_PLANS_GM
        WHERE (
                V_STATUS IS NULL
                OR UPPER(TRIM(STATUS)) = V_STATUS
              )

          AND (
                NULLIF(TRIM(P_PLAN_ID),'') IS NULL
                OR TO_CHAR(PLAN_ID) LIKE '%'||TRIM(P_PLAN_ID)||'%'
              )

          AND (
                NULLIF(TRIM(P_PLAN_NAME),'') IS NULL
                OR UPPER(PLAN_NAME) LIKE '%'||
                   UPPER(TRIM(P_PLAN_NAME))||'%'
              )

          AND (
                NULLIF(TRIM(P_DURATION_MONTHS),'') IS NULL
                OR TO_CHAR(DURATION_MONTHS) LIKE
                   '%'||TRIM(P_DURATION_MONTHS)||'%'
              )

          AND (
                NULLIF(TRIM(P_PRICE),'') IS NULL
                OR REGEXP_REPLACE(TRIM(PRICE),'[^0-9.]','')
                   LIKE '%'||TRIM(P_PRICE)||'%'
              )

        ORDER BY PLAN_ID
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            '| '||RPAD(TO_CHAR(R.PLAN_ID),10)||' | '||
            RPAD(SUBSTR(R.PLAN_NAME,1,20),20)||' | '||
            LPAD(TO_CHAR(R.DURATION_MONTHS),16)||' |'||
            LPAD(
                REGEXP_REPLACE(TRIM(R.PRICE),'RS$','',1,0,'i'),
                12
            )||' | '||
            RPAD(R.STATUS,10)||' |'
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------------+------------------+--------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        'TOTAL RECORDS: '||V_COUNT
    );


EXCEPTION

    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            '     SEARCH MEMBERSHIP PLANS FAILED'
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            'ERROR: UNABLE TO SEARCH MEMBERSHIP PLANS. PLEASE CHECK THE INPUTS.'
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

END;

PROCEDURE SEARCH_MEMBERS_GM
(
    P_MEMBER_ID             IN VARCHAR2,
    P_FIRST_NAME            IN VARCHAR2,
    P_LAST_NAME             IN VARCHAR2,
    P_PHONE                 IN VARCHAR2,
    P_EMAIL                 IN VARCHAR2,
    P_PLAN_ID               IN VARCHAR2,
    P_MEMBERSHIP_START_DATE IN VARCHAR2,
    P_MEMBERSHIP_END_DATE   IN VARCHAR2,
    P_STATUS                IN VARCHAR2
)
AS
    V_MEMBER_ID       VARCHAR2(30);
    V_FIRST_NAME      VARCHAR2(100);
    V_LAST_NAME       VARCHAR2(100);
    V_PHONE           VARCHAR2(30);
    V_EMAIL           VARCHAR2(320);
    V_PLAN_ID         VARCHAR2(30);
    V_START_DATE      VARCHAR2(30);
    V_END_DATE        VARCHAR2(30);
    V_STATUS          VARCHAR2(30);

    V_START_DATE_VALUE DATE;
    V_END_DATE_VALUE   DATE;

    V_COUNT           NUMBER := 0;
    V_TOTAL           NUMBER := 0;
    V_ERROR_MESSAGE   VARCHAR2(1000);

    --------------------------------------------------
    -- DISPLAY AVAILABLE MEMBER DETAILS
    --------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_DETAILS
    AS
        V_AVAILABLE_COUNT NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '| MEMBER_ID  | FIRST_NAME     | LAST_NAME      | PHONE                | EMAIL                                    | PLAN_ID  | START_DATE   | END_DATE     | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT MEMBER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   PHONE,
                   EMAIL,
                   PLAN_ID,
                   MEMBERSHIP_START_DATE,
                   MEMBERSHIP_END_DATE,
                   STATUS
            FROM MEMBERS_GM
            WHERE UPPER(TRIM(STATUS)) = V_STATUS
            ORDER BY MEMBER_ID
        )
        LOOP
            V_AVAILABLE_COUNT := V_AVAILABLE_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' ||
                RPAD(TO_CHAR(R.MEMBER_ID),10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.FIRST_NAME,' '),1,14),14) || ' | ' ||
                RPAD(SUBSTR(NVL(R.LAST_NAME,' '),1,14),14) || ' | ' ||
                RPAD(SUBSTR(NVL(R.PHONE,' '),1,20),20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.EMAIL,' '),1,40),40) || ' | ' ||
                LPAD(NVL(TO_CHAR(R.PLAN_ID),' '),8) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_START_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_END_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(R.STATUS,' '),10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        IF V_AVAILABLE_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO AVAILABLE DETAILS FOUND.');
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE RECORDS: ' || V_AVAILABLE_COUNT
        );

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE(
                'UNABLE TO DISPLAY AVAILABLE MEMBER DETAILS.'
            );
    END DISPLAY_AVAILABLE_DETAILS;


BEGIN
    --------------------------------------------------
    -- 1. INITIALIZE SEARCH PARAMETERS
    --------------------------------------------------

    V_MEMBER_ID  := TRIM(P_MEMBER_ID);
    V_FIRST_NAME := TRIM(P_FIRST_NAME);
    V_LAST_NAME  := TRIM(P_LAST_NAME);
    V_EMAIL      := TRIM(P_EMAIL);
    V_PLAN_ID    := TRIM(P_PLAN_ID);
    V_START_DATE := TRIM(P_MEMBERSHIP_START_DATE);
    V_END_DATE   := TRIM(P_MEMBERSHIP_END_DATE);

    --------------------------------------------------
    -- 2. PHONE NORMALIZATION
    --------------------------------------------------

    V_PHONE := REGEXP_REPLACE(TRIM(P_PHONE), '[^0-9]', '');

    IF SUBSTR(V_PHONE, 1, 2) = '91'
       AND LENGTH(V_PHONE) > 2
    THEN
        V_PHONE := SUBSTR(V_PHONE, 3);
    END IF;

    --------------------------------------------------
    -- 3. DETERMINE SEARCH STATUS
    -- DEFAULT: ACTIVE
    --------------------------------------------------

    IF TRIM(P_STATUS) IS NOT NULL THEN
        V_STATUS := UPPER(TRIM(P_STATUS));
    ELSE
        V_STATUS := 'ACTIVE';
    END IF;

    --------------------------------------------------
    -- 4. VALIDATE MEMBER ID
    --------------------------------------------------

    IF V_MEMBER_ID IS NOT NULL THEN

        IF NOT REGEXP_LIKE(V_MEMBER_ID, '^[0-9]+$') THEN
            RAISE_APPLICATION_ERROR(
                -20011,
                'INVALID MEMBER ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        IF TO_NUMBER(V_MEMBER_ID) <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20012,
                'MEMBER ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- 5. VALIDATE PLAN ID
    --------------------------------------------------

    IF V_PLAN_ID IS NOT NULL THEN

        IF NOT REGEXP_LIKE(V_PLAN_ID, '^[0-9]+$') THEN
            RAISE_APPLICATION_ERROR(
                -20013,
                'INVALID PLAN ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        IF TO_NUMBER(V_PLAN_ID) <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20014,
                'PLAN ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- 6. VALIDATE MEMBERSHIP START DATE
    --------------------------------------------------

    IF V_START_DATE IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            V_START_DATE,
            '^[0-9]{2}-[A-Za-z]{3}-[0-9]{4}$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20015,
                'INVALID START DATE. USE DD-MON-YYYY.'
            );
        END IF;

        BEGIN
            V_START_DATE_VALUE := TO_DATE(
                UPPER(V_START_DATE),
                'FXDD-MON-YYYY',
                'NLS_DATE_LANGUAGE=ENGLISH'
            );
        EXCEPTION
            WHEN OTHERS THEN
                RAISE_APPLICATION_ERROR(
                    -20015,
                    'INVALID START DATE. USE DD-MON-YYYY.'
                );
        END;

    END IF;

    --------------------------------------------------
    -- 7. VALIDATE MEMBERSHIP END DATE
    --------------------------------------------------

    IF V_END_DATE IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            V_END_DATE,
            '^[0-9]{2}-[A-Za-z]{3}-[0-9]{4}$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20016,
                'INVALID END DATE. USE DD-MON-YYYY.'
            );
        END IF;

        BEGIN
            V_END_DATE_VALUE := TO_DATE(
                UPPER(V_END_DATE),
                'FXDD-MON-YYYY',
                'NLS_DATE_LANGUAGE=ENGLISH'
            );
        EXCEPTION
            WHEN OTHERS THEN
                RAISE_APPLICATION_ERROR(
                    -20016,
                    'INVALID END DATE. USE DD-MON-YYYY.'
                );
        END;

    END IF;

    --------------------------------------------------
    -- 8. COUNT MATCHING MEMBERS
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERS_GM
    WHERE
        (V_MEMBER_ID IS NULL
         OR TO_CHAR(MEMBER_ID) LIKE '%' || V_MEMBER_ID || '%')

    AND (V_FIRST_NAME IS NULL
         OR UPPER(FIRST_NAME) LIKE '%' ||
            UPPER(V_FIRST_NAME) || '%')

    AND (V_LAST_NAME IS NULL
         OR UPPER(LAST_NAME) LIKE '%' ||
            UPPER(V_LAST_NAME) || '%')

    AND (V_PHONE IS NULL
         OR
         (
            CASE
                WHEN LENGTH(REGEXP_REPLACE(PHONE, '[^0-9]', '')) = 12
                     AND SUBSTR(
                         REGEXP_REPLACE(PHONE, '[^0-9]', ''),
                         1,
                         2
                     ) = '91'
                THEN SUBSTR(
                         REGEXP_REPLACE(PHONE, '[^0-9]', ''),
                         3
                     )
                ELSE REGEXP_REPLACE(PHONE, '[^0-9]', '')
            END
         ) LIKE '%' || V_PHONE || '%')

    AND (V_EMAIL IS NULL
         OR UPPER(EMAIL) LIKE '%' ||
            UPPER(V_EMAIL) || '%')

    AND (V_PLAN_ID IS NULL
         OR TO_CHAR(PLAN_ID) LIKE '%' || V_PLAN_ID || '%')

    AND (V_START_DATE_VALUE IS NULL
         OR TRUNC(MEMBERSHIP_START_DATE) =
            TRUNC(V_START_DATE_VALUE))

    AND (V_END_DATE_VALUE IS NULL
         OR TRUNC(MEMBERSHIP_END_DATE) =
            TRUNC(V_END_DATE_VALUE))

    AND UPPER(TRIM(STATUS)) = V_STATUS;

    --------------------------------------------------
    -- 9. DISPLAY MATCHING MEMBERS
    --------------------------------------------------

    IF V_COUNT > 0 THEN

        DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '| MEMBER_ID  | FIRST_NAME     | LAST_NAME      | PHONE                | EMAIL                                    | PLAN_ID  | START_DATE   | END_DATE     | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT MEMBER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   PHONE,
                   EMAIL,
                   PLAN_ID,
                   MEMBERSHIP_START_DATE,
                   MEMBERSHIP_END_DATE,
                   STATUS
            FROM MEMBERS_GM
            WHERE
                (V_MEMBER_ID IS NULL
                 OR TO_CHAR(MEMBER_ID) LIKE '%' || V_MEMBER_ID || '%')

            AND (V_FIRST_NAME IS NULL
                 OR UPPER(FIRST_NAME) LIKE '%' ||
                    UPPER(V_FIRST_NAME) || '%')

            AND (V_LAST_NAME IS NULL
                 OR UPPER(LAST_NAME) LIKE '%' ||
                    UPPER(V_LAST_NAME) || '%')

            AND (V_PHONE IS NULL
                 OR
                 (
                    CASE
                        WHEN LENGTH(REGEXP_REPLACE(PHONE, '[^0-9]', '')) = 12
                             AND SUBSTR(
                                 REGEXP_REPLACE(PHONE, '[^0-9]', ''),
                                 1,
                                 2
                             ) = '91'
                        THEN SUBSTR(
                                 REGEXP_REPLACE(PHONE, '[^0-9]', ''),
                                 3
                             )
                        ELSE REGEXP_REPLACE(PHONE, '[^0-9]', '')
                    END
                 ) LIKE '%' || V_PHONE || '%')

            AND (V_EMAIL IS NULL
                 OR UPPER(EMAIL) LIKE '%' ||
                    UPPER(V_EMAIL) || '%')

            AND (V_PLAN_ID IS NULL
                 OR TO_CHAR(PLAN_ID) LIKE '%' || V_PLAN_ID || '%')

            AND (V_START_DATE_VALUE IS NULL
                 OR TRUNC(MEMBERSHIP_START_DATE) =
                    TRUNC(V_START_DATE_VALUE))

            AND (V_END_DATE_VALUE IS NULL
                 OR TRUNC(MEMBERSHIP_END_DATE) =
                    TRUNC(V_END_DATE_VALUE))

            AND UPPER(TRIM(STATUS)) = V_STATUS

            ORDER BY MEMBER_ID
        )
        LOOP

            DBMS_OUTPUT.PUT_LINE(
                '| ' ||
                RPAD(TO_CHAR(R.MEMBER_ID),10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.FIRST_NAME,' '),1,14),14) || ' | ' ||
                RPAD(SUBSTR(NVL(R.LAST_NAME,' '),1,14),14) || ' | ' ||
                RPAD(SUBSTR(NVL(R.PHONE,' '),1,20),20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.EMAIL,' '),1,40),40) || ' | ' ||
                LPAD(NVL(TO_CHAR(R.PLAN_ID),' '),8) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_START_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_END_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(R.STATUS,' '),10) || ' |'
            );

            V_TOTAL := V_TOTAL + 1;

        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL MATCHING MEMBERS: ' || V_TOTAL
        );

    ELSE

        --------------------------------------------------
        -- NO MATCHING RECORDS
        -- DISPLAY AVAILABLE RECORDS
        --------------------------------------------------

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('NO MATCHING MEMBERS FOUND.');
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_DETAILS;

        DBMS_OUTPUT.PUT_LINE('========================================');

    END IF;


EXCEPTION
    WHEN OTHERS THEN

        V_ERROR_MESSAGE := SQLERRM;

        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            V_ERROR_MESSAGE := SUBSTR(
                V_ERROR_MESSAGE,
                INSTR(V_ERROR_MESSAGE, ':') + 2
            );
        ELSE
            V_ERROR_MESSAGE :=
                'UNABLE TO SEARCH MEMBERS. PLEASE CHECK THE INPUTS.';
        END IF;

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('        SEARCH MEMBERS FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || V_ERROR_MESSAGE);
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_DETAILS;

        DBMS_OUTPUT.PUT_LINE('========================================');

END SEARCH_MEMBERS_GM;

PROCEDURE SEARCH_TRAINERS_GM
(
    P_TRAINER_ID     IN VARCHAR2,
    P_FIRST_NAME     IN VARCHAR2,
    P_LAST_NAME      IN VARCHAR2,
    P_SPECIALIZATION IN VARCHAR2,
    P_PHONE          IN VARCHAR2,
    P_STATUS         IN VARCHAR2
)
AS
    V_COUNT  NUMBER := 0;
    V_ID     NUMBER;
    V_STATUS VARCHAR2(20);
    V_PHONE  VARCHAR2(30);

BEGIN
    --------------------------------------------------
    -- INITIALIZE SEARCH PARAMETERS
    --------------------------------------------------

    IF NULLIF(TRIM(P_STATUS),'') IS NOT NULL THEN

        V_STATUS := UPPER(TRIM(P_STATUS));

    ELSIF NULLIF(TRIM(P_TRAINER_ID),'') IS NULL
      AND NULLIF(TRIM(P_FIRST_NAME),'') IS NULL
      AND NULLIF(TRIM(P_LAST_NAME),'') IS NULL
      AND NULLIF(TRIM(P_SPECIALIZATION),'') IS NULL
      AND NULLIF(TRIM(P_PHONE),'') IS NULL
    THEN

        V_STATUS := 'ACTIVE';

    ELSE

        V_STATUS := NULL;

    END IF;

    --------------------------------------------------
    -- NORMALIZE PHONE SEARCH INPUT
    --------------------------------------------------

    V_PHONE := REGEXP_REPLACE(TRIM(P_PHONE),'[^0-9]','');

    IF SUBSTR(V_PHONE,1,2) = '91'
       AND LENGTH(V_PHONE) > 2
    THEN
        V_PHONE := SUBSTR(V_PHONE,3);
    END IF;

    --------------------------------------------------
    -- VALIDATE TRAINER ID
    --------------------------------------------------

    IF NULLIF(TRIM(P_TRAINER_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_TRAINER_ID),'^[0-9]+$') THEN

            RAISE_APPLICATION_ERROR(
                -20021,
                'INVALID TRAINER ID. ENTER WHOLE NUMBERS ONLY.'
            );

        END IF;

        V_ID := TO_NUMBER(P_TRAINER_ID);

        IF V_ID <= 0 THEN

            RAISE_APPLICATION_ERROR(
                -20022,
                'TRAINER ID MUST BE POSITIVE.'
            );

        END IF;

    END IF;

    --------------------------------------------------
    -- COUNT MATCHING TRAINERS
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM TRAINERS_GM
    WHERE
        (
            V_STATUS IS NULL
            OR UPPER(TRIM(STATUS)) = V_STATUS
        )

    AND (
            NULLIF(TRIM(P_TRAINER_ID),'') IS NULL
            OR TO_CHAR(TRAINER_ID)
               LIKE '%'||TRIM(P_TRAINER_ID)||'%'
        )

    AND (
            NULLIF(TRIM(P_FIRST_NAME),'') IS NULL
            OR UPPER(FIRST_NAME)
               LIKE '%'||UPPER(TRIM(P_FIRST_NAME))||'%'
        )

    AND (
            NULLIF(TRIM(P_LAST_NAME),'') IS NULL
            OR UPPER(LAST_NAME)
               LIKE '%'||UPPER(TRIM(P_LAST_NAME))||'%'
        )

    AND (
            NULLIF(TRIM(P_SPECIALIZATION),'') IS NULL
            OR UPPER(SPECIALIZATION)
               LIKE '%'||UPPER(TRIM(P_SPECIALIZATION))||'%'
        )

    AND (
            V_PHONE IS NULL
            OR
            (
                CASE
                    WHEN LENGTH(
                        REGEXP_REPLACE(PHONE,'[^0-9]','')
                    ) = 12
                    AND SUBSTR(
                        REGEXP_REPLACE(PHONE,'[^0-9]',''),
                        1,
                        2
                    ) = '91'
                    THEN SUBSTR(
                        REGEXP_REPLACE(PHONE,'[^0-9]',''),
                        3
                    )
                    ELSE REGEXP_REPLACE(PHONE,'[^0-9]','')
                END
            ) LIKE '%'||V_PHONE||'%'
        );

    --------------------------------------------------
    -- NO MATCHING TRAINERS
    --------------------------------------------------

    IF V_COUNT = 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            'NO MATCHING TRAINERS FOUND.'
        );

        DBMS_OUTPUT.PUT_LINE(
            'AVAILABLE DETAILS: NO RECORDS MATCH THE SEARCH CRITERIA.'
        );

        RETURN;

    END IF;

    --------------------------------------------------
    -- DISPLAY MATCHING TRAINERS
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('MATCHING TRAINERS:');

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+----------------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| TRAINER_ID | FIRST_NAME     | LAST_NAME      | SPECIALIZATION       | PHONE                | STATUS     |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+----------------------+------------+'
    );

    FOR R IN
    (
        SELECT
            TRAINER_ID,
            FIRST_NAME,
            LAST_NAME,
            SPECIALIZATION,
            PHONE,
            STATUS
        FROM TRAINERS_GM
        WHERE
            (
                V_STATUS IS NULL
                OR UPPER(TRIM(STATUS)) = V_STATUS
            )

        AND (
                NULLIF(TRIM(P_TRAINER_ID),'') IS NULL
                OR TO_CHAR(TRAINER_ID)
                   LIKE '%'||TRIM(P_TRAINER_ID)||'%'
            )

        AND (
                NULLIF(TRIM(P_FIRST_NAME),'') IS NULL
                OR UPPER(FIRST_NAME)
                   LIKE '%'||UPPER(TRIM(P_FIRST_NAME))||'%'
            )

        AND (
                NULLIF(TRIM(P_LAST_NAME),'') IS NULL
                OR UPPER(LAST_NAME)
                   LIKE '%'||UPPER(TRIM(P_LAST_NAME))||'%'
            )

        AND (
                NULLIF(TRIM(P_SPECIALIZATION),'') IS NULL
                OR UPPER(SPECIALIZATION)
                   LIKE '%'||UPPER(TRIM(P_SPECIALIZATION))||'%'
            )

        AND (
                V_PHONE IS NULL
                OR
                (
                    CASE
                        WHEN LENGTH(
                            REGEXP_REPLACE(PHONE,'[^0-9]','')
                        ) = 12
                        AND SUBSTR(
                            REGEXP_REPLACE(PHONE,'[^0-9]',''),
                            1,
                            2
                        ) = '91'
                        THEN SUBSTR(
                            REGEXP_REPLACE(PHONE,'[^0-9]',''),
                            3
                        )
                        ELSE REGEXP_REPLACE(PHONE,'[^0-9]','')
                    END
                ) LIKE '%'||V_PHONE||'%'
            )

        ORDER BY TRAINER_ID
    )
    LOOP

        DBMS_OUTPUT.PUT_LINE(
            '| '||LPAD(TO_CHAR(R.TRAINER_ID),10)||' | '||
            RPAD(SUBSTR(R.FIRST_NAME,1,14),14)||' | '||
            RPAD(SUBSTR(R.LAST_NAME,1,14),14)||' | '||
            RPAD(SUBSTR(R.SPECIALIZATION,1,20),20)||' | '||
            RPAD(SUBSTR(R.PHONE,1,20),20)||' | '||
            RPAD(R.STATUS,10)||' |'
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------+----------------+----------------------+----------------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        'TOTAL RECORDS: '||V_COUNT
    );

EXCEPTION
    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            '       SEARCH TRAINERS FAILED'
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            'ERROR: '||
            CASE
                WHEN SQLCODE BETWEEN -20099 AND -20000
                THEN SUBSTR(
                    SQLERRM,
                    INSTR(SQLERRM,':')+2
                )
                ELSE
                    'UNABLE TO SEARCH TRAINERS. PLEASE CHECK THE INPUTS.'
            END
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            'AVAILABLE DETAILS:'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------+----------------+----------------------+----------------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| TRAINER_ID | FIRST_NAME     | LAST_NAME      | SPECIALIZATION       | PHONE                | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------+----------------+----------------------+----------------------+------------+'
        );

        V_COUNT := 0;

        FOR R IN
        (
            SELECT
                TRAINER_ID,
                FIRST_NAME,
                LAST_NAME,
                SPECIALIZATION,
                PHONE,
                STATUS
            FROM TRAINERS_GM
            WHERE UPPER(TRIM(STATUS)) = 'ACTIVE'
            ORDER BY TRAINER_ID
        )
        LOOP

            V_COUNT := V_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| '||LPAD(TO_CHAR(R.TRAINER_ID),10)||' | '||
                RPAD(SUBSTR(R.FIRST_NAME,1,14),14)||' | '||
                RPAD(SUBSTR(R.LAST_NAME,1,14),14)||' | '||
                RPAD(SUBSTR(R.SPECIALIZATION,1,20),20)||' | '||
                RPAD(SUBSTR(R.PHONE,1,20),20)||' | '||
                RPAD(R.STATUS,10)||' |'
            );

        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------+----------------+----------------------+----------------------+------------+'
        );

        IF V_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'NO AVAILABLE DETAILS FOUND.'
            );
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE RECORDS: '||V_COUNT
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

END SEARCH_TRAINERS_GM;

PROCEDURE SEARCH_CLASS_SCHEDULE_GM
(
    P_CLASS_ID            IN VARCHAR2,
    P_CLASS_NAME          IN VARCHAR2,
    P_TRAINER_ID          IN VARCHAR2,
    P_TRAINER_NAME        IN VARCHAR2,
    P_SPECIALIZATION      IN VARCHAR2,
    P_CLASS_DATE          IN VARCHAR2,
    P_START_TIME          IN VARCHAR2,
    P_END_TIME            IN VARCHAR2,
    P_CAPACITY            IN VARCHAR2,
    P_AVAILABLE_CAPACITY  IN VARCHAR2,
    P_STATUS              IN VARCHAR2
)
AS
    V_COUNT              NUMBER := 0;
    V_ID                 NUMBER;
    V_TRAINER_ID         NUMBER;
    V_CAPACITY           NUMBER;
    V_AVAILABLE_CAPACITY NUMBER;
    V_STATUS             VARCHAR2(20);

    --------------------------------------------------
    -- DISPLAY TABLE HEADER
    --------------------------------------------------

    PROCEDURE DISPLAY_TABLE_HEADER
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            '+----------+----------------------+------------+----------------------+----------------------+--------------+------------+------------+----------+-------------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| CLASS_ID | CLASS_NAME           | TRAINER_ID | TRAINER_NAME         | SPECIALIZATION       | CLASS_DATE   | START_TIME | END_TIME   | CAPACITY | AVAILABLE_CAPACITY | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+----------+----------------------+------------+----------------------+----------------------+--------------+------------+------------+----------+-------------------+------------+'
        );
    END DISPLAY_TABLE_HEADER;

    --------------------------------------------------
    -- DISPLAY TABLE ROW
    --------------------------------------------------

    PROCEDURE DISPLAY_TABLE_ROW
    (
        P_CLASS_ID            IN NUMBER,
        P_CLASS_NAME          IN VARCHAR2,
        P_TRAINER_ID          IN NUMBER,
        P_TRAINER_NAME        IN VARCHAR2,
        P_SPECIALIZATION      IN VARCHAR2,
        P_CLASS_DATE          IN DATE,
        P_START_TIME          IN VARCHAR2,
        P_END_TIME            IN VARCHAR2,
        P_CAPACITY            IN NUMBER,
        P_AVAILABLE_CAPACITY  IN NUMBER,
        P_STATUS              IN VARCHAR2
    )
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            '| ' || LPAD(TO_CHAR(P_CLASS_ID),8) || ' | ' ||
            RPAD(SUBSTR(NVL(P_CLASS_NAME,' '),1,20),20) || ' | ' ||
            LPAD(TO_CHAR(P_TRAINER_ID),10) || ' | ' ||
            RPAD(SUBSTR(NVL(P_TRAINER_NAME,'N/A'),1,20),20) || ' | ' ||
            RPAD(SUBSTR(NVL(P_SPECIALIZATION,'N/A'),1,20),20) || ' | ' ||
            RPAD(NVL(TO_CHAR(P_CLASS_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
            RPAD(SUBSTR(NVL(P_START_TIME,' '),1,10),10) || ' | ' ||
            RPAD(SUBSTR(NVL(P_END_TIME,' '),1,10),10) || ' | ' ||
            LPAD(TO_CHAR(P_CAPACITY),8) || ' | ' ||
            LPAD(TO_CHAR(P_AVAILABLE_CAPACITY),17) || ' | ' ||
            RPAD(NVL(P_STATUS,' '),10) || ' |'
        );
    END DISPLAY_TABLE_ROW;

    --------------------------------------------------
    -- DISPLAY AVAILABLE SCHEDULED CLASS RECORDS
    --------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_DETAILS
    AS
        V_TOTAL NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            CHR(10) || 'AVAILABLE CLASS SCHEDULE DETAILS:'
        );

        DISPLAY_TABLE_HEADER;

        FOR R IN
        (
            SELECT
                C.CLASS_ID,
                C.CLASS_NAME,
                C.TRAINER_ID,
                T.FIRST_NAME,
                T.LAST_NAME,
                T.SPECIALIZATION,
                C.CLASS_DATE,
                C.START_TIME,
                C.END_TIME,
                C.CAPACITY,
                C.AVAILABLE_CAPACITY,
                C.STATUS
            FROM CLASS_SCHEDULE_GM C
            LEFT JOIN TRAINERS_GM T
                ON C.TRAINER_ID = T.TRAINER_ID
            WHERE UPPER(TRIM(C.STATUS)) = 'SCHEDULED'
            ORDER BY C.CLASS_ID
        )
        LOOP
            V_TOTAL := V_TOTAL + 1;

            DISPLAY_TABLE_ROW(
                R.CLASS_ID,
                R.CLASS_NAME,
                R.TRAINER_ID,
                TRIM(
                    NVL(R.FIRST_NAME,'') || ' ' ||
                    NVL(R.LAST_NAME,'')
                ),
                R.SPECIALIZATION,
                R.CLASS_DATE,
                R.START_TIME,
                R.END_TIME,
                R.CAPACITY,
                R.AVAILABLE_CAPACITY,
                R.STATUS
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+----------+----------------------+------------+----------------------+----------------------+--------------+------------+------------+----------+-------------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE RECORDS: ' || V_TOTAL
        );

        IF V_TOTAL = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'NO SCHEDULED CLASS RECORDS AVAILABLE.'
            );
        END IF;

    END DISPLAY_AVAILABLE_DETAILS;

BEGIN

    --------------------------------------------------
    -- INITIALIZE STATUS
    --------------------------------------------------

    IF NULLIF(TRIM(P_STATUS),'') IS NOT NULL THEN

        V_STATUS := UPPER(TRIM(P_STATUS));

    ELSIF NULLIF(TRIM(P_CLASS_ID),'') IS NULL
      AND NULLIF(TRIM(P_CLASS_NAME),'') IS NULL
      AND NULLIF(TRIM(P_TRAINER_ID),'') IS NULL
      AND NULLIF(TRIM(P_TRAINER_NAME),'') IS NULL
      AND NULLIF(TRIM(P_SPECIALIZATION),'') IS NULL
      AND NULLIF(TRIM(P_CLASS_DATE),'') IS NULL
      AND NULLIF(TRIM(P_START_TIME),'') IS NULL
      AND NULLIF(TRIM(P_END_TIME),'') IS NULL
      AND NULLIF(TRIM(P_CAPACITY),'') IS NULL
      AND NULLIF(TRIM(P_AVAILABLE_CAPACITY),'') IS NULL
    THEN

        V_STATUS := 'SCHEDULED';

    ELSE

        V_STATUS := NULL;

    END IF;

    --------------------------------------------------
    -- VALIDATE CLASS ID
    --------------------------------------------------

    IF NULLIF(TRIM(P_CLASS_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_CLASS_ID),
            '^[0-9]+$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20031,
                'INVALID CLASS ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_ID := TO_NUMBER(P_CLASS_ID);

        IF V_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20032,
                'CLASS ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- VALIDATE TRAINER ID
    --------------------------------------------------

    IF NULLIF(TRIM(P_TRAINER_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_TRAINER_ID),
            '^[0-9]+$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20033,
                'INVALID TRAINER ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_TRAINER_ID := TO_NUMBER(P_TRAINER_ID);

        IF V_TRAINER_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20034,
                'TRAINER ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- VALIDATE TRAINER NAME
    --------------------------------------------------

    IF NULLIF(TRIM(P_TRAINER_NAME),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_TRAINER_NAME),
            '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20042,
                'INVALID TRAINER NAME. ONLY ENGLISH LETTERS AND SPACES ARE ALLOWED. NUMBERS AND SPECIAL CHARACTERS ARE NOT PERMITTED. EXAMPLE: RAHUL OR RAHUL KUMAR.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- VALIDATE CAPACITY
    --------------------------------------------------

    IF NULLIF(TRIM(P_CAPACITY),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_CAPACITY),
            '^[0-9]+$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20035,
                'INVALID CAPACITY. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_CAPACITY := TO_NUMBER(P_CAPACITY);

        IF V_CAPACITY <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20036,
                'CAPACITY MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- VALIDATE AVAILABLE CAPACITY
    --------------------------------------------------

    IF NULLIF(TRIM(P_AVAILABLE_CAPACITY),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_AVAILABLE_CAPACITY),
            '^[0-9]+$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20040,
                'INVALID AVAILABLE CAPACITY. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_AVAILABLE_CAPACITY := TO_NUMBER(P_AVAILABLE_CAPACITY);

        IF V_AVAILABLE_CAPACITY < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20041,
                'AVAILABLE CAPACITY CANNOT BE NEGATIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- VALIDATE CLASS DATE
    --------------------------------------------------

    IF NULLIF(TRIM(P_CLASS_DATE),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_CLASS_DATE),
            '^[0-9]{2}-[A-Za-z]{3}-[0-9]{4}$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20037,
                'INVALID CLASS DATE. USE DD-MON-YYYY.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- VALIDATE START TIME
    --------------------------------------------------

    IF NULLIF(TRIM(P_START_TIME),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_START_TIME),
            '^([01][0-9]|2[0-3]):[0-5][0-9]$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20038,
                'INVALID START TIME. USE HH24:MI.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- VALIDATE END TIME
    --------------------------------------------------

    IF NULLIF(TRIM(P_END_TIME),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_END_TIME),
            '^([01][0-9]|2[0-3]):[0-5][0-9]$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20039,
                'INVALID END TIME. USE HH24:MI.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- COUNT MATCHING CLASS SCHEDULES
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM CLASS_SCHEDULE_GM C
    LEFT JOIN TRAINERS_GM T
        ON C.TRAINER_ID = T.TRAINER_ID
    WHERE
        (
            V_STATUS IS NULL
            OR UPPER(TRIM(C.STATUS)) = V_STATUS
        )

    AND (
            NULLIF(TRIM(P_CLASS_ID),'') IS NULL
            OR TO_CHAR(C.CLASS_ID)
               LIKE '%' || TRIM(P_CLASS_ID) || '%'
        )

    AND (
            NULLIF(TRIM(P_CLASS_NAME),'') IS NULL
            OR UPPER(C.CLASS_NAME)
               LIKE '%' || UPPER(TRIM(P_CLASS_NAME)) || '%'
        )

    AND (
            NULLIF(TRIM(P_TRAINER_ID),'') IS NULL
            OR TO_CHAR(C.TRAINER_ID)
               LIKE '%' || TRIM(P_TRAINER_ID) || '%'
        )

    AND (
            NULLIF(TRIM(P_TRAINER_NAME),'') IS NULL
            OR UPPER(
                NVL(T.FIRST_NAME,'') || ' ' || NVL(T.LAST_NAME,'')
            ) LIKE '%' || UPPER(TRIM(P_TRAINER_NAME)) || '%'
            OR UPPER(T.FIRST_NAME)
               LIKE '%' || UPPER(TRIM(P_TRAINER_NAME)) || '%'
            OR UPPER(T.LAST_NAME)
               LIKE '%' || UPPER(TRIM(P_TRAINER_NAME)) || '%'
        )

    AND (
            NULLIF(TRIM(P_SPECIALIZATION),'') IS NULL
            OR UPPER(T.SPECIALIZATION)
               LIKE '%' || UPPER(TRIM(P_SPECIALIZATION)) || '%'
        )

    AND (
            NULLIF(TRIM(P_CLASS_DATE),'') IS NULL
            OR TO_CHAR(C.CLASS_DATE,'DD-MON-YYYY')
               LIKE '%' || UPPER(TRIM(P_CLASS_DATE)) || '%'
        )

    AND (
            NULLIF(TRIM(P_START_TIME),'') IS NULL
            OR C.START_TIME LIKE '%' || TRIM(P_START_TIME) || '%'
        )

    AND (
            NULLIF(TRIM(P_END_TIME),'') IS NULL
            OR C.END_TIME LIKE '%' || TRIM(P_END_TIME) || '%'
        )

    AND (
            NULLIF(TRIM(P_CAPACITY),'') IS NULL
            OR TO_CHAR(C.CAPACITY)
               LIKE '%' || TRIM(P_CAPACITY) || '%'
        )

    AND (
            NULLIF(TRIM(P_AVAILABLE_CAPACITY),'') IS NULL
            OR TO_CHAR(C.AVAILABLE_CAPACITY)
               LIKE '%' || TRIM(P_AVAILABLE_CAPACITY) || '%'
        );

    --------------------------------------------------
    -- NO MATCHING RECORDS
    --------------------------------------------------

    IF V_COUNT = 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            'NO MATCHING CLASS SCHEDULES FOUND.'
        );

        DISPLAY_AVAILABLE_DETAILS;

        RETURN;

    END IF;

    --------------------------------------------------
    -- DISPLAY MATCHING CLASS SCHEDULES
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE(
        CHR(10) || 'MATCHING CLASS SCHEDULES:'
    );

    DISPLAY_TABLE_HEADER;

    FOR R IN
    (
        SELECT
            C.CLASS_ID,
            C.CLASS_NAME,
            C.TRAINER_ID,
            T.FIRST_NAME,
            T.LAST_NAME,
            T.SPECIALIZATION,
            C.CLASS_DATE,
            C.START_TIME,
            C.END_TIME,
            C.CAPACITY,
            C.AVAILABLE_CAPACITY,
            C.STATUS
        FROM CLASS_SCHEDULE_GM C
        LEFT JOIN TRAINERS_GM T
            ON C.TRAINER_ID = T.TRAINER_ID
        WHERE
            (
                V_STATUS IS NULL
                OR UPPER(TRIM(C.STATUS)) = V_STATUS
            )

        AND (
                NULLIF(TRIM(P_CLASS_ID),'') IS NULL
                OR TO_CHAR(C.CLASS_ID)
                   LIKE '%' || TRIM(P_CLASS_ID) || '%'
            )

        AND (
                NULLIF(TRIM(P_CLASS_NAME),'') IS NULL
                OR UPPER(C.CLASS_NAME)
                   LIKE '%' || UPPER(TRIM(P_CLASS_NAME)) || '%'
            )

        AND (
                NULLIF(TRIM(P_TRAINER_ID),'') IS NULL
                OR TO_CHAR(C.TRAINER_ID)
                   LIKE '%' || TRIM(P_TRAINER_ID) || '%'
            )

        AND (
                NULLIF(TRIM(P_TRAINER_NAME),'') IS NULL
                OR UPPER(
                    NVL(T.FIRST_NAME,'') || ' ' || NVL(T.LAST_NAME,'')
                ) LIKE '%' || UPPER(TRIM(P_TRAINER_NAME)) || '%'
                OR UPPER(T.FIRST_NAME)
                   LIKE '%' || UPPER(TRIM(P_TRAINER_NAME)) || '%'
                OR UPPER(T.LAST_NAME)
                   LIKE '%' || UPPER(TRIM(P_TRAINER_NAME)) || '%'
            )

        AND (
                NULLIF(TRIM(P_SPECIALIZATION),'') IS NULL
                OR UPPER(T.SPECIALIZATION)
                   LIKE '%' || UPPER(TRIM(P_SPECIALIZATION)) || '%'
            )

        AND (
                NULLIF(TRIM(P_CLASS_DATE),'') IS NULL
                OR TO_CHAR(C.CLASS_DATE,'DD-MON-YYYY')
                   LIKE '%' || UPPER(TRIM(P_CLASS_DATE)) || '%'
            )

        AND (
                NULLIF(TRIM(P_START_TIME),'') IS NULL
                OR C.START_TIME LIKE '%' || TRIM(P_START_TIME) || '%'
            )

        AND (
                NULLIF(TRIM(P_END_TIME),'') IS NULL
                OR C.END_TIME LIKE '%' || TRIM(P_END_TIME) || '%'
            )

        AND (
                NULLIF(TRIM(P_CAPACITY),'') IS NULL
                OR TO_CHAR(C.CAPACITY)
                   LIKE '%' || TRIM(P_CAPACITY) || '%'
            )

        AND (
                NULLIF(TRIM(P_AVAILABLE_CAPACITY),'') IS NULL
                OR TO_CHAR(C.AVAILABLE_CAPACITY)
                   LIKE '%' || TRIM(P_AVAILABLE_CAPACITY) || '%'
            )

        ORDER BY C.CLASS_ID
    )
    LOOP

        DISPLAY_TABLE_ROW(
            R.CLASS_ID,
            R.CLASS_NAME,
            R.TRAINER_ID,
            TRIM(
                NVL(R.FIRST_NAME,'') || ' ' ||
                NVL(R.LAST_NAME,'')
            ),
            R.SPECIALIZATION,
            R.CLASS_DATE,
            R.START_TIME,
            R.END_TIME,
            R.CAPACITY,
            R.AVAILABLE_CAPACITY,
            R.STATUS
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        '+----------+----------------------+------------+----------------------+----------------------+--------------+------------+------------+----------+-------------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        'TOTAL RECORDS: ' || V_COUNT
    );

EXCEPTION
    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            '    SEARCH CLASS SCHEDULE FAILED'
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            'ERROR: ' ||
            CASE
                WHEN SQLCODE BETWEEN -20099 AND -20000
                THEN SUBSTR(SQLERRM,INSTR(SQLERRM,':')+2)
                ELSE 'UNABLE TO SEARCH CLASS SCHEDULES. PLEASE CHECK THE INPUTS.'
            END
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DISPLAY_AVAILABLE_DETAILS;

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

END SEARCH_CLASS_SCHEDULE_GM;

PROCEDURE SEARCH_BOOKINGS_GM
(
    P_BOOKING_ID   IN VARCHAR2,
    P_CLASS_ID     IN VARCHAR2,
    P_MEMBER_ID    IN VARCHAR2,
    P_MEMBER_NAME  IN VARCHAR2,
    P_BOOKING_DATE IN VARCHAR2,
    P_STATUS       IN VARCHAR2
)
AS
    V_COUNT     NUMBER := 0;
    V_ID        NUMBER;
    V_CLASS_ID  NUMBER;
    V_MEMBER_ID NUMBER;
    V_STATUS    VARCHAR2(20);

    --------------------------------------------------
    -- DISPLAY BOOKING TABLE HEADER
    --------------------------------------------------

    PROCEDURE DISPLAY_TABLE_HEADER
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            '+------------+------------+------------+----------------------------------+--------------+--------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| BOOKING_ID | CLASS_ID   | MEMBER_ID  | MEMBER_NAME                      | BOOKING_DATE | STATUS       |'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+------------+------------+------------+----------------------------------+--------------+--------------+'
        );
    END DISPLAY_TABLE_HEADER;

    --------------------------------------------------
    -- DISPLAY BOOKING TABLE ROW
    --------------------------------------------------

    PROCEDURE DISPLAY_TABLE_ROW
    (
        P_BOOKING_ID  IN NUMBER,
        P_CLASS_ID    IN NUMBER,
        P_MEMBER_ID   IN NUMBER,
        P_MEMBER_NAME IN VARCHAR2,
        P_BOOKING_DATE IN DATE,
        P_STATUS      IN VARCHAR2
    )
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            '| ' || LPAD(TO_CHAR(P_BOOKING_ID),10) || ' | ' ||
            LPAD(TO_CHAR(P_CLASS_ID),10) || ' | ' ||
            LPAD(TO_CHAR(P_MEMBER_ID),10) || ' | ' ||
            RPAD(SUBSTR(TRIM(P_MEMBER_NAME),1,32),32) || ' | ' ||
            RPAD(TO_CHAR(P_BOOKING_DATE,'DD-MON-YYYY'),12) || ' | ' ||
            RPAD(P_STATUS,12) || ' |'
        );
    END DISPLAY_TABLE_ROW;

    --------------------------------------------------
    -- DISPLAY AVAILABLE BOOKING DETAILS
    --------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_DETAILS
    AS
    BEGIN
        V_COUNT := 0;

        DBMS_OUTPUT.PUT_LINE(
            CHR(10) || 'AVAILABLE BOOKING DETAILS:'
        );

        DISPLAY_TABLE_HEADER;

        FOR R IN
        (
            SELECT
                B.BOOKING_ID,
                B.CLASS_ID,
                B.MEMBER_ID,
                NVL(M.FIRST_NAME,'') || ' ' ||
                NVL(M.LAST_NAME,'') AS MEMBER_NAME,
                B.BOOKING_DATE,
                B.STATUS
            FROM BOOKINGS_GM B
            LEFT JOIN MEMBERS_GM M
                ON B.MEMBER_ID = M.MEMBER_ID
            WHERE UPPER(TRIM(B.STATUS)) =
                  NVL(NULLIF(UPPER(TRIM(P_STATUS)),''),'BOOKED')
            ORDER BY B.BOOKING_ID
        )
        LOOP
            V_COUNT := V_COUNT + 1;

            DISPLAY_TABLE_ROW(
                R.BOOKING_ID,
                R.CLASS_ID,
                R.MEMBER_ID,
                R.MEMBER_NAME,
                R.BOOKING_DATE,
                R.STATUS
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+------------+------------+----------------------------------+--------------+--------------+'
        );

        IF V_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'NO AVAILABLE DETAILS FOUND.'
            );
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE RECORDS: ' || V_COUNT
        );

    END DISPLAY_AVAILABLE_DETAILS;

BEGIN

    --------------------------------------------------
    -- STATUS FILTERING
    --------------------------------------------------

    IF NULLIF(TRIM(P_STATUS),'') IS NOT NULL THEN

        V_STATUS := UPPER(TRIM(P_STATUS));

    ELSIF NULLIF(TRIM(P_BOOKING_ID),'') IS NULL
      AND NULLIF(TRIM(P_CLASS_ID),'') IS NULL
      AND NULLIF(TRIM(P_MEMBER_ID),'') IS NULL
      AND NULLIF(TRIM(P_MEMBER_NAME),'') IS NULL
      AND NULLIF(TRIM(P_BOOKING_DATE),'') IS NULL THEN

        V_STATUS := 'BOOKED';

    ELSE

        V_STATUS := NULL;

    END IF;

    --------------------------------------------------
    -- BOOKING ID VALIDATION
    --------------------------------------------------

    IF NULLIF(TRIM(P_BOOKING_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_BOOKING_ID),
            '^[0-9]+$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20041,
                'INVALID BOOKING ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_ID := TO_NUMBER(P_BOOKING_ID);

        IF V_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20042,
                'BOOKING ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- CLASS ID VALIDATION
    --------------------------------------------------

    IF NULLIF(TRIM(P_CLASS_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_CLASS_ID),
            '^[0-9]+$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20043,
                'INVALID CLASS ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_CLASS_ID := TO_NUMBER(P_CLASS_ID);

        IF V_CLASS_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20044,
                'CLASS ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- MEMBER ID VALIDATION
    --------------------------------------------------

    IF NULLIF(TRIM(P_MEMBER_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_MEMBER_ID),
            '^[0-9]+$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20045,
                'INVALID MEMBER ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_MEMBER_ID := TO_NUMBER(P_MEMBER_ID);

        IF V_MEMBER_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20046,
                'MEMBER ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- MEMBER NAME VALIDATION
    --------------------------------------------------

    IF NULLIF(TRIM(P_MEMBER_NAME),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_MEMBER_NAME),
            '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20048,
                'INVALID MEMBER NAME. ONLY ENGLISH LETTERS AND SPACES ARE ALLOWED. NUMBERS AND SPECIAL CHARACTERS ARE NOT PERMITTED. EXAMPLE: RAHUL OR RAHUL KUMAR.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- BOOKING DATE VALIDATION
    --------------------------------------------------

    IF NULLIF(TRIM(P_BOOKING_DATE),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_BOOKING_DATE),
            '^[0-9]{2}-[A-Za-z]{3}-[0-9]{4}$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20047,
                'INVALID BOOKING DATE. USE DD-MON-YYYY.'
            );
        END IF;

    END IF;

    --------------------------------------------------
    -- COUNT MATCHING BOOKINGS
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM BOOKINGS_GM B
    LEFT JOIN MEMBERS_GM M
        ON B.MEMBER_ID = M.MEMBER_ID
    WHERE
        (
            V_STATUS IS NULL
            OR UPPER(TRIM(B.STATUS)) = V_STATUS
        )

    AND (
            NULLIF(TRIM(P_BOOKING_ID),'') IS NULL
            OR TO_CHAR(B.BOOKING_ID)
               LIKE '%' || TRIM(P_BOOKING_ID) || '%'
        )

    AND (
            NULLIF(TRIM(P_CLASS_ID),'') IS NULL
            OR TO_CHAR(B.CLASS_ID)
               LIKE '%' || TRIM(P_CLASS_ID) || '%'
        )

    AND (
            NULLIF(TRIM(P_MEMBER_ID),'') IS NULL
            OR TO_CHAR(B.MEMBER_ID)
               LIKE '%' || TRIM(P_MEMBER_ID) || '%'
        )

    AND (
            NULLIF(TRIM(P_MEMBER_NAME),'') IS NULL
            OR UPPER(
                NVL(M.FIRST_NAME,'') || ' ' ||
                NVL(M.LAST_NAME,'')
            ) LIKE '%' || UPPER(TRIM(P_MEMBER_NAME)) || '%'
            OR UPPER(NVL(M.FIRST_NAME,''))
               LIKE '%' || UPPER(TRIM(P_MEMBER_NAME)) || '%'
            OR UPPER(NVL(M.LAST_NAME,''))
               LIKE '%' || UPPER(TRIM(P_MEMBER_NAME)) || '%'
        )

    AND (
            NULLIF(TRIM(P_BOOKING_DATE),'') IS NULL
            OR TO_CHAR(B.BOOKING_DATE,'DD-MON-YYYY')
               LIKE '%' || UPPER(TRIM(P_BOOKING_DATE)) || '%'
        );

    --------------------------------------------------
    -- NO MATCHING BOOKINGS
    --------------------------------------------------

    IF V_COUNT = 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            'NO MATCHING BOOKINGS FOUND.'
        );

        DBMS_OUTPUT.PUT_LINE(
            'AVAILABLE DETAILS: NO RECORDS MATCH THE SEARCH CRITERIA.'
        );

        RETURN;

    END IF;

    --------------------------------------------------
    -- DISPLAY MATCHING BOOKINGS
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE(
        CHR(10) || 'MATCHING BOOKINGS:'
    );

    DISPLAY_TABLE_HEADER;

    FOR R IN
    (
        SELECT
            B.BOOKING_ID,
            B.CLASS_ID,
            B.MEMBER_ID,
            NVL(M.FIRST_NAME,'') || ' ' ||
            NVL(M.LAST_NAME,'') AS MEMBER_NAME,
            B.BOOKING_DATE,
            B.STATUS
        FROM BOOKINGS_GM B
        LEFT JOIN MEMBERS_GM M
            ON B.MEMBER_ID = M.MEMBER_ID
        WHERE
            (
                V_STATUS IS NULL
                OR UPPER(TRIM(B.STATUS)) = V_STATUS
            )

        AND (
                NULLIF(TRIM(P_BOOKING_ID),'') IS NULL
                OR TO_CHAR(B.BOOKING_ID)
                   LIKE '%' || TRIM(P_BOOKING_ID) || '%'
            )

        AND (
                NULLIF(TRIM(P_CLASS_ID),'') IS NULL
                OR TO_CHAR(B.CLASS_ID)
                   LIKE '%' || TRIM(P_CLASS_ID) || '%'
            )

        AND (
                NULLIF(TRIM(P_MEMBER_ID),'') IS NULL
                OR TO_CHAR(B.MEMBER_ID)
                   LIKE '%' || TRIM(P_MEMBER_ID) || '%'
            )

        AND (
                NULLIF(TRIM(P_MEMBER_NAME),'') IS NULL
                OR UPPER(
                    NVL(M.FIRST_NAME,'') || ' ' ||
                    NVL(M.LAST_NAME,'')
                ) LIKE '%' || UPPER(TRIM(P_MEMBER_NAME)) || '%'
                OR UPPER(NVL(M.FIRST_NAME,''))
                   LIKE '%' || UPPER(TRIM(P_MEMBER_NAME)) || '%'
                OR UPPER(NVL(M.LAST_NAME,''))
                   LIKE '%' || UPPER(TRIM(P_MEMBER_NAME)) || '%'
            )

        AND (
                NULLIF(TRIM(P_BOOKING_DATE),'') IS NULL
                OR TO_CHAR(B.BOOKING_DATE,'DD-MON-YYYY')
                   LIKE '%' || UPPER(TRIM(P_BOOKING_DATE)) || '%'
            )

        ORDER BY B.BOOKING_ID
    )
    LOOP

        DISPLAY_TABLE_ROW(
            R.BOOKING_ID,
            R.CLASS_ID,
            R.MEMBER_ID,
            R.MEMBER_NAME,
            R.BOOKING_DATE,
            R.STATUS
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        '+------------+------------+------------+----------------------------------+--------------+--------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        'TOTAL RECORDS: ' || V_COUNT
    );

EXCEPTION
    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            '        SEARCH BOOKINGS FAILED'
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            'ERROR: ' ||
            CASE
                WHEN SQLCODE BETWEEN -20099 AND -20000
                THEN SUBSTR(SQLERRM,INSTR(SQLERRM,':')+2)
                ELSE 'UNABLE TO SEARCH BOOKINGS. PLEASE CHECK THE INPUTS.'
            END
        );

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

        DISPLAY_AVAILABLE_DETAILS;

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );

END SEARCH_BOOKINGS_GM;

PROCEDURE SEARCH_PAYMENTS_GM
(
    P_PAYMENT_ID   IN VARCHAR2,
    P_MEMBER_ID    IN VARCHAR2,
    P_FIRST_NAME   IN VARCHAR2,
    P_LAST_NAME    IN VARCHAR2,
    P_MEMBER_NAME  IN VARCHAR2,
    P_PLAN_ID      IN VARCHAR2,
    P_PAYMENT_DATE IN VARCHAR2,
    P_AMOUNT_PAID  IN VARCHAR2,
    P_PAYMENT_MODE IN VARCHAR2,
    P_STATUS       IN VARCHAR2
)
AS
    V_COUNT       NUMBER := 0;
    V_PAYMENT_ID  NUMBER;
    V_MEMBER_ID   NUMBER;
    V_PLAN_ID     NUMBER;
    V_AMOUNT      NUMBER;
    V_STATUS      VARCHAR2(20);

    PROCEDURE DISPLAY_PAYMENT_HEADER
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
        '+------------+------------+----------------+----------------+----------+--------------+----------------+----------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '| PAYMENT_ID | MEMBER_ID  | FIRST_NAME     | LAST_NAME      | PLAN_ID  | PAYMENT_DATE | AMOUNT_PAID    | PAYMENT_MODE   | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+------------+----------------+----------------+----------+--------------+----------------+----------------+------------+'
        );
    END DISPLAY_PAYMENT_HEADER;

    PROCEDURE DISPLAY_PAYMENT_ROW
    (
        P_PAYMENT_ID   NUMBER,
        P_MEMBER_ID    NUMBER,
        P_FIRST_NAME   VARCHAR2,
        P_LAST_NAME    VARCHAR2,
        P_PLAN_ID      NUMBER,
        P_PAYMENT_DATE DATE,
        P_AMOUNT       NUMBER,
        P_MODE         VARCHAR2,
        P_STATUS       VARCHAR2
    )
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            '| '||LPAD(TO_CHAR(P_PAYMENT_ID),10)||' | '||
            LPAD(TO_CHAR(P_MEMBER_ID),10)||' | '||
            RPAD(SUBSTR(NVL(P_FIRST_NAME,'N/A'),1,14),14)||' | '||
            RPAD(SUBSTR(NVL(P_LAST_NAME,'N/A'),1,14),14)||' | '||
            LPAD(TO_CHAR(P_PLAN_ID),8)||' | '||
            RPAD(TO_CHAR(P_PAYMENT_DATE,'DD-MON-YYYY'),12)||' | '||
            LPAD(TO_CHAR(P_AMOUNT,'FM99999990.00'),14)||' | '||
            RPAD(SUBSTR(P_MODE,1,14),14)||' | '||
            RPAD(P_STATUS,10)||' |'
        );
    END DISPLAY_PAYMENT_ROW;

    PROCEDURE DISPLAY_AVAILABLE_DETAILS
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');

        DISPLAY_PAYMENT_HEADER;

        V_COUNT := 0;

        FOR R IN
        (
            SELECT
                P.PAYMENT_ID,
                P.MEMBER_ID,
                M.FIRST_NAME,
                M.LAST_NAME,
                P.PLAN_ID,
                P.PAYMENT_DATE,
                P.AMOUNT_PAID,
                P.PAYMENT_MODE,
                P.STATUS
            FROM PAYMENTS_GM P
            LEFT JOIN MEMBERS_GM M
                ON P.MEMBER_ID = M.MEMBER_ID
            WHERE
                (V_STATUS IS NULL OR UPPER(TRIM(P.STATUS)) = V_STATUS)
            ORDER BY P.PAYMENT_ID
        )
        LOOP
            V_COUNT := V_COUNT + 1;

            DISPLAY_PAYMENT_ROW(
                R.PAYMENT_ID,
                R.MEMBER_ID,
                R.FIRST_NAME,
                R.LAST_NAME,
                R.PLAN_ID,
                R.PAYMENT_DATE,
                R.AMOUNT_PAID,
                R.PAYMENT_MODE,
                R.STATUS
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+------------+----------------+----------------+----------+--------------+----------------+----------------+------------+'
        );

        IF V_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO AVAILABLE DETAILS FOUND.');
        END IF;

        DBMS_OUTPUT.PUT_LINE('TOTAL AVAILABLE RECORDS: '||V_COUNT);
    END DISPLAY_AVAILABLE_DETAILS;

BEGIN

    ------------------------------------------------------------
    -- STATUS FILTERING
    ------------------------------------------------------------

    IF NULLIF(TRIM(P_STATUS),'') IS NOT NULL THEN

        V_STATUS := UPPER(TRIM(P_STATUS));

    ELSIF NULLIF(TRIM(P_PAYMENT_ID),'') IS NULL
      AND NULLIF(TRIM(P_MEMBER_ID),'') IS NULL
      AND NULLIF(TRIM(P_FIRST_NAME),'') IS NULL
      AND NULLIF(TRIM(P_LAST_NAME),'') IS NULL
      AND NULLIF(TRIM(P_MEMBER_NAME),'') IS NULL
      AND NULLIF(TRIM(P_PLAN_ID),'') IS NULL
      AND NULLIF(TRIM(P_PAYMENT_DATE),'') IS NULL
      AND NULLIF(TRIM(P_AMOUNT_PAID),'') IS NULL
      AND NULLIF(TRIM(P_PAYMENT_MODE),'') IS NULL THEN

        V_STATUS := 'SUCCESS';

    ELSE
        V_STATUS := NULL;
    END IF;

    ------------------------------------------------------------
    -- PAYMENT ID VALIDATION
    ------------------------------------------------------------

    IF NULLIF(TRIM(P_PAYMENT_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_PAYMENT_ID),'^[0-9]+$') THEN
            RAISE_APPLICATION_ERROR(
                -20051,
                'INVALID PAYMENT ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_PAYMENT_ID := TO_NUMBER(P_PAYMENT_ID);

        IF V_PAYMENT_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20052,
                'PAYMENT ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    ------------------------------------------------------------
    -- MEMBER ID VALIDATION
    ------------------------------------------------------------

    IF NULLIF(TRIM(P_MEMBER_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_MEMBER_ID),'^[0-9]+$') THEN
            RAISE_APPLICATION_ERROR(
                -20053,
                'INVALID MEMBER ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_MEMBER_ID := TO_NUMBER(P_MEMBER_ID);

        IF V_MEMBER_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20054,
                'MEMBER ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    ------------------------------------------------------------
    -- PLAN ID VALIDATION
    ------------------------------------------------------------

    IF NULLIF(TRIM(P_PLAN_ID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_PLAN_ID),'^[0-9]+$') THEN
            RAISE_APPLICATION_ERROR(
                -20055,
                'INVALID PLAN ID. ENTER WHOLE NUMBERS ONLY.'
            );
        END IF;

        V_PLAN_ID := TO_NUMBER(P_PLAN_ID);

        IF V_PLAN_ID <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20056,
                'PLAN ID MUST BE POSITIVE.'
            );
        END IF;

    END IF;

    ------------------------------------------------------------
    -- PAYMENT AMOUNT VALIDATION
    ------------------------------------------------------------

    IF NULLIF(TRIM(P_AMOUNT_PAID),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_AMOUNT_PAID),
            '^[0-9]+(\.[0-9]{1,2})?$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20057,
                'INVALID PAYMENT AMOUNT. ENTER A VALID AMOUNT.'
            );
        END IF;

        V_AMOUNT := TO_NUMBER(P_AMOUNT_PAID);

        IF V_AMOUNT < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20058,
                'PAYMENT AMOUNT CANNOT BE NEGATIVE.'
            );
        END IF;

    END IF;

    ------------------------------------------------------------
    -- PAYMENT DATE VALIDATION
    ------------------------------------------------------------

    IF NULLIF(TRIM(P_PAYMENT_DATE),'') IS NOT NULL THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_PAYMENT_DATE),
            '^[0-9]{2}-[A-Za-z]{3}-[0-9]{4}$'
        ) THEN
            RAISE_APPLICATION_ERROR(
                -20059,
                'INVALID PAYMENT DATE. USE DD-MON-YYYY.'
            );
        END IF;

    END IF;

    ------------------------------------------------------------
    -- COUNT MATCHING PAYMENTS
    ------------------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM PAYMENTS_GM P
    LEFT JOIN MEMBERS_GM M
        ON P.MEMBER_ID = M.MEMBER_ID
    WHERE
        (V_STATUS IS NULL OR UPPER(TRIM(P.STATUS)) = V_STATUS)

      AND (NULLIF(TRIM(P_PAYMENT_ID),'') IS NULL
           OR TO_CHAR(P.PAYMENT_ID) LIKE '%'||TRIM(P_PAYMENT_ID)||'%')

      AND (NULLIF(TRIM(P_MEMBER_ID),'') IS NULL
           OR TO_CHAR(P.MEMBER_ID) LIKE '%'||TRIM(P_MEMBER_ID)||'%')

      AND (NULLIF(TRIM(P_FIRST_NAME),'') IS NULL
           OR UPPER(M.FIRST_NAME) LIKE '%'||UPPER(TRIM(P_FIRST_NAME))||'%')

      AND (NULLIF(TRIM(P_LAST_NAME),'') IS NULL
           OR UPPER(M.LAST_NAME) LIKE '%'||UPPER(TRIM(P_LAST_NAME))||'%')

      AND (NULLIF(TRIM(P_MEMBER_NAME),'') IS NULL
           OR UPPER(
                NVL(M.FIRST_NAME,'')||' '||NVL(M.LAST_NAME,'')
              ) LIKE '%'||UPPER(TRIM(P_MEMBER_NAME))||'%'
           OR UPPER(NVL(M.FIRST_NAME,'')) LIKE '%'||UPPER(TRIM(P_MEMBER_NAME))||'%'
           OR UPPER(NVL(M.LAST_NAME,'')) LIKE '%'||UPPER(TRIM(P_MEMBER_NAME))||'%')

      AND (NULLIF(TRIM(P_PLAN_ID),'') IS NULL
           OR TO_CHAR(P.PLAN_ID) LIKE '%'||TRIM(P_PLAN_ID)||'%')

      AND (NULLIF(TRIM(P_PAYMENT_DATE),'') IS NULL
           OR TO_CHAR(P.PAYMENT_DATE,'DD-MON-YYYY')
              LIKE '%'||UPPER(TRIM(P_PAYMENT_DATE))||'%')

      AND (NULLIF(TRIM(P_AMOUNT_PAID),'') IS NULL
           OR TO_CHAR(P.AMOUNT_PAID,'FM99999990.00')
              LIKE '%'||TRIM(P_AMOUNT_PAID)||'%')

      AND (NULLIF(TRIM(P_PAYMENT_MODE),'') IS NULL
           OR UPPER(P.PAYMENT_MODE) LIKE '%'||UPPER(TRIM(P_PAYMENT_MODE))||'%');

    ------------------------------------------------------------
    -- NO MATCHING RECORDS
    ------------------------------------------------------------

    IF V_COUNT = 0 THEN

        DBMS_OUTPUT.PUT_LINE('NO MATCHING PAYMENTS FOUND.');

        DISPLAY_AVAILABLE_DETAILS;

        RETURN;

    END IF;

    ------------------------------------------------------------
    -- DISPLAY MATCHING PAYMENTS
    ------------------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('MATCHING PAYMENTS:');

    DISPLAY_PAYMENT_HEADER;

    FOR R IN
    (
        SELECT
            P.PAYMENT_ID,
            P.MEMBER_ID,
            M.FIRST_NAME,
            M.LAST_NAME,
            P.PLAN_ID,
            P.PAYMENT_DATE,
            P.AMOUNT_PAID,
            P.PAYMENT_MODE,
            P.STATUS
        FROM PAYMENTS_GM P
        LEFT JOIN MEMBERS_GM M
            ON P.MEMBER_ID = M.MEMBER_ID
        WHERE
            (V_STATUS IS NULL OR UPPER(TRIM(P.STATUS)) = V_STATUS)

          AND (NULLIF(TRIM(P_PAYMENT_ID),'') IS NULL
               OR TO_CHAR(P.PAYMENT_ID) LIKE '%'||TRIM(P_PAYMENT_ID)||'%')

          AND (NULLIF(TRIM(P_MEMBER_ID),'') IS NULL
               OR TO_CHAR(P.MEMBER_ID) LIKE '%'||TRIM(P_MEMBER_ID)||'%')

          AND (NULLIF(TRIM(P_FIRST_NAME),'') IS NULL
               OR UPPER(M.FIRST_NAME) LIKE '%'||UPPER(TRIM(P_FIRST_NAME))||'%')

          AND (NULLIF(TRIM(P_LAST_NAME),'') IS NULL
               OR UPPER(M.LAST_NAME) LIKE '%'||UPPER(TRIM(P_LAST_NAME))||'%')

          AND (NULLIF(TRIM(P_MEMBER_NAME),'') IS NULL
               OR UPPER(
                    NVL(M.FIRST_NAME,'')||' '||NVL(M.LAST_NAME,'')
                  ) LIKE '%'||UPPER(TRIM(P_MEMBER_NAME))||'%'
               OR UPPER(NVL(M.FIRST_NAME,'')) LIKE '%'||UPPER(TRIM(P_MEMBER_NAME))||'%'
               OR UPPER(NVL(M.LAST_NAME,'')) LIKE '%'||UPPER(TRIM(P_MEMBER_NAME))||'%')

          AND (NULLIF(TRIM(P_PLAN_ID),'') IS NULL
               OR TO_CHAR(P.PLAN_ID) LIKE '%'||TRIM(P_PLAN_ID)||'%')

          AND (NULLIF(TRIM(P_PAYMENT_DATE),'') IS NULL
               OR TO_CHAR(P.PAYMENT_DATE,'DD-MON-YYYY')
                  LIKE '%'||UPPER(TRIM(P_PAYMENT_DATE))||'%')

          AND (NULLIF(TRIM(P_AMOUNT_PAID),'') IS NULL
               OR TO_CHAR(P.AMOUNT_PAID,'FM99999990.00')
                  LIKE '%'||TRIM(P_AMOUNT_PAID)||'%')

          AND (NULLIF(TRIM(P_PAYMENT_MODE),'') IS NULL
               OR UPPER(P.PAYMENT_MODE) LIKE '%'||UPPER(TRIM(P_PAYMENT_MODE))||'%')

        ORDER BY P.PAYMENT_ID
    )
    LOOP

        DISPLAY_PAYMENT_ROW(
            R.PAYMENT_ID,
            R.MEMBER_ID,
            R.FIRST_NAME,
            R.LAST_NAME,
            R.PLAN_ID,
            R.PAYMENT_DATE,
            R.AMOUNT_PAID,
            R.PAYMENT_MODE,
            R.STATUS
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
    '+------------+------------+----------------+----------------+----------+--------------+----------------+----------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE('TOTAL RECORDS: '||V_COUNT);

EXCEPTION

    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('        SEARCH PAYMENTS FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');

        DBMS_OUTPUT.PUT_LINE(
            'ERROR: '||
            CASE
                WHEN SQLCODE BETWEEN -20099 AND -20000
                THEN SUBSTR(SQLERRM,INSTR(SQLERRM,':')+2)
                ELSE 'UNABLE TO SEARCH PAYMENTS. PLEASE CHECK THE INPUTS.'
            END
        );

        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_DETAILS;

        DBMS_OUTPUT.PUT_LINE('========================================');

END;

PROCEDURE DISPLAY_MEMBERSHIP_PLANS
AS
    V_COUNT NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERSHIP_PLANS_GM;

    DBMS_OUTPUT.PUT_LINE('==========================================================================');
    DBMS_OUTPUT.PUT_LINE('                         MEMBERSHIP PLANS DETAILS');
    DBMS_OUTPUT.PUT_LINE('==========================================================================');

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------------+------------------+--------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| PLAN_ID    | PLAN_NAME            | DURATION_MONTHS  | PRICE (RS)   | STATUS     |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------------+------------------+--------------+------------+'
    );

    IF V_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('                         NO RECORDS FOUND.');
    ELSE
        FOR R IN (
            SELECT PLAN_ID,
                   PLAN_NAME,
                   DURATION_MONTHS,
                   PRICE,
                   STATUS
            FROM MEMBERSHIP_PLANS_GM
            ORDER BY PLAN_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.PLAN_ID), 10) ||
                ' | ' || RPAD(SUBSTR(R.PLAN_NAME, 1, 20), 20) ||
                ' | ' || RPAD(TO_CHAR(R.DURATION_MONTHS), 16) ||
                ' | ' || LPAD(REGEXP_REPLACE(TRIM(R.PRICE), 'RS$', '', 1, 0, 'i'), 12, ' ') ||
                ' | ' || RPAD(R.STATUS, 10) || ' |'
            );
        END LOOP;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        '+------------+----------------------+------------------+--------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE('TOTAL RECORDS: ' || V_COUNT);
    DBMS_OUTPUT.PUT_LINE('==========================================================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('==========================================================================');
        DBMS_OUTPUT.PUT_LINE('DISPLAY MEMBERSHIP PLANS FAILED.');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        DBMS_OUTPUT.PUT_LINE('==========================================================================');
END;

PROCEDURE DISPLAY_MEMBERS_GM
AS
    V_COUNT NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERS_GM;

    DBMS_OUTPUT.PUT_LINE('========================================================================================================================================================================');
    DBMS_OUTPUT.PUT_LINE('                                                               MEMBERS DETAILS');
    DBMS_OUTPUT.PUT_LINE('========================================================================================================================================================================');

    DBMS_OUTPUT.PUT_LINE(
        '+------------+--------------+--------------+--------------------+------------------------------------------+-----------+--------------+--------------+-------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| MEMBER_ID  | FIRST_NAME   | LAST_NAME    | PHONE              | EMAIL                                    | PLAN_ID   | START_DATE   | END_DATE     | STATUS      |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+------------+--------------+--------------+--------------------+------------------------------------------+-----------+--------------+--------------+-------------+'
    );

    IF V_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('                                                    NO RECORDS FOUND.');
    ELSE
        FOR R IN (
            SELECT MEMBER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   PHONE,
                   EMAIL,
                   PLAN_ID,
                   MEMBERSHIP_START_DATE,
                   MEMBERSHIP_END_DATE,
                   STATUS
            FROM MEMBERS_GM
            ORDER BY MEMBER_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.MEMBER_ID), 10) ||
                ' | ' || RPAD(R.FIRST_NAME, 12) ||
                ' | ' || RPAD(R.LAST_NAME, 12) ||
                ' | ' || RPAD(R.PHONE, 18) ||
                ' | ' || RPAD(SUBSTR(R.EMAIL, 1, 40), 40) ||
                ' | ' || RPAD(TO_CHAR(R.PLAN_ID), 9) ||
                ' | ' || RPAD(NVL(TO_CHAR(R.MEMBERSHIP_START_DATE, 'DD-MON-YYYY'), 'NULL'), 12) ||
                ' | ' || RPAD(NVL(TO_CHAR(R.MEMBERSHIP_END_DATE, 'DD-MON-YYYY'), 'NULL'), 12) ||
                ' | ' || RPAD(R.STATUS, 11) || ' |'
            );
        END LOOP;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        '+------------+--------------+--------------+--------------------+------------------------------------------+-----------+--------------+--------------+-------------+'
    );

    DBMS_OUTPUT.PUT_LINE('TOTAL RECORDS: ' || V_COUNT);
    DBMS_OUTPUT.PUT_LINE('========================================================================================================================================================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('DISPLAY MEMBERS FAILED.');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
END;

PROCEDURE DISPLAY_TRAINERS_GM
AS
    V_COUNT NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM TRAINERS_GM;

    DBMS_OUTPUT.PUT_LINE('==============================================================================================================');
    DBMS_OUTPUT.PUT_LINE('                                             TRAINERS DETAILS');
    DBMS_OUTPUT.PUT_LINE('==============================================================================================================');

    DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+---------------------------+----------------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| TRAINER_ID | FIRST_NAME      | LAST_NAME       | SPECIALIZATION            | PHONE                | STATUS     |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+---------------------------+----------------------+------------+'
    );

    IF V_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('                                             NO RECORDS FOUND.');
    ELSE
        FOR R IN (
            SELECT TRAINER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   SPECIALIZATION,
                   PHONE,
                   STATUS
            FROM TRAINERS_GM
            ORDER BY TRAINER_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.TRAINER_ID), 10) ||
                ' | ' || RPAD(R.FIRST_NAME, 15) ||
                ' | ' || RPAD(R.LAST_NAME, 15) ||
                ' | ' || RPAD(R.SPECIALIZATION, 25) ||
                ' | ' || RPAD(R.PHONE, 20) ||
                ' | ' || RPAD(R.STATUS, 10) || ' |'
            );
        END LOOP;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+---------------------------+----------------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE('TOTAL RECORDS: ' || V_COUNT);
    DBMS_OUTPUT.PUT_LINE('==============================================================================================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('DISPLAY TRAINERS FAILED.');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
END;

PROCEDURE DISPLAY_CLASS_SCHEDULE_GM
AS
    V_COUNT NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM CLASS_SCHEDULE_GM;

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
        '                                                   CLASS SCHEDULE DETAILS'
    );

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+-----------+------------------+-------------+--------------------------+---------------+-------------+-------------+----------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| CLASS_ID  | CLASS_NAME       | TRAINER_ID  | TRAINER FULL NAME        | CLASS_DATE    | START_TIME  | END_TIME    | CAPACITY | STATUS     |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+-----------+------------------+-------------+--------------------------+---------------+-------------+-------------+----------+------------+'
    );

    IF V_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            '                                                   NO RECORDS FOUND.'
        );
    ELSE
        FOR R IN
        (
            SELECT C.CLASS_ID,
                   C.CLASS_NAME,
                   C.TRAINER_ID,
                   TRIM(
                       NVL(T.FIRST_NAME, '') || ' ' ||
                       NVL(T.LAST_NAME, '')
                   ) AS TRAINER_FULL_NAME,
                   C.CLASS_DATE,
                   C.START_TIME,
                   C.END_TIME,
                   C.CAPACITY,
                   C.STATUS
            FROM CLASS_SCHEDULE_GM C
            LEFT JOIN TRAINERS_GM T
                ON C.TRAINER_ID = T.TRAINER_ID
            ORDER BY C.CLASS_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.CLASS_ID), 9) ||
                ' | ' || RPAD(SUBSTR(R.CLASS_NAME, 1, 16), 16) ||
                ' | ' || RPAD(TO_CHAR(R.TRAINER_ID), 11) ||
                ' | ' || RPAD(SUBSTR(NVL(R.TRAINER_FULL_NAME, 'N/A'), 1, 24), 24) ||
                ' | ' || RPAD(TO_CHAR(R.CLASS_DATE, 'DD-MON-YYYY'), 13) ||
                ' | ' || RPAD(R.START_TIME, 11) ||
                ' | ' || RPAD(R.END_TIME, 11) ||
                ' | ' || LPAD(TO_CHAR(R.CAPACITY), 8) ||
                ' | ' || RPAD(R.STATUS, 10) || ' |'
            );
        END LOOP;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        '+-----------+------------------+-------------+--------------------------+---------------+-------------+-------------+----------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE('TOTAL RECORDS: ' || V_COUNT);

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================================================================'
    );

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('DISPLAY CLASS SCHEDULES FAILED.');
        DBMS_OUTPUT.PUT_LINE(
            'ERROR: ' || REGEXP_REPLACE(SQLERRM, '^ORA-[0-9]+: *', '')
        );
END;

PROCEDURE DISPLAY_BOOKINGS_GM
AS
    V_COUNT NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM BOOKINGS_GM;

    DBMS_OUTPUT.PUT_LINE('================================================================================================================================================================================================');
    DBMS_OUTPUT.PUT_LINE('                                                                  BOOKINGS DETAILS');
    DBMS_OUTPUT.PUT_LINE('================================================================================================================================================================================================');

    DBMS_OUTPUT.PUT_LINE(
        '+---------------+-------------+----------------------+----------------------+--------------+------------------+------------------+---------------+--------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| BOOKING_ID    | CLASS_ID    | CLASS_NAME           | TRAINER_NAME         | MEMBER_ID    | FIRST_NAME       | LAST_NAME        | BOOKING_DATE  | STATUS       |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+---------------+-------------+----------------------+----------------------+--------------+------------------+------------------+---------------+--------------+'
    );

    IF V_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('                                                       NO RECORDS FOUND.');
    ELSE
        FOR R IN (
            SELECT
                B.BOOKING_ID,
                B.CLASS_ID,
                C.CLASS_NAME,
                T.FIRST_NAME || ' ' || T.LAST_NAME AS TRAINER_NAME,
                B.MEMBER_ID,
                M.FIRST_NAME,
                M.LAST_NAME,
                TO_CHAR(B.BOOKING_DATE, 'DD-MON-YYYY') AS BOOKING_DATE,
                UPPER(TRIM(B.STATUS)) AS STATUS
            FROM BOOKINGS_GM B
            LEFT JOIN CLASS_SCHEDULE_GM C
                ON B.CLASS_ID = C.CLASS_ID
            LEFT JOIN TRAINERS_GM T
                ON C.TRAINER_ID = T.TRAINER_ID
            LEFT JOIN MEMBERS_GM M
                ON B.MEMBER_ID = M.MEMBER_ID
            ORDER BY B.BOOKING_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.BOOKING_ID), 13) ||
                ' | ' || RPAD(TO_CHAR(R.CLASS_ID), 11) ||
                ' | ' || RPAD(NVL(SUBSTR(R.CLASS_NAME,1,20), 'N/A'), 20) ||
                ' | ' || RPAD(NVL(SUBSTR(TRIM(R.TRAINER_NAME),1,20), 'N/A'), 20) ||
                ' | ' || RPAD(TO_CHAR(R.MEMBER_ID), 12) ||
                ' | ' || RPAD(NVL(R.FIRST_NAME, 'N/A'), 16) ||
                ' | ' || RPAD(NVL(R.LAST_NAME, 'N/A'), 16) ||
                ' | ' || RPAD(R.BOOKING_DATE, 13) ||
                ' | ' || RPAD(R.STATUS, 12) || ' |'
            );
        END LOOP;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        '+---------------+-------------+----------------------+----------------------+--------------+------------------+------------------+---------------+--------------+'
    );

    DBMS_OUTPUT.PUT_LINE('TOTAL RECORDS: ' || V_COUNT);
    DBMS_OUTPUT.PUT_LINE('================================================================================================================================================================================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('================================================================================================================================================================================================');
        DBMS_OUTPUT.PUT_LINE('DISPLAY BOOKINGS FAILED.');
        DBMS_OUTPUT.PUT_LINE('ERROR: UNABLE TO DISPLAY BOOKING DETAILS.');
        DBMS_OUTPUT.PUT_LINE('================================================================================================================================================================================================');
END;

PROCEDURE DISPLAY_PAYMENTS_GM
AS
    V_COUNT NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM PAYMENTS_GM;

    DBMS_OUTPUT.PUT_LINE('======================================================================================================================');
    DBMS_OUTPUT.PUT_LINE('                                                   PAYMENTS DETAILS');
    DBMS_OUTPUT.PUT_LINE('======================================================================================================================');

    DBMS_OUTPUT.PUT_LINE(
        '+------------+------------+---------------------------+------------+---------------+------------------+-----------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE(
        '| PAYMENT_ID | MEMBER_ID  | MEMBER_NAME               | PLAN_ID    | PAYMENT_DATE  | AMOUNT_PAID (RS) | PAYMENT_MODE    | STATUS     |'
    );

    DBMS_OUTPUT.PUT_LINE(
        '+------------+------------+---------------------------+------------+---------------+------------------+-----------------+------------+'
    );

    IF V_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('                                      NO RECORDS FOUND.');
    ELSE
        FOR R IN (
            SELECT P.PAYMENT_ID,
                   P.MEMBER_ID,
                   TRIM(M.FIRST_NAME || ' ' || M.LAST_NAME) AS MEMBER_NAME,
                   P.PLAN_ID,
                   P.PAYMENT_DATE,
                   P.AMOUNT_PAID,
                   P.PAYMENT_MODE,
                   P.STATUS
            FROM PAYMENTS_GM P
            LEFT JOIN MEMBERS_GM M
                ON P.MEMBER_ID = M.MEMBER_ID
            ORDER BY P.PAYMENT_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.PAYMENT_ID), 10) ||
                ' | ' || RPAD(TO_CHAR(R.MEMBER_ID), 10) ||
                ' | ' || RPAD(NVL(SUBSTR(R.MEMBER_NAME,1,25),'N/A'),25) ||
                ' | ' || RPAD(TO_CHAR(R.PLAN_ID),10) ||
                ' | ' || RPAD(TO_CHAR(R.PAYMENT_DATE, 'DD-MON-YYYY'),13) ||
                ' | ' || LPAD(TO_CHAR(R.AMOUNT_PAID, 'FM999999990.00'),16) ||
                ' | ' || RPAD(R.PAYMENT_MODE,15) ||
                ' | ' || RPAD(R.STATUS,10) || ' |'
            );
        END LOOP;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        '+------------+------------+---------------------------+------------+---------------+------------------+-----------------+------------+'
    );

    DBMS_OUTPUT.PUT_LINE('TOTAL RECORDS: ' || V_COUNT);
    DBMS_OUTPUT.PUT_LINE('======================================================================================================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('DISPLAY PAYMENTS FAILED.');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
END;

PROCEDURE INSERT_MEMBER_GM
(
    P_FIRST_NAME            IN VARCHAR2,
    P_LAST_NAME             IN VARCHAR2,
    P_PHONE                 IN VARCHAR2,
    P_EMAIL                 IN VARCHAR2,
    P_PLAN_ID               IN VARCHAR2,
    P_MEMBERSHIP_START_DATE IN DATE,
    P_PAYMENT_MODE          IN VARCHAR2
)
AS
    V_FIRST_NAME       VARCHAR2(100);
    V_LAST_NAME        VARCHAR2(100);
    V_PHONE            VARCHAR2(20);
    V_EMAIL            VARCHAR2(150);
    V_PLAN_ID          NUMBER;
    V_PAYMENT_MODE     VARCHAR2(10);
    V_DURATION_MONTHS  NUMBER;
    V_PLAN_NAME        VARCHAR2(100);
    V_PLAN_PRICE       VARCHAR2(30);
    V_MEMBER_ID        NUMBER;
    V_END_DATE         DATE;
    V_MISSING_FIELDS   VARCHAR2(1000) := NULL;
    V_ERROR_MESSAGE    VARCHAR2(2000);
    V_COUNT            NUMBER;

    --------------------------------------------------
    -- DISPLAY AVAILABLE MEMBER DETAILS
    --------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_MEMBERS
    AS
        V_AVAILABLE_COUNT NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE MEMBER DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+---------------------------+----------+--------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '| MEMBER_ID  | FIRST_NAME      | LAST_NAME       | PHONE        | EMAIL                     | PLAN_ID  | START_DATE   | END_DATE     | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+---------------------------+----------+--------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT MEMBER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   PHONE,
                   EMAIL,
                   PLAN_ID,
                   MEMBERSHIP_START_DATE,
                   MEMBERSHIP_END_DATE,
                   STATUS
            FROM MEMBERS_GM
            ORDER BY MEMBER_ID
        )
        LOOP
            V_AVAILABLE_COUNT := V_AVAILABLE_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| '||LPAD(TO_CHAR(R.MEMBER_ID),10)||' | '||
                RPAD(SUBSTR(NVL(R.FIRST_NAME,' '),1,15),15)||' | '||
                RPAD(SUBSTR(NVL(R.LAST_NAME,' '),1,15),15)||' | '||
                RPAD(SUBSTR(NVL(R.PHONE,' '),1,12),12)||' | '||
                RPAD(SUBSTR(NVL(R.EMAIL,' '),1,25),25)||' | '||
                LPAD(NVL(TO_CHAR(R.PLAN_ID),' '),8)||' | '||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_START_DATE,'DD-MON-YYYY'),' '),12)||' | '||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_END_DATE,'DD-MON-YYYY'),' '),12)||' | '||
                RPAD(NVL(R.STATUS,' '),10)||' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+---------------------------+----------+--------------+--------------+------------+'
        );

        IF V_AVAILABLE_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO MEMBER DETAILS AVAILABLE.');
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE MEMBERS: '||V_AVAILABLE_COUNT
        );

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE(
                'UNABLE TO DISPLAY AVAILABLE MEMBER DETAILS.'
            );
    END DISPLAY_AVAILABLE_MEMBERS;


    --------------------------------------------------
    -- DISPLAY ERROR MESSAGE
    --------------------------------------------------

    PROCEDURE DISPLAY_ERROR
    (
        P_MESSAGE IN VARCHAR2,
        P_SHOW_DETAILS IN BOOLEAN DEFAULT TRUE
    )
    AS
    BEGIN
        GFMS_PAYMENT_CONTEXT_GM.G_PAYMENT_MODE := NULL;

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       MEMBER REGISTRATION FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || P_MESSAGE);
        DBMS_OUTPUT.PUT_LINE('========================================');

        IF P_SHOW_DETAILS THEN
            DISPLAY_AVAILABLE_MEMBERS;

            DBMS_OUTPUT.PUT_LINE('========================================');
        END IF;
    END DISPLAY_ERROR;


BEGIN
    GFMS_PAYMENT_CONTEXT_GM.G_PAYMENT_MODE := NULL;

    --------------------------------------------------
    -- 1. CHECK REQUIRED FIELDS
    --------------------------------------------------

    IF TRIM(P_FIRST_NAME) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'FIRST NAME, ';
    END IF;

    IF TRIM(P_LAST_NAME) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'LAST NAME, ';
    END IF;

    IF TRIM(P_PHONE) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'PHONE NUMBER, ';
    END IF;

    IF TRIM(P_EMAIL) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'EMAIL ADDRESS, ';
    END IF;

    IF TRIM(P_PLAN_ID) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'PLAN ID, ';
    END IF;

    IF P_MEMBERSHIP_START_DATE IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'MEMBERSHIP START DATE, ';
    END IF;

    IF TRIM(P_PAYMENT_MODE) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'PAYMENT MODE, ';
    END IF;

    IF V_MISSING_FIELDS IS NOT NULL THEN

        V_MISSING_FIELDS :=
            SUBSTR(
                V_MISSING_FIELDS,
                1,
                LENGTH(V_MISSING_FIELDS) - 2
            );

        DISPLAY_ERROR(
            'THE FOLLOWING REQUIRED FIELDS ARE MISSING:' ||
            CHR(10) || V_MISSING_FIELDS ||
            '. PLEASE FILL ALL THE DETAILS.',
            FALSE
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 2. VALIDATE AND STANDARDIZE FIRST NAME
    --------------------------------------------------

    V_FIRST_NAME := TRIM(P_FIRST_NAME);

    IF NOT REGEXP_LIKE(V_FIRST_NAME, '^[A-Za-z ]+$') THEN

        DISPLAY_ERROR(
            'INVALID FIRST NAME.' ||
            CHR(10) ||
            'PLEASE ENTER A NAME CONTAINING ONLY LETTERS AND SPACES.' ||
            CHR(10) ||
            'EXAMPLE: RAHUL',
            FALSE
        );

        RETURN;
    END IF;

    V_FIRST_NAME := INITCAP(LOWER(TRIM(V_FIRST_NAME)));


    --------------------------------------------------
    -- 3. VALIDATE AND STANDARDIZE LAST NAME
    --------------------------------------------------

    V_LAST_NAME := TRIM(P_LAST_NAME);

    IF NOT REGEXP_LIKE(V_LAST_NAME, '^[A-Za-z ]+$') THEN

        DISPLAY_ERROR(
            'INVALID LAST NAME.' ||
            CHR(10) ||
            'PLEASE ENTER A NAME CONTAINING ONLY LETTERS AND SPACES.' ||
            CHR(10) ||
            'EXAMPLE: KUMAR',
            FALSE
        );

        RETURN;
    END IF;

    V_LAST_NAME := INITCAP(LOWER(TRIM(V_LAST_NAME)));


    --------------------------------------------------
    -- 4. VALIDATE AND STANDARDIZE PHONE NUMBER
    --------------------------------------------------

    V_PHONE := TRIM(P_PHONE);

    V_PHONE := REGEXP_REPLACE(V_PHONE, '[[:space:]]', '');

    IF SUBSTR(V_PHONE, 1, 3) = '+91' THEN
        V_PHONE := SUBSTR(V_PHONE, 4);
    END IF;

    IF NOT REGEXP_LIKE(V_PHONE, '^[6-9][0-9]{9}$') THEN

        DISPLAY_ERROR(
            'INVALID PHONE NUMBER.' ||
            CHR(10) ||
            'PLEASE ENTER A VALID 10-DIGIT INDIAN MOBILE NUMBER.' ||
            CHR(10) ||
            'THE NUMBER MUST START WITH 6, 7, 8 OR 9.' ||
            CHR(10) ||
            'EXAMPLE: 9876543210 OR +919876543210',
            FALSE
        );

        RETURN;
    END IF;

    V_PHONE := '+91 ' || V_PHONE;


    --------------------------------------------------
    -- 5. VALIDATE AND STANDARDIZE EMAIL ADDRESS
    --------------------------------------------------

    V_EMAIL := TRIM(P_EMAIL);

    IF NOT REGEXP_LIKE(
        V_EMAIL,
        '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
    ) THEN

        DISPLAY_ERROR(
            'INVALID EMAIL ADDRESS.' ||
            CHR(10) ||
            'PLEASE ENTER A VALID EMAIL ADDRESS.' ||
            CHR(10) ||
            'EXAMPLE: RAHUL@GMAIL.COM',
            FALSE
        );

        RETURN;
    END IF;

    V_EMAIL := LOWER(TRIM(V_EMAIL));


    --------------------------------------------------
    -- 6. VALIDATE PLAN ID
    --------------------------------------------------

    IF NOT REGEXP_LIKE(TRIM(P_PLAN_ID), '^[0-9]+$') THEN

        DISPLAY_ERROR(
            'INVALID PLAN ID.' ||
            CHR(10) ||
            'PLEASE ENTER WHOLE NUMBERS ONLY.' ||
            CHR(10) ||
            'EXAMPLE: 1',
            FALSE
        );

        RETURN;
    END IF;

    V_PLAN_ID := TO_NUMBER(TRIM(P_PLAN_ID));

    IF V_PLAN_ID <= 0 THEN

        DISPLAY_ERROR(
            'INVALID PLAN ID.' ||
            CHR(10) ||
            'PLAN ID MUST BE A POSITIVE NUMBER GREATER THAN ZERO.' ||
            CHR(10) ||
            'EXAMPLE: 1',
            FALSE
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 7. VALIDATE PAYMENT MODE
    --------------------------------------------------

    V_PAYMENT_MODE := INITCAP(LOWER(TRIM(P_PAYMENT_MODE)));

    IF V_PAYMENT_MODE NOT IN ('Cash', 'Card', 'Upi') THEN

        DISPLAY_ERROR(
            'INVALID PAYMENT MODE.' ||
            CHR(10) ||
            'PLEASE SELECT ONE OF THE AVAILABLE PAYMENT MODES:' ||
            CHR(10) ||
            'CASH, CARD OR UPI.' ||
            CHR(10) ||
            'EXAMPLE: UPI',
            FALSE
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 8. VALIDATE MEMBERSHIP START DATE
    -- ALLOW TODAY OR PREVIOUS TWO MONTHS
    --------------------------------------------------

    IF TRUNC(P_MEMBERSHIP_START_DATE) > TRUNC(SYSDATE) THEN

        DISPLAY_ERROR(
            'INVALID MEMBERSHIP START DATE.' ||
            CHR(10) ||
            'FUTURE REGISTRATION DATES ARE NOT ALLOWED.',
            FALSE
        );

        RETURN;

    ELSIF TRUNC(P_MEMBERSHIP_START_DATE) <
          ADD_MONTHS(TRUNC(SYSDATE), -2) THEN

        DISPLAY_ERROR(
            'INVALID MEMBERSHIP START DATE.' ||
            CHR(10) ||
            'REGISTRATION IS ALLOWED ONLY WITHIN THE LAST TWO MONTHS.',
            FALSE
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 9. CHECK DUPLICATE PHONE NUMBER
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERS_GM
    WHERE PHONE = V_PHONE;

    IF V_COUNT > 0 THEN

        DISPLAY_ERROR(
            'PHONE NUMBER ALREADY EXISTS.' ||
            CHR(10) ||
            'PHONE NUMBER: ' || V_PHONE ||
            CHR(10) ||
            'PLEASE ENTER A DIFFERENT PHONE NUMBER.'
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 10. CHECK DUPLICATE EMAIL ADDRESS
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERS_GM
    WHERE UPPER(EMAIL) = UPPER(V_EMAIL);

    IF V_COUNT > 0 THEN

        DISPLAY_ERROR(
            'EMAIL ADDRESS ALREADY EXISTS.' ||
            CHR(10) ||
            'EMAIL ADDRESS: ' || V_EMAIL ||
            CHR(10) ||
            'PLEASE ENTER A DIFFERENT EMAIL ADDRESS.'
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 11. CHECK MEMBERSHIP PLAN
    --------------------------------------------------

    BEGIN

        SELECT PLAN_NAME,
               DURATION_MONTHS,
               PRICE
        INTO V_PLAN_NAME,
             V_DURATION_MONTHS,
             V_PLAN_PRICE
        FROM MEMBERSHIP_PLANS_GM
        WHERE PLAN_ID = V_PLAN_ID
          AND UPPER(TRIM(STATUS)) = 'ACTIVE';

    EXCEPTION
        WHEN NO_DATA_FOUND THEN

            DISPLAY_ERROR(
                'INVALID OR INACTIVE MEMBERSHIP PLAN.' ||
                CHR(10) ||
                'THE ENTERED PLAN ID DOES NOT EXIST OR IS NOT ACTIVE.' ||
                CHR(10) ||
                'PLEASE ENTER A VALID ACTIVE PLAN ID.'
            );

            RETURN;
    END;


    --------------------------------------------------
    -- 12. VALIDATE PLAN DURATION
    --------------------------------------------------

    IF V_DURATION_MONTHS IS NULL OR V_DURATION_MONTHS <= 0 THEN

        DISPLAY_ERROR(
            'INVALID MEMBERSHIP PLAN DURATION.' ||
            CHR(10) ||
            'THE SELECTED PLAN MUST HAVE A VALID DURATION GREATER THAN ZERO.'
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 13. CALCULATE MEMBERSHIP END DATE
    --------------------------------------------------

    V_END_DATE := ADD_MONTHS(
        P_MEMBERSHIP_START_DATE,
        V_DURATION_MONTHS
    );


    --------------------------------------------------
    -- 14. GENERATE MEMBER ID
    --------------------------------------------------

    V_MEMBER_ID := MEMBER_ID_SEQ.NEXTVAL;


    --------------------------------------------------
    -- 15. SET PAYMENT MODE FOR TRIGGER
    --------------------------------------------------

    GFMS_PAYMENT_CONTEXT_GM.G_PAYMENT_MODE := V_PAYMENT_MODE;


    --------------------------------------------------
    -- 16. INSERT MEMBER WITH PENDING STATUS
    --------------------------------------------------

    INSERT INTO MEMBERS_GM
    (
        MEMBER_ID,
        FIRST_NAME,
        LAST_NAME,
        PHONE,
        EMAIL,
        PLAN_ID,
        MEMBERSHIP_START_DATE,
        MEMBERSHIP_END_DATE,
        STATUS
    )
    VALUES
    (
        V_MEMBER_ID,
        V_FIRST_NAME,
        V_LAST_NAME,
        V_PHONE,
        V_EMAIL,
        V_PLAN_ID,
        P_MEMBERSHIP_START_DATE,
        V_END_DATE,
        'Pending'
    );


    --------------------------------------------------
    -- 17. RESET PAYMENT MODE
    --------------------------------------------------

    GFMS_PAYMENT_CONTEXT_GM.G_PAYMENT_MODE := NULL;


    --------------------------------------------------
    -- 18. SUCCESS MESSAGE
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('       MEMBER REGISTRATION SUCCESSFUL');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('MEMBER ID             : ' || V_MEMBER_ID);
    DBMS_OUTPUT.PUT_LINE('FIRST NAME            : ' || V_FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('LAST NAME             : ' || V_LAST_NAME);
    DBMS_OUTPUT.PUT_LINE('PHONE NUMBER          : ' || V_PHONE);
    DBMS_OUTPUT.PUT_LINE('EMAIL ADDRESS         : ' || V_EMAIL);
    DBMS_OUTPUT.PUT_LINE('PLAN ID               : ' || V_PLAN_ID);
    DBMS_OUTPUT.PUT_LINE('PLAN NAME             : ' || V_PLAN_NAME);
    DBMS_OUTPUT.PUT_LINE('PLAN PRICE            : ' || V_PLAN_PRICE);

    DBMS_OUTPUT.PUT_LINE(
        'MEMBERSHIP START DATE : ' ||
        TO_CHAR(P_MEMBERSHIP_START_DATE, 'DD-MON-YYYY')
    );

    DBMS_OUTPUT.PUT_LINE(
        'MEMBERSHIP END DATE   : ' ||
        TO_CHAR(V_END_DATE, 'DD-MON-YYYY')
    );

    DBMS_OUTPUT.PUT_LINE('PAYMENT MODE          : ' || V_PAYMENT_MODE);
    DBMS_OUTPUT.PUT_LINE('PAYMENT STATUS        : PENDING');
    DBMS_OUTPUT.PUT_LINE('MEMBER STATUS         : PENDING');
    DBMS_OUTPUT.PUT_LINE('========================================');


EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN

        GFMS_PAYMENT_CONTEXT_GM.G_PAYMENT_MODE := NULL;

        DISPLAY_ERROR(
            'DUPLICATE RECORD FOUND.' ||
            CHR(10) ||
            'THE MEMBER DETAILS ALREADY EXIST.' ||
            CHR(10) ||
            'PLEASE CHECK THE PHONE NUMBER AND EMAIL ADDRESS.'
        );

    WHEN OTHERS THEN

        V_ERROR_MESSAGE := SQLERRM;

        GFMS_PAYMENT_CONTEXT_GM.G_PAYMENT_MODE := NULL;

        IF SQLCODE IN (-1841, -1843, -1861, -1858) THEN

            DISPLAY_ERROR(
                'INVALID DATE FORMAT.' ||
                CHR(10) ||
                'PLEASE ENTER THE MEMBERSHIP START DATE IN DD-MM-YYYY FORMAT.'
            );

        ELSE

            DISPLAY_ERROR(
                'UNABLE TO COMPLETE MEMBER REGISTRATION.' ||
                CHR(10) ||
                'PLEASE CHECK THE ENTERED DETAILS AND DATABASE CONSTRAINTS.' ||
                CHR(10) ||
                'DETAILS: ' || V_ERROR_MESSAGE
            );

        END IF;

END;

PROCEDURE UPDATE_MEMBER_GM
(
    P_MEMBER_ID             IN NUMBER,
    P_FIRST_NAME            IN VARCHAR2,
    P_LAST_NAME             IN VARCHAR2,
    P_PHONE                 IN VARCHAR2,
    P_EMAIL                 IN VARCHAR2,
    P_PLAN_ID               IN NUMBER,
    P_MEMBERSHIP_START_DATE IN DATE,
    P_MEMBERSHIP_END_DATE   IN DATE,
    P_STATUS                IN VARCHAR2
)
AS
    V_COUNT              NUMBER;
    V_OLD_FIRST_NAME     VARCHAR2(50);
    V_OLD_LAST_NAME      VARCHAR2(50);
    V_OLD_PHONE          VARCHAR2(20);
    V_OLD_EMAIL          VARCHAR2(100);
    V_OLD_STATUS         VARCHAR2(10);
    V_VALID_FIRST_NAME   VARCHAR2(50);
    V_VALID_LAST_NAME    VARCHAR2(50);
    V_VALID_PHONE        VARCHAR2(20);
    V_VALID_EMAIL        VARCHAR2(100);
    V_MISSING_FIELDS     VARCHAR2(1000);
    V_PROTECTED_FIELDS   VARCHAR2(1000);
    V_ERROR_MESSAGE      VARCHAR2(4000);

    PROCEDURE DISPLAY_AVAILABLE_MEMBERS
    AS
        V_AVAILABLE_COUNT NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE MEMBER DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '| MEMBER_ID  | FIRST_NAME      | LAST_NAME       | PHONE        | EMAIL                                    | PLAN_ID  | START_DATE   | END_DATE     | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT MEMBER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   PHONE,
                   EMAIL,
                   PLAN_ID,
                   MEMBERSHIP_START_DATE,
                   MEMBERSHIP_END_DATE,
                   STATUS
            FROM MEMBERS_GM
            ORDER BY MEMBER_ID
        )
        LOOP
            V_AVAILABLE_COUNT := V_AVAILABLE_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' || LPAD(TO_CHAR(R.MEMBER_ID),10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.FIRST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.LAST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.PHONE,' '),1,12),12) || ' | ' ||
                RPAD(SUBSTR(NVL(R.EMAIL,' '),1,40),40) || ' | ' ||
                LPAD(NVL(TO_CHAR(R.PLAN_ID),' '),8) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_START_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_END_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(R.STATUS,' '),10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        IF V_AVAILABLE_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO MEMBER DETAILS AVAILABLE.');
        END IF;

        DBMS_OUTPUT.PUT_LINE('TOTAL AVAILABLE MEMBERS: ' || V_AVAILABLE_COUNT);

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('UNABLE TO DISPLAY AVAILABLE MEMBER DETAILS.');
    END DISPLAY_AVAILABLE_MEMBERS;


    PROCEDURE DISPLAY_ERROR(P_MESSAGE IN VARCHAR2)
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('================================================================================');
        DBMS_OUTPUT.PUT_LINE('         MEMBER UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('================================================================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || P_MESSAGE);
        DBMS_OUTPUT.PUT_LINE('================================================================================');

        DISPLAY_AVAILABLE_MEMBERS;
    END DISPLAY_ERROR;


BEGIN
    --------------------------------------------------
    -- 1. CHECK PROTECTED COLUMNS
    --------------------------------------------------

    V_PROTECTED_FIELDS := NULL;

    IF P_PLAN_ID IS NOT NULL THEN
        V_PROTECTED_FIELDS := V_PROTECTED_FIELDS || 'PLAN ID, ';
    END IF;

    IF P_MEMBERSHIP_START_DATE IS NOT NULL THEN
        V_PROTECTED_FIELDS := V_PROTECTED_FIELDS || 'MEMBERSHIP START DATE, ';
    END IF;

    IF P_MEMBERSHIP_END_DATE IS NOT NULL THEN
        V_PROTECTED_FIELDS := V_PROTECTED_FIELDS || 'MEMBERSHIP END DATE, ';
    END IF;

    IF P_STATUS IS NOT NULL THEN
        V_PROTECTED_FIELDS := V_PROTECTED_FIELDS || 'MEMBER STATUS, ';
    END IF;

    IF V_PROTECTED_FIELDS IS NOT NULL THEN
        V_PROTECTED_FIELDS := RTRIM(V_PROTECTED_FIELDS, ', ');

        DISPLAY_ERROR(
            'THE FOLLOWING COLUMNS CANNOT BE MODIFIED:' ||
            CHR(10) ||
            V_PROTECTED_FIELDS ||
            '.' ||
            CHR(10) ||
            'ONLY FIRST NAME, LAST NAME, PHONE NUMBER AND EMAIL ADDRESS CAN BE UPDATED.'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 2. CHECK REQUIRED PARAMETERS
    --------------------------------------------------

    V_MISSING_FIELDS := NULL;

    IF P_MEMBER_ID IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'MEMBER ID, ';
    END IF;

    IF TRIM(P_FIRST_NAME) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'FIRST NAME, ';
    END IF;

    IF TRIM(P_LAST_NAME) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'LAST NAME, ';
    END IF;

    IF TRIM(P_PHONE) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'PHONE NUMBER, ';
    END IF;

    IF TRIM(P_EMAIL) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS || 'EMAIL ADDRESS, ';
    END IF;

    IF V_MISSING_FIELDS IS NOT NULL THEN
        V_MISSING_FIELDS := RTRIM(V_MISSING_FIELDS, ', ');

        DISPLAY_ERROR(
            'THE FOLLOWING REQUIRED PARAMETERS ARE MISSING:' ||
            CHR(10) ||
            V_MISSING_FIELDS ||
            '.' ||
            CHR(10) ||
            'PLEASE ENTER ALL REQUIRED DETAILS.'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 3. VALIDATE MEMBER ID
    --------------------------------------------------

    IF P_MEMBER_ID <= 0 OR P_MEMBER_ID <> TRUNC(P_MEMBER_ID) THEN
        DISPLAY_ERROR(
            'INVALID MEMBER ID.' ||
            CHR(10) ||
            'MEMBER ID MUST BE A POSITIVE WHOLE NUMBER.' ||
            CHR(10) ||
            'EXAMPLE: 101'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 4. VALIDATE FIRST NAME
    --------------------------------------------------

    V_VALID_FIRST_NAME := TRIM(P_FIRST_NAME);

    IF NOT REGEXP_LIKE(
        V_VALID_FIRST_NAME,
        '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
    ) THEN
        DISPLAY_ERROR(
            'INVALID FIRST NAME.' ||
            CHR(10) ||
            'FIRST NAME MUST CONTAIN ONLY LETTERS AND SPACES.' ||
            CHR(10) ||
            'NUMBERS AND SPECIAL CHARACTERS ARE NOT ALLOWED.' ||
            CHR(10) ||
            'EXAMPLE: ARJUN'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 5. VALIDATE LAST NAME
    --------------------------------------------------

    V_VALID_LAST_NAME := TRIM(P_LAST_NAME);

    IF NOT REGEXP_LIKE(
        V_VALID_LAST_NAME,
        '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
    ) THEN
        DISPLAY_ERROR(
            'INVALID LAST NAME.' ||
            CHR(10) ||
            'LAST NAME MUST CONTAIN ONLY LETTERS AND SPACES.' ||
            CHR(10) ||
            'NUMBERS AND SPECIAL CHARACTERS ARE NOT ALLOWED.' ||
            CHR(10) ||
            'EXAMPLE: SHARMA'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 6. VALIDATE PHONE NUMBER
    --------------------------------------------------

    V_VALID_PHONE := TRIM(P_PHONE);

    IF SUBSTR(V_VALID_PHONE, 1, 3) = '+91' THEN
        V_VALID_PHONE := SUBSTR(V_VALID_PHONE, 4);
    END IF;

    IF NOT REGEXP_LIKE(V_VALID_PHONE, '^[6-9][0-9]{9}$') THEN
        DISPLAY_ERROR(
            'INVALID INDIAN MOBILE NUMBER.' ||
            CHR(10) ||
            'PLEASE ENTER A VALID 10-DIGIT MOBILE NUMBER.' ||
            CHR(10) ||
            'MOBILE NUMBER MUST START WITH 6, 7, 8 OR 9.' ||
            CHR(10) ||
            'EXAMPLE: 9876543210 OR +919876543210'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 7. VALIDATE EMAIL ADDRESS
    --------------------------------------------------

    V_VALID_EMAIL := UPPER(TRIM(P_EMAIL));

    IF NOT REGEXP_LIKE(
        V_VALID_EMAIL,
        '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
    ) THEN
        DISPLAY_ERROR(
            'INVALID EMAIL ADDRESS FORMAT.' ||
            CHR(10) ||
            'PLEASE ENTER A VALID EMAIL ADDRESS.' ||
            CHR(10) ||
            'EXAMPLE: USER123@GMAIL.COM'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 8. FETCH EXISTING MEMBER DETAILS
    --------------------------------------------------

    BEGIN
        SELECT FIRST_NAME,
               LAST_NAME,
               PHONE,
               EMAIL,
               STATUS
        INTO V_OLD_FIRST_NAME,
             V_OLD_LAST_NAME,
             V_OLD_PHONE,
             V_OLD_EMAIL,
             V_OLD_STATUS
        FROM MEMBERS_GM
        WHERE MEMBER_ID = P_MEMBER_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR(
                'MEMBER ID ' || P_MEMBER_ID ||
                ' DOES NOT EXIST.' ||
                CHR(10) ||
                'PLEASE ENTER AN EXISTING MEMBER ID.'
            );
            RETURN;
    END;


    --------------------------------------------------
    -- 9. PREVENT UPDATING CANCELLED MEMBERS
    --------------------------------------------------

    IF UPPER(TRIM(V_OLD_STATUS)) = 'CANCELLED' THEN
        DISPLAY_ERROR(
            'CANCELLED MEMBERS CANNOT BE UPDATED.' ||
            CHR(10) ||
            'CURRENT MEMBER STATUS: CANCELLED.' ||
            CHR(10) ||
            'PLEASE CHECK THE MEMBER DETAILS.'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 10. CHECK DUPLICATE PHONE NUMBER
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERS_GM
    WHERE PHONE = V_VALID_PHONE
      AND MEMBER_ID <> P_MEMBER_ID;

    IF V_COUNT > 0 THEN
        DISPLAY_ERROR(
            'PHONE NUMBER ALREADY EXISTS.' ||
            CHR(10) ||
            'PHONE NUMBER: ' || V_VALID_PHONE ||
            CHR(10) ||
            'PLEASE ENTER A DIFFERENT PHONE NUMBER.'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 11. CHECK DUPLICATE EMAIL ADDRESS
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM MEMBERS_GM
    WHERE UPPER(TRIM(EMAIL)) = V_VALID_EMAIL
      AND MEMBER_ID <> P_MEMBER_ID;

    IF V_COUNT > 0 THEN
        DISPLAY_ERROR(
            'EMAIL ADDRESS ALREADY EXISTS.' ||
            CHR(10) ||
            'EMAIL ADDRESS: ' || V_VALID_EMAIL ||
            CHR(10) ||
            'PLEASE ENTER A DIFFERENT EMAIL ADDRESS.'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 12. CHECK WHETHER ANY DETAILS HAVE CHANGED
    --------------------------------------------------

    IF UPPER(TRIM(V_OLD_FIRST_NAME)) = UPPER(V_VALID_FIRST_NAME)
       AND UPPER(TRIM(V_OLD_LAST_NAME)) = UPPER(V_VALID_LAST_NAME)
       AND TRIM(V_OLD_PHONE) = V_VALID_PHONE
       AND UPPER(TRIM(V_OLD_EMAIL)) = V_VALID_EMAIL
    THEN
        DISPLAY_ERROR(
            'NO CHANGES DETECTED.' ||
            CHR(10) ||
            'THE ENTERED DETAILS ARE THE SAME AS THE EXISTING DETAILS.' ||
            CHR(10) ||
            'PLEASE ENTER AT LEAST ONE DIFFERENT VALUE.'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 13. UPDATE ONLY ALLOWED MEMBER DETAILS
    --------------------------------------------------

    UPDATE MEMBERS_GM
    SET FIRST_NAME = V_VALID_FIRST_NAME,
        LAST_NAME  = V_VALID_LAST_NAME,
        PHONE      = V_VALID_PHONE,
        EMAIL      = V_VALID_EMAIL
    WHERE MEMBER_ID = P_MEMBER_ID;


    --------------------------------------------------
    -- 14. DISPLAY OLD AND NEW MEMBER DETAILS
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('================================================================================');
    DBMS_OUTPUT.PUT_LINE('                 MEMBER UPDATED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('================================================================================');

    DBMS_OUTPUT.PUT_LINE('                         OLD MEMBER DETAILS');
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('MEMBER ID        : ' || P_MEMBER_ID);
    DBMS_OUTPUT.PUT_LINE('FIRST NAME       : ' || V_OLD_FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('LAST NAME        : ' || V_OLD_LAST_NAME);
    DBMS_OUTPUT.PUT_LINE('PHONE NUMBER     : ' || V_OLD_PHONE);
    DBMS_OUTPUT.PUT_LINE('EMAIL ADDRESS    : ' || V_OLD_EMAIL);
    DBMS_OUTPUT.PUT_LINE('MEMBER STATUS    : ' || V_OLD_STATUS);

    DBMS_OUTPUT.PUT_LINE('================================================================================');

    DBMS_OUTPUT.PUT_LINE('                         NEW MEMBER DETAILS');
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('MEMBER ID        : ' || P_MEMBER_ID);
    DBMS_OUTPUT.PUT_LINE('FIRST NAME       : ' || V_VALID_FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('LAST NAME        : ' || V_VALID_LAST_NAME);
    DBMS_OUTPUT.PUT_LINE('PHONE NUMBER     : ' || V_VALID_PHONE);
    DBMS_OUTPUT.PUT_LINE('EMAIL ADDRESS    : ' || V_VALID_EMAIL);
    DBMS_OUTPUT.PUT_LINE('MEMBER STATUS    : ' || V_OLD_STATUS);

    DBMS_OUTPUT.PUT_LINE('================================================================================');


EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DISPLAY_ERROR(
            'DUPLICATE RECORD FOUND.' ||
            CHR(10) ||
            'PHONE NUMBER OR EMAIL ADDRESS ALREADY EXISTS.' ||
            CHR(10) ||
            'PLEASE ENTER UNIQUE DETAILS.'
        );

    WHEN OTHERS THEN
        V_ERROR_MESSAGE := SQLERRM;

        DISPLAY_ERROR(
            'UNABLE TO UPDATE MEMBER DETAILS.' ||
            CHR(10) ||
            'PLEASE CHECK THE ENTERED DETAILS AND DATABASE CONSTRAINTS.' ||
            CHR(10) ||
            'DETAILS: ' || V_ERROR_MESSAGE
        );
END;

PROCEDURE DELETE_MEMBER_GM
(
    P_MEMBER_ID IN NUMBER
)
AS
    V_STATUS                  MEMBERS_GM.STATUS%TYPE;
    V_CANCELLED_COUNT         NUMBER := 0;
    V_PENDING_PAYMENT_COUNT   NUMBER := 0;
    V_ERROR_MESSAGE           VARCHAR2(4000);

    PROCEDURE DISPLAY_AVAILABLE_MEMBERS
    AS
        V_AVAILABLE_COUNT NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE MEMBER DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '| MEMBER_ID  | FIRST_NAME      | LAST_NAME       | PHONE        | EMAIL                                    | PLAN_ID  | START_DATE   | END_DATE     | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT MEMBER_ID, FIRST_NAME, LAST_NAME, PHONE, EMAIL,
                   PLAN_ID, MEMBERSHIP_START_DATE, MEMBERSHIP_END_DATE, STATUS
            FROM MEMBERS_GM
            ORDER BY MEMBER_ID
        )
        LOOP
            V_AVAILABLE_COUNT := V_AVAILABLE_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' || LPAD(TO_CHAR(R.MEMBER_ID),10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.FIRST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.LAST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.PHONE,' '),1,12),12) || ' | ' ||
                RPAD(SUBSTR(NVL(R.EMAIL,' '),1,40),40) || ' | ' ||
                LPAD(NVL(TO_CHAR(R.PLAN_ID),' '),8) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_START_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.MEMBERSHIP_END_DATE,'DD-MON-YYYY'),' '),12) || ' | ' ||
                RPAD(NVL(R.STATUS,' '),10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+--------------+------------------------------------------+----------+--------------+--------------+------------+'
        );

        IF V_AVAILABLE_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO MEMBER DETAILS AVAILABLE.');
        END IF;

        DBMS_OUTPUT.PUT_LINE('TOTAL AVAILABLE MEMBERS: ' || V_AVAILABLE_COUNT);

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('UNABLE TO DISPLAY AVAILABLE MEMBER DETAILS.');
    END DISPLAY_AVAILABLE_MEMBERS;


    PROCEDURE DISPLAY_ERROR(P_MESSAGE VARCHAR2)
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       MEMBER CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_MEMBERS;

        DBMS_OUTPUT.PUT_LINE('========================================');
    END DISPLAY_ERROR;


BEGIN
    SAVEPOINT BEFORE_MEMBER_CANCELLATION;

    --------------------------------------------------
    -- 1. VALIDATE MEMBER ID
    --------------------------------------------------

    IF P_MEMBER_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'MEMBER ID CANNOT BE NULL. PLEASE ENTER MEMBER ID.'
        );
    END IF;

    IF P_MEMBER_ID <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'MEMBER ID MUST BE GREATER THAN ZERO.'
        );
    END IF;


    --------------------------------------------------
    -- 2. CHECK MEMBER EXISTENCE AND LOCK MEMBER
    --------------------------------------------------

    BEGIN
        SELECT STATUS
        INTO V_STATUS
        FROM MEMBERS_GM
        WHERE MEMBER_ID = P_MEMBER_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20003,
                'MEMBER ID ' || P_MEMBER_ID || ' DOES NOT EXIST.'
            );
    END;


    --------------------------------------------------
    -- 3. CHECK ALREADY CANCELLED
    --------------------------------------------------

    IF UPPER(TRIM(V_STATUS)) = 'CANCELLED' THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'MEMBER ID ' || P_MEMBER_ID || ' IS ALREADY CANCELLED.'
        );
    END IF;


    --------------------------------------------------
    -- 4. CANCEL FUTURE BOOKED RESERVATIONS
    --    AND RESTORE AVAILABLE CAPACITY
    --------------------------------------------------

    FOR R IN
    (
        SELECT B.BOOKING_ID,
               B.CLASS_ID
        FROM BOOKINGS_GM B
        JOIN CLASS_SCHEDULE_GM C
          ON B.CLASS_ID = C.CLASS_ID
        WHERE B.MEMBER_ID = P_MEMBER_ID
          AND UPPER(TRIM(B.STATUS)) = 'BOOKED'
          AND UPPER(TRIM(C.STATUS)) = 'SCHEDULED'
          AND TO_DATE(
                TO_CHAR(C.CLASS_DATE, 'YYYYMMDD') || ' ' ||
                SUBSTR(TRIM(C.START_TIME), 1, 5),
                'YYYYMMDD HH24:MI'
              ) > SYSDATE
        FOR UPDATE OF B.STATUS
    )
    LOOP
        UPDATE BOOKINGS_GM
        SET STATUS = 'Cancelled'
        WHERE BOOKING_ID = R.BOOKING_ID
          AND UPPER(TRIM(STATUS)) = 'BOOKED';

        IF SQL%ROWCOUNT = 1 THEN

            UPDATE CLASS_SCHEDULE_GM
            SET AVAILABLE_CAPACITY = AVAILABLE_CAPACITY + 1
            WHERE CLASS_ID = R.CLASS_ID
              AND AVAILABLE_CAPACITY < CAPACITY;

            IF SQL%ROWCOUNT = 0 THEN
                RAISE_APPLICATION_ERROR(
                    -20005,
                    'AVAILABLE CAPACITY COULD NOT BE RESTORED FOR CLASS ID ' ||
                    R.CLASS_ID || '.'
                );
            END IF;

            V_CANCELLED_COUNT := V_CANCELLED_COUNT + 1;

        END IF;
    END LOOP;


    --------------------------------------------------
    -- 5. CANCEL ONLY PENDING PAYMENTS
    --    SUCCESSFUL PAYMENT HISTORY IS PRESERVED
    --------------------------------------------------

    UPDATE PAYMENTS_GM
    SET STATUS = 'Cancelled'
    WHERE MEMBER_ID = P_MEMBER_ID
      AND UPPER(TRIM(STATUS)) = 'PENDING';

    V_PENDING_PAYMENT_COUNT := SQL%ROWCOUNT;


    --------------------------------------------------
    -- 6. CANCEL MEMBER
    --------------------------------------------------

    UPDATE MEMBERS_GM
    SET STATUS = 'Cancelled'
    WHERE MEMBER_ID = P_MEMBER_ID;


    --------------------------------------------------
    -- 7. SUCCESS MESSAGE
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('       MEMBER CANCELLED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('MEMBER ID                    : ' || P_MEMBER_ID);
    DBMS_OUTPUT.PUT_LINE('OLD STATUS                   : ' || V_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW STATUS                   : Cancelled');

    DBMS_OUTPUT.PUT_LINE(
        'FUTURE BOOKINGS CANCELLED   : ' || V_CANCELLED_COUNT
    );

    DBMS_OUTPUT.PUT_LINE(
        'PENDING PAYMENTS CANCELLED  : ' || V_PENDING_PAYMENT_COUNT
    );

    DBMS_OUTPUT.PUT_LINE('========================================');


EXCEPTION
    WHEN OTHERS THEN

        ROLLBACK TO BEFORE_MEMBER_CANCELLATION;

        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+: *',
            ''
        );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END DELETE_MEMBER_GM;

PROCEDURE EXPIRE_MEMBERSHIPS_GM
AS
    V_EXPIRED_COUNT   NUMBER := 0;
    V_CANCELLED_COUNT NUMBER := 0;

BEGIN
    SAVEPOINT EXPIRY_START;

    --------------------------------------------------
    -- 1. FIND ACTIVE MEMBERS WHOSE MEMBERSHIP EXPIRED
    --------------------------------------------------

    FOR M IN
    (
        SELECT MEMBER_ID
        FROM MEMBERS_GM
        WHERE MEMBERSHIP_END_DATE < TRUNC(SYSDATE)
          AND UPPER(TRIM(STATUS)) = 'ACTIVE'
        FOR UPDATE
    )
    LOOP

        --------------------------------------------------
        -- 2. CANCEL FUTURE BOOKINGS
        --    AND RESTORE CLASS CAPACITY
        --------------------------------------------------

        FOR B IN
        (
            SELECT BK.BOOKING_ID,
                   BK.CLASS_ID
            FROM BOOKINGS_GM BK
            JOIN CLASS_SCHEDULE_GM C
                ON BK.CLASS_ID = C.CLASS_ID
            WHERE BK.MEMBER_ID = M.MEMBER_ID
              AND UPPER(TRIM(BK.STATUS)) = 'BOOKED'
              AND UPPER(TRIM(C.STATUS)) = 'SCHEDULED'
              AND TO_DATE(
                    TO_CHAR(C.CLASS_DATE, 'YYYYMMDD') || ' ' ||
                    SUBSTR(TRIM(C.START_TIME), 1, 5),
                    'YYYYMMDD HH24:MI'
                  ) > SYSDATE
            FOR UPDATE OF BK.STATUS
        )
        LOOP

            UPDATE BOOKINGS_GM
            SET STATUS = 'Cancelled'
            WHERE BOOKING_ID = B.BOOKING_ID
              AND UPPER(TRIM(STATUS)) = 'BOOKED';

            IF SQL%ROWCOUNT = 1 THEN

                UPDATE CLASS_SCHEDULE_GM
                SET AVAILABLE_CAPACITY = AVAILABLE_CAPACITY + 1
                WHERE CLASS_ID = B.CLASS_ID
                  AND AVAILABLE_CAPACITY < CAPACITY;

                IF SQL%ROWCOUNT <> 1 THEN
                    RAISE_APPLICATION_ERROR(
                        -20001,
                        'AVAILABLE CAPACITY COULD NOT BE RESTORED FOR CLASS ID '
                        || B.CLASS_ID
                    );
                END IF;

                V_CANCELLED_COUNT := V_CANCELLED_COUNT + 1;

            END IF;

        END LOOP;


        --------------------------------------------------
        -- 3. UPDATE MEMBER STATUS TO EXPIRED
        --------------------------------------------------

        UPDATE MEMBERS_GM
        SET STATUS = 'Expired'
        WHERE MEMBER_ID = M.MEMBER_ID
          AND UPPER(TRIM(STATUS)) = 'ACTIVE';

        IF SQL%ROWCOUNT = 1 THEN
            V_EXPIRED_COUNT := V_EXPIRED_COUNT + 1;
        END IF;

    END LOOP;


    --------------------------------------------------
    -- 4. DISPLAY SUCCESS MESSAGE
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('   MEMBERSHIP EXPIRY COMPLETED');
    DBMS_OUTPUT.PUT_LINE('========================================');

    DBMS_OUTPUT.PUT_LINE(
        'EXPIRED MEMBERS          : ' || V_EXPIRED_COUNT
    );

    DBMS_OUTPUT.PUT_LINE(
        'FUTURE BOOKINGS CANCELLED: ' || V_CANCELLED_COUNT
    );

    DBMS_OUTPUT.PUT_LINE('========================================');


EXCEPTION
    WHEN OTHERS THEN

        ROLLBACK TO EXPIRY_START;

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('   MEMBERSHIP EXPIRY FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');

        DBMS_OUTPUT.PUT_LINE(
            'ERROR: ' || SQLERRM
        );

        DBMS_OUTPUT.PUT_LINE('========================================');

        RAISE;

END EXPIRE_MEMBERSHIPS_GM;

PROCEDURE INSERT_TRAINER_GM
(
    P_FIRST_NAME      IN VARCHAR2,
    P_LAST_NAME       IN VARCHAR2,
    P_SPECIALIZATION  IN VARCHAR2,
    P_PHONE           IN VARCHAR2
)
AS
    V_TRAINER_ID           NUMBER;
    V_COUNT                NUMBER;
    V_MISSING_FIELDS       VARCHAR2(1000);
    V_ERROR_MESSAGE        VARCHAR2(4000);
    V_VALID_PHONE          VARCHAR2(20);
    V_VALID_SPECIALIZATION VARCHAR2(100);
    V_FIRST_NAME           VARCHAR2(50);
    V_LAST_NAME            VARCHAR2(50);

    --------------------------------------------------
    -- DISPLAY ERROR MESSAGE ONLY
    --------------------------------------------------

    PROCEDURE DISPLAY_ERROR(P_MESSAGE IN VARCHAR2)
    IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            '================================================================================'
        );

        DBMS_OUTPUT.PUT_LINE(
            '                       TRAINER REGISTRATION FAILED'
        );

        DBMS_OUTPUT.PUT_LINE(
            '================================================================================'
        );

        DBMS_OUTPUT.PUT_LINE('ERROR: ' || P_MESSAGE);

        DBMS_OUTPUT.PUT_LINE(
            '================================================================================'
        );

    END DISPLAY_ERROR;


BEGIN
    --------------------------------------------------
    -- 1. CHECK REQUIRED PARAMETERS
    --------------------------------------------------

    V_MISSING_FIELDS := NULL;

    IF P_FIRST_NAME IS NULL OR TRIM(P_FIRST_NAME) IS NULL THEN
        V_MISSING_FIELDS :=
            V_MISSING_FIELDS || CHR(10) || '- FIRST NAME';
    END IF;

    IF P_LAST_NAME IS NULL OR TRIM(P_LAST_NAME) IS NULL THEN
        V_MISSING_FIELDS :=
            V_MISSING_FIELDS || CHR(10) || '- LAST NAME';
    END IF;

    IF P_SPECIALIZATION IS NULL OR TRIM(P_SPECIALIZATION) IS NULL THEN
        V_MISSING_FIELDS :=
            V_MISSING_FIELDS || CHR(10) || '- SPECIALIZATION';
    END IF;

    IF P_PHONE IS NULL OR TRIM(P_PHONE) IS NULL THEN
        V_MISSING_FIELDS :=
            V_MISSING_FIELDS || CHR(10) || '- PHONE NUMBER';
    END IF;

    IF V_MISSING_FIELDS IS NOT NULL THEN

        DISPLAY_ERROR(
            'THE FOLLOWING PARAMETERS ARE MISSING:' ||
            V_MISSING_FIELDS ||
            CHR(10) ||
            'PLEASE ENTER ALL REQUIRED VALUES.'
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 2. FIRST NAME VALIDATION
    --------------------------------------------------

    IF NOT REGEXP_LIKE(
        TRIM(P_FIRST_NAME),
        '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
    ) THEN

        DISPLAY_ERROR(
            'INVALID FIRST NAME. ENTER ONLY ALPHABETS AND SPACES. NUMBERS AND SPECIAL CHARACTERS ARE NOT ALLOWED.'
        );

        RETURN;
    END IF;

    V_FIRST_NAME := INITCAP(LOWER(TRIM(P_FIRST_NAME)));


    --------------------------------------------------
    -- 3. LAST NAME VALIDATION
    --------------------------------------------------

    IF NOT REGEXP_LIKE(
        TRIM(P_LAST_NAME),
        '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
    ) THEN

        DISPLAY_ERROR(
            'INVALID LAST NAME. ENTER ONLY ALPHABETS AND SPACES. NUMBERS AND SPECIAL CHARACTERS ARE NOT ALLOWED.'
        );

        RETURN;
    END IF;

    V_LAST_NAME := INITCAP(LOWER(TRIM(P_LAST_NAME)));


    --------------------------------------------------
    -- 4. SPECIALIZATION VALIDATION
    --------------------------------------------------

    V_VALID_SPECIALIZATION := UPPER(TRIM(P_SPECIALIZATION));

    IF V_VALID_SPECIALIZATION NOT IN
    (
        'YOGA',
        'STRENGTH TRAINING',
        'CARDIO',
        'PILATES',
        'CROSSFIT',
        'SPINNING',
        'BOXING',
        'ZUMBA',
        'FUNCTIONAL TRAINING',
        'FITNESS TRAINING'
    ) THEN

        DISPLAY_ERROR(
            'INVALID SPECIALIZATION. PLEASE SELECT A VALID SPECIALIZATION FROM THE ALLOWED LIST.'
            || CHR(10) ||
            'ALLOWED: YOGA, STRENGTH TRAINING, CARDIO, PILATES, CROSSFIT, SPINNING, BOXING, ZUMBA, FUNCTIONAL TRAINING, FITNESS TRAINING.'
        );

        RETURN;
    END IF;

    V_VALID_SPECIALIZATION :=
        INITCAP(LOWER(V_VALID_SPECIALIZATION));


    --------------------------------------------------
    -- 5. PHONE NUMBER VALIDATION
    --------------------------------------------------

    IF INSTR(TRIM(P_PHONE), '-') > 0 THEN

        DISPLAY_ERROR(
            'HYPHENS ARE NOT ALLOWED IN PHONE NUMBER.'
        );

        RETURN;
    END IF;

    -- REMOVE SPACES FOR PHONE VALIDATION

    V_VALID_PHONE :=
        REGEXP_REPLACE(TRIM(P_PHONE), '[[:space:]]', '');

    -- REMOVE +91 PREFIX IF PROVIDED

    IF SUBSTR(V_VALID_PHONE, 1, 3) = '+91' THEN
        V_VALID_PHONE := SUBSTR(V_VALID_PHONE, 4);
    END IF;

    IF NOT REGEXP_LIKE(
        V_VALID_PHONE,
        '^[6-9][0-9]{9}$'
    ) THEN

        DISPLAY_ERROR(
            'INVALID PHONE NUMBER. ENTER A VALID 10-DIGIT INDIAN MOBILE NUMBER STARTING WITH 6, 7, 8 OR 9, OR USE +91 FOLLOWED BY THE 10-DIGIT NUMBER.'
            || CHR(10) ||
            'EXAMPLE: 9876543210 OR +919876543210.'
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 6. STANDARDIZE PHONE NUMBER
    --------------------------------------------------

    V_VALID_PHONE := '+91 ' || V_VALID_PHONE;


    --------------------------------------------------
    -- 7. DUPLICATE PHONE NUMBER VALIDATION
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM TRAINERS_GM
    WHERE REGEXP_REPLACE(PHONE, '[[:space:]]', '') =
          REGEXP_REPLACE(V_VALID_PHONE, '[[:space:]]', '');

    IF V_COUNT > 0 THEN

        DISPLAY_ERROR(
            'PHONE NUMBER ' || V_VALID_PHONE ||
            ' ALREADY EXISTS. PLEASE ENTER A DIFFERENT PHONE NUMBER.'
        );

        RETURN;
    END IF;


    --------------------------------------------------
    -- 8. GENERATE TRAINER ID AUTOMATICALLY
    --------------------------------------------------

    SELECT TRAINER_ID_SEQ.NEXTVAL
    INTO V_TRAINER_ID
    FROM DUAL;


    --------------------------------------------------
    -- 9. INSERT TRAINER DETAILS
    --------------------------------------------------

    INSERT INTO TRAINERS_GM
    (
        TRAINER_ID,
        FIRST_NAME,
        LAST_NAME,
        SPECIALIZATION,
        PHONE,
        STATUS
    )
    VALUES
    (
        V_TRAINER_ID,
        V_FIRST_NAME,
        V_LAST_NAME,
        V_VALID_SPECIALIZATION,
        V_VALID_PHONE,
        'Active'
    );


    --------------------------------------------------
    -- 10. SUCCESS OUTPUT
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
        '                       TRAINER REGISTRATION SUCCESSFUL'
    );

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================'
    );

    DBMS_OUTPUT.PUT_LINE('TRAINER ID       : ' || V_TRAINER_ID);
    DBMS_OUTPUT.PUT_LINE('FIRST NAME       : ' || V_FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('LAST NAME        : ' || V_LAST_NAME);
    DBMS_OUTPUT.PUT_LINE('SPECIALIZATION   : ' || V_VALID_SPECIALIZATION);
    DBMS_OUTPUT.PUT_LINE('PHONE NUMBER     : ' || V_VALID_PHONE);
    DBMS_OUTPUT.PUT_LINE('STATUS           : Active');

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================'
    );


EXCEPTION

    --------------------------------------------------
    -- DUPLICATE VALUE ERROR
    --------------------------------------------------

    WHEN DUP_VAL_ON_INDEX THEN

        DISPLAY_ERROR(
            'DUPLICATE VALUE DETECTED. PHONE NUMBER OR ANOTHER UNIQUE VALUE ALREADY EXISTS.'
        );


    --------------------------------------------------
    -- OTHER ERRORS
    --------------------------------------------------

    WHEN OTHERS THEN

        V_ERROR_MESSAGE :=
            REGEXP_REPLACE(
                SQLERRM,
                '^ORA-[0-9]+: *',
                ''
            );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END;

PROCEDURE UPDATE_TRAINER_GM
(
    P_TRAINER_ID     IN NUMBER,
    P_FIRST_NAME     IN VARCHAR2,
    P_LAST_NAME      IN VARCHAR2,
    P_SPECIALIZATION IN VARCHAR2,
    P_PHONE          IN VARCHAR2,
    P_NEW_TRAINER_ID IN NUMBER,
    P_STATUS         IN VARCHAR2
)
AS
    V_COUNT                NUMBER;

    V_OLD_FIRST_NAME       VARCHAR2(50);
    V_OLD_LAST_NAME        VARCHAR2(50);
    V_OLD_SPECIALIZATION   VARCHAR2(100);
    V_OLD_PHONE            VARCHAR2(20);
    V_OLD_STATUS           VARCHAR2(10);

    V_FIRST_NAME           VARCHAR2(50);
    V_LAST_NAME            VARCHAR2(50);
    V_VALID_PHONE          VARCHAR2(20);
    V_VALID_SPECIALIZATION VARCHAR2(100);

    V_MISSING_FIELDS       VARCHAR2(1000);
    V_ERROR_MESSAGE        VARCHAR2(4000);

    ------------------------------------------------
    -- DISPLAY AVAILABLE TRAINER DETAILS
    ------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_TRAINERS
    AS
        V_TOTAL NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE TRAINER DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
            '+------------+-----------------+-----------------+----------------------+----------------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| TRAINER_ID | FIRST_NAME      | LAST_NAME       | SPECIALIZATION       | PHONE                | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+------------+-----------------+-----------------+----------------------+----------------------+------------+'
        );

        FOR R IN
        (
            SELECT TRAINER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   SPECIALIZATION,
                   PHONE,
                   STATUS
            FROM TRAINERS_GM
            ORDER BY TRAINER_ID
        )
        LOOP
            V_TOTAL := V_TOTAL + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' || LPAD(TO_CHAR(R.TRAINER_ID),10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.FIRST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.LAST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.SPECIALIZATION,' '),1,20),20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.PHONE,' '),1,20),20) || ' | ' ||
                RPAD(NVL(R.STATUS,' '),10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+-----------------+-----------------+----------------------+----------------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE TRAINERS: ' || V_TOTAL
        );

    END DISPLAY_AVAILABLE_TRAINERS;

    ------------------------------------------------
    -- DISPLAY ERROR WITH AVAILABLE TRAINERS
    ------------------------------------------------

    PROCEDURE DISPLAY_ERROR
    (
        P_MESSAGE IN VARCHAR2
    )
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       TRAINER UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || P_MESSAGE);
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_TRAINERS;

        DBMS_OUTPUT.PUT_LINE('========================================');
    END DISPLAY_ERROR;

BEGIN

    ------------------------------------------------
    -- 1. PREVENT TRAINER ID UPDATE
    ------------------------------------------------

    IF P_NEW_TRAINER_ID IS NOT NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'TRAINER ID CANNOT BE UPDATED. IT IS A PRIMARY KEY.'
        );
    END IF;

    ------------------------------------------------
    -- 2. VALIDATE TRAINER ID
    ------------------------------------------------

    IF P_TRAINER_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'THE FOLLOWING PARAMETERS ARE MISSING:' ||
            CHR(10) || '- TRAINER ID' ||
            CHR(10) || 'PLEASE ENTER ALL REQUIRED VALUES.'
        );
    END IF;

    IF P_TRAINER_ID <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'TRAINER ID MUST BE GREATER THAN ZERO.'
        );
    END IF;

    ------------------------------------------------
    -- 3. TRAINER STATUS HANDLING
    ------------------------------------------------

    IF P_STATUS IS NOT NULL THEN

        ------------------------------------------------
        -- ONLY ACTIVE STATUS IS ALLOWED HERE
        ------------------------------------------------

        IF UPPER(TRIM(P_STATUS)) = 'INACTIVE' THEN
            RAISE_APPLICATION_ERROR(
                -20002,
                'TRAINER STATUS CANNOT BE CHANGED TO INACTIVE THROUGH THIS PROCEDURE. USE THE TRAINER DEACTIVATION PROCEDURE.'
            );

        ELSIF UPPER(TRIM(P_STATUS)) <> 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(
                -20014,
                'INVALID TRAINER STATUS. ONLY ACTIVE STATUS CAN BE SET THROUGH THIS PROCEDURE.'
            );
        END IF;

        ------------------------------------------------
        -- FETCH CURRENT TRAINER STATUS
        ------------------------------------------------

        BEGIN
            SELECT STATUS
            INTO V_OLD_STATUS
            FROM TRAINERS_GM
            WHERE TRAINER_ID = P_TRAINER_ID
            FOR UPDATE;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20010,
                    'TRAINER ID ' || P_TRAINER_ID ||
                    ' DOES NOT EXIST.'
                );
        END;

        ------------------------------------------------
        -- CHECK WHETHER TRAINER IS ALREADY ACTIVE
        ------------------------------------------------

        IF UPPER(TRIM(V_OLD_STATUS)) = 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(
                -20013,
                'TRAINER ID ' || P_TRAINER_ID ||
                ' IS ALREADY ACTIVE. NO STATUS CHANGE REQUIRED.'
            );
        END IF;

        ------------------------------------------------
        -- REACTIVATE INACTIVE TRAINER
        ------------------------------------------------

        UPDATE TRAINERS_GM
        SET STATUS = 'Active'
        WHERE TRAINER_ID = P_TRAINER_ID;

        ------------------------------------------------
        -- REACTIVATION SUCCESS OUTPUT
        ------------------------------------------------

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('   TRAINER REACTIVATED SUCCESSFULLY');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('TRAINER ID : ' || P_TRAINER_ID);
        DBMS_OUTPUT.PUT_LINE('OLD STATUS : ' || V_OLD_STATUS);
        DBMS_OUTPUT.PUT_LINE('NEW STATUS : Active');
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_TRAINERS;

        RETURN;

    END IF;

    ------------------------------------------------
    -- 4. COLLECT ALL MISSING PARAMETERS
    -- NORMAL DETAIL UPDATE
    ------------------------------------------------

    IF P_FIRST_NAME IS NULL OR TRIM(P_FIRST_NAME) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS ||
                            CHR(10) || '- FIRST NAME';
    END IF;

    IF P_LAST_NAME IS NULL OR TRIM(P_LAST_NAME) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS ||
                            CHR(10) || '- LAST NAME';
    END IF;

    IF P_SPECIALIZATION IS NULL OR TRIM(P_SPECIALIZATION) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS ||
                            CHR(10) || '- SPECIALIZATION';
    END IF;

    IF P_PHONE IS NULL OR TRIM(P_PHONE) IS NULL THEN
        V_MISSING_FIELDS := V_MISSING_FIELDS ||
                            CHR(10) || '- PHONE NUMBER';
    END IF;

    IF V_MISSING_FIELDS IS NOT NULL THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'THE FOLLOWING PARAMETERS ARE MISSING:' ||
            V_MISSING_FIELDS ||
            CHR(10) || 'PLEASE ENTER ALL REQUIRED VALUES.'
        );
    END IF;

    ------------------------------------------------
    -- 5. FIRST NAME VALIDATION
    ------------------------------------------------

    IF NOT REGEXP_LIKE(
        TRIM(P_FIRST_NAME),
        '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'INVALID FIRST NAME. ONLY ENGLISH LETTERS AND SPACES ARE ALLOWED. NUMBERS AND SPECIAL CHARACTERS ARE NOT PERMITTED. EXAMPLE: RAHUL OR RAHUL KUMAR.'
        );
    END IF;

    ------------------------------------------------
    -- 6. LAST NAME VALIDATION
    ------------------------------------------------

    IF NOT REGEXP_LIKE(
        TRIM(P_LAST_NAME),
        '^[A-Za-z]+([[:space:]][A-Za-z]+)*$'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'INVALID LAST NAME. ONLY ENGLISH LETTERS AND SPACES ARE ALLOWED. NUMBERS AND SPECIAL CHARACTERS ARE NOT PERMITTED. EXAMPLE: KUMAR OR RAO.'
        );
    END IF;

    ------------------------------------------------
    -- 7. NORMALIZE FIRST NAME AND LAST NAME
    ------------------------------------------------

    V_FIRST_NAME := INITCAP(LOWER(TRIM(P_FIRST_NAME)));
    V_LAST_NAME  := INITCAP(LOWER(TRIM(P_LAST_NAME)));

    ------------------------------------------------
    -- 8. SPECIALIZATION VALIDATION
    ------------------------------------------------

    V_VALID_SPECIALIZATION := UPPER(TRIM(P_SPECIALIZATION));

    IF V_VALID_SPECIALIZATION NOT IN
    (
        'YOGA',
        'STRENGTH TRAINING',
        'CARDIO',
        'PILATES',
        'CROSSFIT',
        'SPINNING',
        'BOXING',
        'ZUMBA',
        'FUNCTIONAL TRAINING',
        'FITNESS TRAINING'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'INVALID SPECIALIZATION. ALLOWED SPECIALIZATIONS ARE: YOGA, STRENGTH TRAINING, CARDIO, PILATES, CROSSFIT, SPINNING, BOXING, ZUMBA, FUNCTIONAL TRAINING AND FITNESS TRAINING.'
        );
    END IF;

    ------------------------------------------------
    -- 9. NORMALIZE SPECIALIZATION
    ------------------------------------------------

    V_VALID_SPECIALIZATION :=
        INITCAP(LOWER(V_VALID_SPECIALIZATION));

    ------------------------------------------------
    -- 10. PHONE NUMBER VALIDATION
    ------------------------------------------------

    IF INSTR(TRIM(P_PHONE), '-') > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'INVALID PHONE NUMBER. HYPHENS ARE NOT ALLOWED. ENTER A VALID 10-DIGIT INDIAN MOBILE NUMBER OR +91 FOLLOWED BY 10 DIGITS. EXAMPLE: 9876543210 OR +919876543210.'
        );
    END IF;

    IF NOT REGEXP_LIKE(
        TRIM(P_PHONE),
        '^(\+91[6-9][0-9]{9}|[6-9][0-9]{9})$'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'INVALID PHONE NUMBER. ENTER A VALID 10-DIGIT INDIAN MOBILE NUMBER STARTING WITH 6, 7, 8 OR 9, OR USE +91 FOLLOWED BY THE 10-DIGIT NUMBER. EXAMPLE: 9876543210 OR +919876543210.'
        );
    END IF;

    ------------------------------------------------
    -- 11. NORMALIZE PHONE NUMBER
    ------------------------------------------------

    IF SUBSTR(TRIM(P_PHONE), 1, 3) = '+91' THEN
        V_VALID_PHONE := SUBSTR(TRIM(P_PHONE), 4);
    ELSE
        V_VALID_PHONE := TRIM(P_PHONE);
    END IF;

    ------------------------------------------------
    -- 12. CHECK WHETHER TRAINER EXISTS
    ------------------------------------------------

    BEGIN
        SELECT FIRST_NAME,
               LAST_NAME,
               SPECIALIZATION,
               PHONE,
               STATUS
        INTO V_OLD_FIRST_NAME,
             V_OLD_LAST_NAME,
             V_OLD_SPECIALIZATION,
             V_OLD_PHONE,
             V_OLD_STATUS
        FROM TRAINERS_GM
        WHERE TRAINER_ID = P_TRAINER_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20010,
                'TRAINER ID ' || P_TRAINER_ID ||
                ' DOES NOT EXIST.'
            );
    END;

    ------------------------------------------------
    -- 13. CHECK DUPLICATE PHONE NUMBER
    ------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM TRAINERS_GM
    WHERE REGEXP_REPLACE(TRIM(PHONE), '^\+91', '') =
          V_VALID_PHONE
      AND TRAINER_ID <> P_TRAINER_ID;

    IF V_COUNT > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'PHONE NUMBER ALREADY EXISTS.' ||
            CHR(10) ||
            'PHONE NUMBER: ' || V_VALID_PHONE ||
            CHR(10) ||
            'PLEASE ENTER A DIFFERENT PHONE NUMBER.'
        );
    END IF;

    ------------------------------------------------
    -- 14. CHECK WHETHER ALL DETAILS ARE UNCHANGED
    ------------------------------------------------

    IF UPPER(TRIM(V_OLD_FIRST_NAME)) = UPPER(V_FIRST_NAME)
       AND UPPER(TRIM(V_OLD_LAST_NAME)) = UPPER(V_LAST_NAME)
       AND UPPER(TRIM(V_OLD_SPECIALIZATION)) =
           UPPER(V_VALID_SPECIALIZATION)
       AND REGEXP_REPLACE(TRIM(V_OLD_PHONE), '^\+91', '') =
           V_VALID_PHONE
    THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'NO CHANGES DETECTED. ENTER AT LEAST ONE DIFFERENT TRAINER DETAIL.'
        );
    END IF;

    ------------------------------------------------
    -- 15. UPDATE TRAINER DETAILS
    ------------------------------------------------

    UPDATE TRAINERS_GM
    SET FIRST_NAME = V_FIRST_NAME,
        LAST_NAME = V_LAST_NAME,
        SPECIALIZATION = V_VALID_SPECIALIZATION,
        PHONE = V_VALID_PHONE
    WHERE TRAINER_ID = P_TRAINER_ID;

    ------------------------------------------------
    -- 16. SUCCESS OUTPUT WITH OLD AND NEW VALUES
    ------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('   TRAINER DETAILS UPDATED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('========================================');

    DBMS_OUTPUT.PUT_LINE('TRAINER ID : ' || P_TRAINER_ID);

    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'OLD TRAINER DETAILS:');

    DBMS_OUTPUT.PUT_LINE('FIRST NAME     : ' || V_OLD_FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('LAST NAME      : ' || V_OLD_LAST_NAME);
    DBMS_OUTPUT.PUT_LINE('SPECIALIZATION : ' || V_OLD_SPECIALIZATION);
    DBMS_OUTPUT.PUT_LINE('PHONE NUMBER   : ' || V_OLD_PHONE);
    DBMS_OUTPUT.PUT_LINE('STATUS         : ' || V_OLD_STATUS);

    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'NEW TRAINER DETAILS:');

    DBMS_OUTPUT.PUT_LINE('FIRST NAME     : ' || V_FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('LAST NAME      : ' || V_LAST_NAME);
    DBMS_OUTPUT.PUT_LINE('SPECIALIZATION : ' || V_VALID_SPECIALIZATION);
    DBMS_OUTPUT.PUT_LINE('PHONE NUMBER   : ' || V_VALID_PHONE);
    DBMS_OUTPUT.PUT_LINE('STATUS         : ' || V_OLD_STATUS);

    DBMS_OUTPUT.PUT_LINE('========================================');

    DISPLAY_AVAILABLE_TRAINERS;

EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN
        DISPLAY_ERROR(
            'DUPLICATE PHONE NUMBER OR ANOTHER UNIQUE VALUE ALREADY EXISTS.'
        );

    WHEN OTHERS THEN
        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+: *',
            ''
        );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END;

PROCEDURE DELETE_TRAINER_GM
(
    P_TRAINER_ID IN VARCHAR2
)
AS
    V_TRAINER_ID        NUMBER;
    V_STATUS            VARCHAR2(20);
    V_CLASS_COUNT       NUMBER := 0;
    V_BOOKING_COUNT     NUMBER := 0;
    V_ERROR_MESSAGE     VARCHAR2(2000);
    V_SAVEPOINT_CREATED BOOLEAN := FALSE;

    --------------------------------------------------
    -- DISPLAY AVAILABLE TRAINER DETAILS
    --------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_TRAINERS
    AS
        V_AVAILABLE_COUNT NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE TRAINER DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+----------------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '| TRAINER_ID | FIRST_NAME      | LAST_NAME       | SPECIALIZATION       | PHONE        | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+----------------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT TRAINER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   SPECIALIZATION,
                   PHONE,
                   STATUS
            FROM TRAINERS_GM
            ORDER BY TRAINER_ID
        )
        LOOP
            V_AVAILABLE_COUNT := V_AVAILABLE_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' || LPAD(TO_CHAR(R.TRAINER_ID),10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.FIRST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.LAST_NAME,' '),1,15),15) || ' | ' ||
                RPAD(SUBSTR(NVL(R.SPECIALIZATION,' '),1,20),20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.PHONE,' '),1,12),12) || ' | ' ||
                RPAD(NVL(R.STATUS,' '),10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------------+-----------------+----------------------+--------------+------------+'
        );

        IF V_AVAILABLE_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO TRAINER DETAILS AVAILABLE.');
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE TRAINERS: ' || V_AVAILABLE_COUNT
        );

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE(
                'UNABLE TO DISPLAY AVAILABLE TRAINER DETAILS.'
            );
    END DISPLAY_AVAILABLE_TRAINERS;


    --------------------------------------------------
    -- COMMON ERROR DISPLAY FORMAT
    --------------------------------------------------

    PROCEDURE DISPLAY_ERROR
    (
        P_MESSAGE IN VARCHAR2
    )
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('    TRAINER DEACTIVATION FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_TRAINERS;

        DBMS_OUTPUT.PUT_LINE('========================================');
    END DISPLAY_ERROR;


BEGIN

    --------------------------------------------------
    -- 1. VALIDATE TRAINER ID
    --------------------------------------------------

    IF P_TRAINER_ID IS NULL OR TRIM(P_TRAINER_ID) IS NULL THEN
        DISPLAY_ERROR('TRAINER ID CANNOT BE NULL.');
        RETURN;
    END IF;

    IF NOT REGEXP_LIKE(TRIM(P_TRAINER_ID), '^[0-9]+$') THEN
        DISPLAY_ERROR('TRAINER ID MUST CONTAIN NUMBERS ONLY.');
        RETURN;
    END IF;

    BEGIN
        V_TRAINER_ID := TO_NUMBER(TRIM(P_TRAINER_ID));
    EXCEPTION
        WHEN VALUE_ERROR THEN
            DISPLAY_ERROR(
                'INVALID TRAINER ID. ENTER A VALID WHOLE NUMBER.'
            );
            RETURN;
    END;

    IF V_TRAINER_ID <= 0 THEN
        DISPLAY_ERROR('TRAINER ID MUST BE GREATER THAN ZERO.');
        RETURN;
    END IF;


    --------------------------------------------------
    -- 2. CHECK TRAINER EXISTENCE AND FETCH OLD STATUS
    --------------------------------------------------

    BEGIN
        SELECT STATUS
        INTO V_STATUS
        FROM TRAINERS_GM
        WHERE TRAINER_ID = V_TRAINER_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR(
                'TRAINER ID ' || V_TRAINER_ID ||
                ' DOES NOT EXIST.'
            );
            RETURN;
    END;


    --------------------------------------------------
    -- 3. CHECK WHETHER TRAINER IS ALREADY INACTIVE
    --------------------------------------------------

    IF UPPER(TRIM(V_STATUS)) = 'INACTIVE' THEN
        DISPLAY_ERROR(
            'TRAINER ID ' || V_TRAINER_ID ||
            ' IS ALREADY INACTIVE.'
        );
        RETURN;
    END IF;


    --------------------------------------------------
    -- 4. CREATE SAVEPOINT
    --------------------------------------------------

    SAVEPOINT BEFORE_TRAINER_DEACTIVATION;
    V_SAVEPOINT_CREATED := TRUE;


    --------------------------------------------------
    -- 5. CANCEL BOOKINGS FOR ALL SCHEDULED CLASSES
    -- BELONGING TO THIS TRAINER
    --------------------------------------------------

    UPDATE BOOKINGS_GM B
    SET B.STATUS = 'Cancelled'
    WHERE UPPER(TRIM(B.STATUS)) = 'BOOKED'
      AND B.CLASS_ID IN
      (
          SELECT C.CLASS_ID
          FROM CLASS_SCHEDULE_GM C
          WHERE C.TRAINER_ID = V_TRAINER_ID
            AND UPPER(TRIM(C.STATUS)) = 'SCHEDULED'
      );

    V_BOOKING_COUNT := SQL%ROWCOUNT;


    --------------------------------------------------
    -- 6. CANCEL ALL SCHEDULED CLASSES
    -- BELONGING TO THIS TRAINER
    --------------------------------------------------

    UPDATE CLASS_SCHEDULE_GM
    SET STATUS = 'Cancelled',
        AVAILABLE_CAPACITY = CAPACITY
    WHERE TRAINER_ID = V_TRAINER_ID
      AND UPPER(TRIM(STATUS)) = 'SCHEDULED';

    V_CLASS_COUNT := SQL%ROWCOUNT;


    --------------------------------------------------
    -- 7. DEACTIVATE TRAINER
    --------------------------------------------------

    UPDATE TRAINERS_GM
    SET STATUS = 'Inactive'
    WHERE TRAINER_ID = V_TRAINER_ID;


    --------------------------------------------------
    -- 8. DISPLAY SUCCESS MESSAGE
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('       TRAINER DEACTIVATED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('TRAINER ID              : ' || V_TRAINER_ID);
    DBMS_OUTPUT.PUT_LINE('OLD STATUS              : ' || V_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW STATUS              : INACTIVE');
    DBMS_OUTPUT.PUT_LINE('TOTAL CLASSES CANCELLED : ' || V_CLASS_COUNT);
    DBMS_OUTPUT.PUT_LINE('TOTAL BOOKINGS CANCELLED: ' || V_BOOKING_COUNT);
    DBMS_OUTPUT.PUT_LINE('========================================');


EXCEPTION

    --------------------------------------------------
    -- 9. HANDLE UNEXPECTED ERRORS
    --------------------------------------------------

    WHEN OTHERS THEN

        IF V_SAVEPOINT_CREATED THEN
            ROLLBACK TO BEFORE_TRAINER_DEACTIVATION;
        END IF;

        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+: *',
            ''
        );

        DISPLAY_ERROR(
            'UNABLE TO DEACTIVATE TRAINER. ' ||
            V_ERROR_MESSAGE
        );

END DELETE_TRAINER_GM;

PROCEDURE INSERT_CLASS_SCHEDULE_GM
(
    P_CLASS_NAME IN VARCHAR2,
    P_TRAINER_ID IN VARCHAR2,
    P_CLASS_DATE IN VARCHAR2,
    P_START_TIME IN VARCHAR2,
    P_END_TIME   IN VARCHAR2,
    P_CAPACITY   IN VARCHAR2
)
AS
    V_CLASS_ID          NUMBER;
    V_TRAINER_ID        NUMBER;
    V_CAPACITY          NUMBER;
    V_CLASS_DATE        DATE;

    V_START_TIME        VARCHAR2(8);
    V_END_TIME          VARCHAR2(8);

    V_CLASS_NAME        VARCHAR2(100);
    V_SPECIALIZATION    VARCHAR2(50);

    V_MATCH_COUNT       NUMBER := 0;
    V_TRAINER_COUNT     NUMBER := 0;

    V_ERROR_MESSAGE     VARCHAR2(2000);

    PROCEDURE DISPLAY_AVAILABLE_TRAINERS
    IS
        V_TOTAL NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('AVAILABLE TRAINER DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+----------------------+----------------------+--------------+------------+'
        );
        DBMS_OUTPUT.PUT_LINE(
            '| TRAINER_ID | FIRST_NAME           | LAST_NAME            | SPECIALIZATION       | PHONE        | STATUS     |'
        );
        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+----------------------+----------------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT TRAINER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   SPECIALIZATION,
                   PHONE,
                   STATUS
            FROM TRAINERS_GM
            WHERE UPPER(TRIM(STATUS)) = 'ACTIVE'
            ORDER BY TRAINER_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' ||
                LPAD(TO_CHAR(R.TRAINER_ID), 10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.FIRST_NAME, ' '), 1, 20), 20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.LAST_NAME, ' '), 1, 20), 20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.SPECIALIZATION, ' '), 1, 20), 20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.PHONE, ' '), 1, 12), 12) || ' | ' ||
                RPAD(NVL(R.STATUS, ' '), 10) || ' |'
            );

            V_TOTAL := V_TOTAL + 1;
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+----------------------+----------------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE('TOTAL ACTIVE TRAINERS: ' || V_TOTAL);

        IF V_TOTAL = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO ACTIVE TRAINERS ARE AVAILABLE.');
        END IF;
    END DISPLAY_AVAILABLE_TRAINERS;


    PROCEDURE DISPLAY_ERROR(P_MESSAGE IN VARCHAR2)
    IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       CLASS INSERTION FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_TRAINERS;
    END DISPLAY_ERROR;


BEGIN

    -- 1. REQUIRED FIELD VALIDATIONS

    IF TRIM(P_CLASS_NAME) IS NULL THEN
        DISPLAY_ERROR(
            'CLASS NAME IS REQUIRED. PLEASE ENTER A CLASS NAME.'
        );
        RETURN;
    END IF;

    IF TRIM(P_TRAINER_ID) IS NULL THEN
        DISPLAY_ERROR(
            'TRAINER ID IS REQUIRED. PLEASE PROVIDE THE TRAINER ID.'
        );
        RETURN;
    END IF;

    IF TRIM(P_CLASS_DATE) IS NULL THEN
        DISPLAY_ERROR(
            'CLASS DATE IS REQUIRED. PLEASE ENTER THE DATE IN DD-MM-YYYY FORMAT.'
        );
        RETURN;
    END IF;

    IF TRIM(P_START_TIME) IS NULL THEN
        DISPLAY_ERROR(
            'START TIME IS REQUIRED. PLEASE ENTER THE TIME IN HH24:MI FORMAT.'
        );
        RETURN;
    END IF;

    IF TRIM(P_END_TIME) IS NULL THEN
        DISPLAY_ERROR(
            'END TIME IS REQUIRED. PLEASE ENTER THE TIME IN HH24:MI FORMAT.'
        );
        RETURN;
    END IF;

    IF TRIM(P_CAPACITY) IS NULL THEN
        DISPLAY_ERROR(
            'CLASS CAPACITY IS REQUIRED. PLEASE ENTER THE MAXIMUM PARTICIPANT COUNT.'
        );
        RETURN;
    END IF;


    -- 2. CLASS NAME VALIDATION

    IF NOT REGEXP_LIKE(
        TRIM(P_CLASS_NAME),
        '^[A-Za-z0-9]+([[:space:]][A-Za-z0-9]+)*$'
    ) THEN
        DISPLAY_ERROR(
            'INVALID CLASS NAME. ONLY LETTERS, NUMBERS AND SPACES ARE ALLOWED.'
        );
        RETURN;
    END IF;

    V_CLASS_NAME := INITCAP(LOWER(TRIM(P_CLASS_NAME)));


    -- 3. TRAINER ID VALIDATION

    IF NOT REGEXP_LIKE(TRIM(P_TRAINER_ID), '^[0-9]+$') THEN
        DISPLAY_ERROR(
            'INVALID TRAINER ID. PLEASE ENTER A VALID NUMERIC TRAINER ID.'
        );
        RETURN;
    END IF;

    V_TRAINER_ID := TO_NUMBER(TRIM(P_TRAINER_ID));

    IF V_TRAINER_ID <= 0 THEN
        DISPLAY_ERROR(
            'TRAINER ID MUST BE GREATER THAN ZERO.'
        );
        RETURN;
    END IF;


    -- 4. CAPACITY VALIDATION

    IF NOT REGEXP_LIKE(TRIM(P_CAPACITY), '^[0-9]+$') THEN
        DISPLAY_ERROR(
            'INVALID CAPACITY. PLEASE ENTER A POSITIVE WHOLE NUMBER.'
        );
        RETURN;
    END IF;

    V_CAPACITY := TO_NUMBER(TRIM(P_CAPACITY));

    IF V_CAPACITY <= 0 THEN
        DISPLAY_ERROR(
            'CLASS CAPACITY MUST BE GREATER THAN ZERO.'
        );
        RETURN;
    END IF;


    -- 5. CLASS DATE VALIDATION

    IF NOT REGEXP_LIKE(
        TRIM(P_CLASS_DATE),
        '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
    ) THEN
        DISPLAY_ERROR(
            'INVALID CLASS DATE. PLEASE USE DD-MM-YYYY FORMAT.'
        );
        RETURN;
    END IF;

    BEGIN
        V_CLASS_DATE := TO_DATE(
            TRIM(P_CLASS_DATE),
            'FXDD-MM-YYYY'
        );
    EXCEPTION
        WHEN OTHERS THEN
            DISPLAY_ERROR(
                'INVALID CLASS DATE. PLEASE ENTER A VALID CALENDAR DATE.'
            );
            RETURN;
    END;

    IF TRUNC(V_CLASS_DATE) < TRUNC(SYSDATE) THEN
        DISPLAY_ERROR(
            'PAST CLASS DATES ARE NOT ALLOWED. PLEASE ENTER A FUTURE DATE.'
        );
        RETURN;
    END IF;


    -- 6. START TIME VALIDATION

    IF NOT REGEXP_LIKE(
        TRIM(P_START_TIME),
        '^([0-1][0-9]|2[0-3]):[0-5][0-9]$'
    ) THEN
        DISPLAY_ERROR(
            'INVALID START TIME. PLEASE USE HH24:MI FORMAT.'
        );
        RETURN;
    END IF;

    V_START_TIME := TRIM(P_START_TIME);


    -- 7. END TIME VALIDATION

    IF NOT REGEXP_LIKE(
        TRIM(P_END_TIME),
        '^([0-1][0-9]|2[0-3]):[0-5][0-9]$'
    ) THEN
        DISPLAY_ERROR(
            'INVALID END TIME. PLEASE USE HH24:MI FORMAT.'
        );
        RETURN;
    END IF;

    V_END_TIME := TRIM(P_END_TIME);


    -- 8. CLASS OPERATING HOURS VALIDATION

    IF V_START_TIME < '06:00'
       OR V_END_TIME > '22:00' THEN

        DISPLAY_ERROR(
            'CLASSES MUST BE SCHEDULED BETWEEN 06:00 AND 22:00.'
        );
        RETURN;
    END IF;

    IF V_START_TIME >= V_END_TIME THEN
        DISPLAY_ERROR(
            'END TIME MUST BE LATER THAN START TIME.'
        );
        RETURN;
    END IF;


    -- 9. SAME-DAY START TIME VALIDATION

    IF TRUNC(V_CLASS_DATE) = TRUNC(SYSDATE)
       AND V_START_TIME <= TO_CHAR(SYSDATE, 'HH24:MI') THEN

        DISPLAY_ERROR(
            'CLASS START TIME HAS ALREADY PASSED. PLEASE SELECT A FUTURE TIME.'
        );
        RETURN;
    END IF;


    -- 10. AUTOMATIC SPECIALIZATION DETECTION

    V_SPECIALIZATION := NULL;
    V_MATCH_COUNT := 0;

    IF INSTR(UPPER(V_CLASS_NAME), 'YOGA') > 0 THEN
        V_SPECIALIZATION := 'Yoga';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'STRENGTH') > 0 THEN
        V_SPECIALIZATION := 'Strength Training';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'CARDIO') > 0 THEN
        V_SPECIALIZATION := 'Cardio';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'PILATES') > 0 THEN
        V_SPECIALIZATION := 'Pilates';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'CROSSFIT') > 0 THEN
        V_SPECIALIZATION := 'Crossfit';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'SPINNING') > 0 THEN
        V_SPECIALIZATION := 'Spinning';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'BOXING') > 0 THEN
        V_SPECIALIZATION := 'Boxing';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'ZUMBA') > 0 THEN
        V_SPECIALIZATION := 'Zumba';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'FUNCTIONAL') > 0 THEN
        V_SPECIALIZATION := 'Functional Training';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    -- FITNESS IS USED ONLY WHEN NO OTHER SPECIALIZATION MATCHES

    IF V_MATCH_COUNT = 0
       AND INSTR(UPPER(V_CLASS_NAME), 'FITNESS') > 0 THEN

        V_SPECIALIZATION := 'Fitness Training';
        V_MATCH_COUNT := 1;
    END IF;

    IF V_MATCH_COUNT = 0 THEN
        DISPLAY_ERROR(
            'CLASS NAME MUST CONTAIN A VALID SPECIALIZATION KEYWORD: ' ||
            'YOGA, STRENGTH, CARDIO, PILATES, CROSSFIT, SPINNING, ' ||
            'BOXING, ZUMBA, FUNCTIONAL OR FITNESS.'
        );
        RETURN;
    END IF;

    IF V_MATCH_COUNT > 1 THEN
        DISPLAY_ERROR(
            'CLASS NAME CONTAINS MULTIPLE SPECIALIZATION KEYWORDS. ' ||
            'PLEASE ENTER A CLASS NAME WITH ONLY ONE SPECIALIZATION.'
        );
        RETURN;
    END IF;


    -- 11. TRAINER EXISTENCE VALIDATION

    SELECT COUNT(*)
    INTO V_TRAINER_COUNT
    FROM TRAINERS_GM
    WHERE TRAINER_ID = V_TRAINER_ID;

    IF V_TRAINER_COUNT = 0 THEN
        DISPLAY_ERROR(
            'TRAINER ID DOES NOT EXIST. PLEASE SELECT AN AVAILABLE TRAINER.'
        );
        RETURN;
    END IF;


    -- 12. TRAINER ACTIVE STATUS VALIDATION

    SELECT COUNT(*)
    INTO V_TRAINER_COUNT
    FROM TRAINERS_GM
    WHERE TRAINER_ID = V_TRAINER_ID
      AND UPPER(TRIM(STATUS)) = 'ACTIVE';

    IF V_TRAINER_COUNT = 0 THEN
        DISPLAY_ERROR(
            'SELECTED TRAINER IS INACTIVE. PLEASE SELECT AN ACTIVE TRAINER.'
        );
        RETURN;
    END IF;


    -- 13. TRAINER SPECIALIZATION VALIDATION

    SELECT COUNT(*)
    INTO V_TRAINER_COUNT
    FROM TRAINERS_GM
    WHERE TRAINER_ID = V_TRAINER_ID
      AND UPPER(TRIM(STATUS)) = 'ACTIVE'
      AND UPPER(TRIM(SPECIALIZATION)) =
          UPPER(TRIM(V_SPECIALIZATION));

    IF V_TRAINER_COUNT = 0 THEN
        DISPLAY_ERROR(
            'TRAINER SPECIALIZATION DOES NOT MATCH THE CLASS SPECIALIZATION. ' ||
            'REQUIRED SPECIALIZATION: ' || V_SPECIALIZATION || '.'
        );
        RETURN;
    END IF;


    -- 14. TRAINER SCHEDULE OVERLAP VALIDATION
    -- SUBSTR SUPPORTS HH24:MI AND HH24:MI:SS

    FOR R IN
    (
        SELECT CLASS_ID,
               CLASS_NAME,
               START_TIME,
               END_TIME,
               STATUS
        FROM CLASS_SCHEDULE_GM
        WHERE TRAINER_ID = V_TRAINER_ID
          AND TRUNC(CLASS_DATE) = TRUNC(V_CLASS_DATE)
          AND UPPER(TRIM(STATUS)) NOT IN ('CANCELLED', 'COMPLETED')
        ORDER BY SUBSTR(TRIM(START_TIME), 1, 5)
    )
    LOOP
        IF V_START_TIME < SUBSTR(TRIM(R.END_TIME), 1, 5)
           AND V_END_TIME > SUBSTR(TRIM(R.START_TIME), 1, 5) THEN

            DISPLAY_ERROR(
                'TRAINER ALREADY HAS A CLASS SCHEDULED DURING THIS TIME. ' ||
                'CONFLICTING CLASS ID: ' || R.CLASS_ID ||
                ', CLASS NAME: ' || R.CLASS_NAME ||
                ', TIME: ' || R.START_TIME || ' TO ' || R.END_TIME || '.'
            );
            RETURN;
        END IF;
    END LOOP;


    -- 15. INSERT CLASS SCHEDULE

    INSERT INTO CLASS_SCHEDULE_GM
    (
        CLASS_ID,
        CLASS_NAME,
        TRAINER_ID,
        SPECIALIZATION,
        CLASS_DATE,
        START_TIME,
        END_TIME,
        CAPACITY,
        AVAILABLE_CAPACITY,
        STATUS
    )
    VALUES
    (
        CLASS_ID_SEQ.NEXTVAL,
        V_CLASS_NAME,
        V_TRAINER_ID,
        V_SPECIALIZATION,
        V_CLASS_DATE,
        V_START_TIME,
        V_END_TIME,
        V_CAPACITY,
        V_CAPACITY,
        'Scheduled'
    )
    RETURNING CLASS_ID INTO V_CLASS_ID;


    -- 16. SUCCESS MESSAGE

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('       CLASS INSERTED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('========================================');

    DBMS_OUTPUT.PUT_LINE('CLASS ID          : ' || V_CLASS_ID);
    DBMS_OUTPUT.PUT_LINE('CLASS NAME        : ' || V_CLASS_NAME);
    DBMS_OUTPUT.PUT_LINE('TRAINER ID        : ' || V_TRAINER_ID);
    DBMS_OUTPUT.PUT_LINE('SPECIALIZATION    : ' || V_SPECIALIZATION);
    DBMS_OUTPUT.PUT_LINE('CLASS DATE        : ' || TO_CHAR(V_CLASS_DATE, 'DD-MON-YYYY'));
    DBMS_OUTPUT.PUT_LINE('START TIME        : ' || V_START_TIME);
    DBMS_OUTPUT.PUT_LINE('END TIME          : ' || V_END_TIME);
    DBMS_OUTPUT.PUT_LINE('CAPACITY          : ' || V_CAPACITY);
    DBMS_OUTPUT.PUT_LINE('AVAILABLE CAPACITY: ' || V_CAPACITY);
    DBMS_OUTPUT.PUT_LINE('STATUS            : Scheduled');

    DBMS_OUTPUT.PUT_LINE('========================================');


EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DISPLAY_ERROR(
            'DUPLICATE CLASS DETAILS FOUND. PLEASE CHECK THE CLASS INFORMATION.'
        );

    WHEN VALUE_ERROR THEN
        DISPLAY_ERROR(
            'INVALID DATA FORMAT. PLEASE CHECK THE VALUES ENTERED.'
        );

    WHEN OTHERS THEN
        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            'ORA-[0-9]+:\s*',
            ''
        );

        DISPLAY_ERROR(
            'UNEXPECTED ERROR OCCURRED. ' || V_ERROR_MESSAGE
        );

END INSERT_CLASS_SCHEDULE_GM;

PROCEDURE UPDATE_CLASS_SCHEDULE_GM
(
    P_CLASS_ID       IN VARCHAR2,
    P_CLASS_NAME     IN VARCHAR2,
    P_TRAINER_ID     IN VARCHAR2,
    P_CLASS_DATE     IN VARCHAR2,
    P_START_TIME     IN VARCHAR2,
    P_END_TIME       IN VARCHAR2,
    P_CAPACITY       IN VARCHAR2,
    P_NEW_CLASS_ID   IN VARCHAR2,
    P_STATUS         IN VARCHAR2
)
AS
    V_CLASS_ID               NUMBER;
    V_TRAINER_ID             NUMBER;
    V_CAPACITY               NUMBER;
    V_BOOKED_COUNT           NUMBER;
    V_AVAILABLE_CAPACITY     NUMBER;
    V_OVERLAP_COUNT          NUMBER;

    V_OLD_CLASS_NAME         VARCHAR2(100);
    V_OLD_TRAINER_ID         NUMBER;
    V_OLD_CLASS_DATE         DATE;
    V_OLD_START_TIME         VARCHAR2(8);
    V_OLD_END_TIME           VARCHAR2(8);
    V_OLD_CAPACITY           NUMBER;
    V_OLD_AVAILABLE          NUMBER;
    V_OLD_SPECIALIZATION     VARCHAR2(50);
    V_OLD_STATUS             VARCHAR2(15);

    V_SPECIALIZATION         VARCHAR2(50);
    V_MATCH_COUNT            NUMBER := 0;

    V_CLASS_NAME             VARCHAR2(100);
    V_TRAINER_STATUS         VARCHAR2(10);
    V_TRAINER_SPECIALIZATION VARCHAR2(50);

    V_ERROR_MESSAGE          VARCHAR2(2000);
    V_TOTAL                  NUMBER := 0;

    PROCEDURE DISPLAY_AVAILABLE_CLASSES
    IS
    BEGIN
        V_TOTAL := 0;

        DBMS_OUTPUT.PUT_LINE('AVAILABLE CLASS SCHEDULE DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+------------+----------------------+------------+-------------+-----------+----------+--------------------+------------+'
        );
        DBMS_OUTPUT.PUT_LINE(
            '| CLASS_ID   | CLASS_NAME           | TRAINER_ID | SPECIALIZATION       | CLASS_DATE | START_TIME  | END_TIME  | CAPACITY | AVAILABLE_CAPACITY | STATUS     |'
        );
        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+------------+----------------------+------------+-------------+-----------+----------+--------------------+------------+'
        );

        FOR R IN
        (
            SELECT CLASS_ID,
                   CLASS_NAME,
                   TRAINER_ID,
                   SPECIALIZATION,
                   CLASS_DATE,
                   START_TIME,
                   END_TIME,
                   CAPACITY,
                   AVAILABLE_CAPACITY,
                   STATUS
            FROM CLASS_SCHEDULE_GM
            ORDER BY CLASS_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' ||
                LPAD(TO_CHAR(R.CLASS_ID), 10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.CLASS_NAME, ' '), 1, 20), 20) || ' | ' ||
                LPAD(TO_CHAR(R.TRAINER_ID), 10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.SPECIALIZATION, ' '), 1, 20), 20) || ' | ' ||
                RPAD(NVL(TO_CHAR(R.CLASS_DATE, 'DD-MON-YYYY'), ' '), 10) || ' | ' ||
                RPAD(NVL(R.START_TIME, ' '), 11) || ' | ' ||
                RPAD(NVL(R.END_TIME, ' '), 9) || ' | ' ||
                LPAD(TO_CHAR(R.CAPACITY), 8) || ' | ' ||
                LPAD(TO_CHAR(R.AVAILABLE_CAPACITY), 18) || ' | ' ||
                RPAD(NVL(R.STATUS, ' '), 10) || ' |'
            );

            V_TOTAL := V_TOTAL + 1;
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+----------------------+------------+----------------------+------------+-------------+-----------+----------+--------------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            'TOTAL AVAILABLE CLASSES: ' || V_TOTAL
        );

        IF V_TOTAL = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'NO CLASS SCHEDULE RECORDS AVAILABLE.'
            );
        END IF;
    END DISPLAY_AVAILABLE_CLASSES;


    PROCEDURE DISPLAY_ERROR(P_MESSAGE IN VARCHAR2)
    IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       CLASS SCHEDULE UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_CLASSES;
    END DISPLAY_ERROR;


BEGIN

    -- 1. PREVENT CLASS ID MODIFICATION

    IF TRIM(P_NEW_CLASS_ID) IS NOT NULL THEN
        DISPLAY_ERROR('CLASS ID CANNOT BE UPDATED.');
        RETURN;
    END IF;


    -- 2. PREVENT STATUS MODIFICATION

    IF TRIM(P_STATUS) IS NOT NULL THEN
        DISPLAY_ERROR(
            'CLASS STATUS CANNOT BE UPDATED THROUGH THIS PROCEDURE.'
        );
        RETURN;
    END IF;


    -- 3. PREVENT DATE AND TIME MODIFICATION

    IF TRIM(P_CLASS_DATE) IS NOT NULL THEN
        DISPLAY_ERROR('CLASS DATE CANNOT BE UPDATED.');
        RETURN;
    END IF;

    IF TRIM(P_START_TIME) IS NOT NULL THEN
        DISPLAY_ERROR('CLASS START TIME CANNOT BE UPDATED.');
        RETURN;
    END IF;

    IF TRIM(P_END_TIME) IS NOT NULL THEN
        DISPLAY_ERROR('CLASS END TIME CANNOT BE UPDATED.');
        RETURN;
    END IF;


    -- 4. VALIDATE CLASS ID

    IF TRIM(P_CLASS_ID) IS NULL THEN
        DISPLAY_ERROR('CLASS ID IS REQUIRED.');
        RETURN;
    END IF;

    IF NOT REGEXP_LIKE(TRIM(P_CLASS_ID), '^[0-9]+$') THEN
        DISPLAY_ERROR(
            'INVALID CLASS ID. ONLY NUMBERS ARE ALLOWED.'
        );
        RETURN;
    END IF;

    V_CLASS_ID := TO_NUMBER(TRIM(P_CLASS_ID));

    IF V_CLASS_ID <= 0 THEN
        DISPLAY_ERROR(
            'CLASS ID MUST BE GREATER THAN ZERO.'
        );
        RETURN;
    END IF;


    -- 5. VALIDATE EXPLICITLY PROVIDED CLASS NAME

    IF P_CLASS_NAME IS NULL THEN
        DISPLAY_ERROR(
            'CLASS NAME CANNOT BE EMPTY. PLEASE ENTER A VALUE.'
        );
        RETURN;
    END IF;

    IF P_CLASS_NAME <> '##NOT_PROVIDED##'
       AND TRIM(P_CLASS_NAME) IS NULL THEN

        DISPLAY_ERROR(
            'CLASS NAME CANNOT BE EMPTY. PLEASE ENTER A VALUE.'
        );
        RETURN;
    END IF;


    -- 6. CHECK WHETHER ANY ALLOWED FIELD IS PROVIDED

    IF P_CLASS_NAME = '##NOT_PROVIDED##'
       AND TRIM(P_TRAINER_ID) IS NULL
       AND TRIM(P_CAPACITY) IS NULL THEN

        DISPLAY_ERROR(
            'PROVIDE AT LEAST ONE FIELD TO UPDATE: ' ||
            'CLASS NAME, TRAINER ID OR CAPACITY.'
        );
        RETURN;
    END IF;


    -- 7. FETCH EXISTING CLASS DETAILS

    BEGIN
        SELECT
            CLASS_NAME,
            TRAINER_ID,
            CLASS_DATE,
            START_TIME,
            END_TIME,
            CAPACITY,
            AVAILABLE_CAPACITY,
            SPECIALIZATION,
            STATUS
        INTO
            V_OLD_CLASS_NAME,
            V_OLD_TRAINER_ID,
            V_OLD_CLASS_DATE,
            V_OLD_START_TIME,
            V_OLD_END_TIME,
            V_OLD_CAPACITY,
            V_OLD_AVAILABLE,
            V_OLD_SPECIALIZATION,
            V_OLD_STATUS
        FROM CLASS_SCHEDULE_GM
        WHERE CLASS_ID = V_CLASS_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR(
                'CLASS ID ' || V_CLASS_ID || ' DOES NOT EXIST.'
            );
            RETURN;
    END;


    -- 8. VALIDATE CLASS STATUS

    IF NVL(UPPER(TRIM(V_OLD_STATUS)), 'UNKNOWN') <> 'SCHEDULED' THEN
        DISPLAY_ERROR(
            'ONLY SCHEDULED CLASSES CAN BE UPDATED. CURRENT STATUS: ' ||
            NVL(V_OLD_STATUS, 'UNKNOWN')
        );
        RETURN;
    END IF;


    -- 9. RETAIN OLD VALUES WHEN INPUT IS NOT PROVIDED

    V_CLASS_NAME := V_OLD_CLASS_NAME;
    V_TRAINER_ID := V_OLD_TRAINER_ID;
    V_CAPACITY := V_OLD_CAPACITY;


    -- 10. VALIDATE CLASS NAME

    IF P_CLASS_NAME <> '##NOT_PROVIDED##' THEN

        IF NOT REGEXP_LIKE(
            TRIM(P_CLASS_NAME),
            '^[A-Za-z0-9]+([[:space:]][A-Za-z0-9]+)*$'
        ) THEN
            DISPLAY_ERROR(
                'INVALID CLASS NAME. ONLY LETTERS, NUMBERS AND SPACES ARE ALLOWED.'
            );
            RETURN;
        END IF;

        V_CLASS_NAME := INITCAP(LOWER(TRIM(P_CLASS_NAME)));

    END IF;


    -- 11. VALIDATE TRAINER ID

    IF TRIM(P_TRAINER_ID) IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_TRAINER_ID), '^[0-9]+$') THEN
            DISPLAY_ERROR(
                'INVALID TRAINER ID. ONLY NUMBERS ARE ALLOWED.'
            );
            RETURN;
        END IF;

        V_TRAINER_ID := TO_NUMBER(TRIM(P_TRAINER_ID));

        IF V_TRAINER_ID <= 0 THEN
            DISPLAY_ERROR(
                'TRAINER ID MUST BE GREATER THAN ZERO.'
            );
            RETURN;
        END IF;

    END IF;


    -- 12. VALIDATE CAPACITY

    IF TRIM(P_CAPACITY) IS NOT NULL THEN

        IF NOT REGEXP_LIKE(TRIM(P_CAPACITY), '^[0-9]+$') THEN
            DISPLAY_ERROR(
                'INVALID CAPACITY. ONLY WHOLE NUMBERS ARE ALLOWED.'
            );
            RETURN;
        END IF;

        V_CAPACITY := TO_NUMBER(TRIM(P_CAPACITY));

        IF V_CAPACITY <= 0 THEN
            DISPLAY_ERROR(
                'CLASS CAPACITY MUST BE GREATER THAN ZERO.'
            );
            RETURN;
        END IF;

    END IF;


    -- 13. AUTOMATICALLY DETECT SPECIALIZATION FROM FINAL CLASS NAME

    V_SPECIALIZATION := NULL;
    V_MATCH_COUNT := 0;

    IF INSTR(UPPER(V_CLASS_NAME), 'YOGA') > 0 THEN
        V_SPECIALIZATION := 'Yoga';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'STRENGTH') > 0 THEN
        V_SPECIALIZATION := 'Strength Training';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'CARDIO') > 0 THEN
        V_SPECIALIZATION := 'Cardio';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'PILATES') > 0 THEN
        V_SPECIALIZATION := 'Pilates';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'CROSSFIT') > 0 THEN
        V_SPECIALIZATION := 'Crossfit';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'SPINNING') > 0 THEN
        V_SPECIALIZATION := 'Spinning';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'BOXING') > 0 THEN
        V_SPECIALIZATION := 'Boxing';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'ZUMBA') > 0 THEN
        V_SPECIALIZATION := 'Zumba';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    IF INSTR(UPPER(V_CLASS_NAME), 'FUNCTIONAL') > 0 THEN
        V_SPECIALIZATION := 'Functional Training';
        V_MATCH_COUNT := V_MATCH_COUNT + 1;
    END IF;

    -- FITNESS IS USED ONLY IF NO OTHER SPECIALIZATION MATCHES

    IF V_MATCH_COUNT = 0
       AND INSTR(UPPER(V_CLASS_NAME), 'FITNESS') > 0 THEN

        V_SPECIALIZATION := 'Fitness Training';
        V_MATCH_COUNT := 1;
    END IF;

    IF V_MATCH_COUNT = 0 THEN
        DISPLAY_ERROR(
            'CLASS NAME MUST CONTAIN A VALID SPECIALIZATION KEYWORD: ' ||
            'YOGA, STRENGTH, CARDIO, PILATES, CROSSFIT, SPINNING, ' ||
            'BOXING, ZUMBA, FUNCTIONAL OR FITNESS.'
        );
        RETURN;
    END IF;

    IF V_MATCH_COUNT > 1 THEN
        DISPLAY_ERROR(
            'CLASS NAME CONTAINS MULTIPLE SPECIALIZATION KEYWORDS. ' ||
            'PLEASE ENTER A CLASS NAME WITH ONLY ONE SPECIALIZATION.'
        );
        RETURN;
    END IF;


    -- 14. COUNT CURRENT BOOKED BOOKINGS

    SELECT COUNT(*)
    INTO V_BOOKED_COUNT
    FROM BOOKINGS_GM
    WHERE CLASS_ID = V_CLASS_ID
      AND UPPER(TRIM(STATUS)) = 'BOOKED';


    -- 15. CAPACITY CANNOT BE LESS THAN BOOKED COUNT

    IF V_CAPACITY < V_BOOKED_COUNT THEN
        DISPLAY_ERROR(
            'CAPACITY CANNOT BE LESS THAN EXISTING BOOKED MEMBERS. ' ||
            'CURRENT BOOKED MEMBERS: ' || V_BOOKED_COUNT ||
            ', REQUESTED CAPACITY: ' || V_CAPACITY
        );
        RETURN;
    END IF;


    -- 16. VALIDATE TRAINER EXISTENCE

    BEGIN
        SELECT STATUS,
               SPECIALIZATION
        INTO V_TRAINER_STATUS,
             V_TRAINER_SPECIALIZATION
        FROM TRAINERS_GM
        WHERE TRAINER_ID = V_TRAINER_ID;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR(
                'TRAINER ID ' || V_TRAINER_ID || ' DOES NOT EXIST.'
            );
            RETURN;
    END;


    -- 17. VALIDATE TRAINER STATUS

    IF NVL(UPPER(TRIM(V_TRAINER_STATUS)), 'UNKNOWN') <> 'ACTIVE' THEN
        DISPLAY_ERROR(
            'INACTIVE TRAINER CANNOT BE ASSIGNED TO A CLASS.'
        );
        RETURN;
    END IF;


    -- 18. VALIDATE TRAINER SPECIALIZATION

    IF UPPER(TRIM(V_TRAINER_SPECIALIZATION))
       <> UPPER(TRIM(V_SPECIALIZATION)) THEN

        DISPLAY_ERROR(
            'TRAINER SPECIALIZATION DOES NOT MATCH CLASS SPECIALIZATION. ' ||
            'REQUIRED: ' || V_SPECIALIZATION ||
            ', TRAINER SPECIALIZATION: ' || V_TRAINER_SPECIALIZATION
        );
        RETURN;
    END IF;


    -- 19. CHECK TRAINER SCHEDULE OVERLAP
    -- SUPPORTS HH24:MI AND HH24:MI:SS

    SELECT COUNT(*)
    INTO V_OVERLAP_COUNT
    FROM CLASS_SCHEDULE_GM
    WHERE TRAINER_ID = V_TRAINER_ID
      AND TRUNC(CLASS_DATE) = TRUNC(V_OLD_CLASS_DATE)
      AND UPPER(TRIM(STATUS)) = 'SCHEDULED'
      AND CLASS_ID <> V_CLASS_ID
      AND SUBSTR(TRIM(START_TIME), 1, 5)
          < SUBSTR(TRIM(V_OLD_END_TIME), 1, 5)
      AND SUBSTR(TRIM(END_TIME), 1, 5)
          > SUBSTR(TRIM(V_OLD_START_TIME), 1, 5);

    IF V_OVERLAP_COUNT > 0 THEN
        DISPLAY_ERROR(
            'TRAINER ALREADY HAS ANOTHER SCHEDULED CLASS ' ||
            'DURING THIS TIME SLOT.'
        );
        RETURN;
    END IF;


    -- 20. CHECK WHETHER ANY VALUE HAS CHANGED

    IF UPPER(TRIM(V_OLD_CLASS_NAME)) = UPPER(TRIM(V_CLASS_NAME))
       AND V_OLD_TRAINER_ID = V_TRAINER_ID
       AND V_OLD_CAPACITY = V_CAPACITY
       AND UPPER(TRIM(V_OLD_SPECIALIZATION)) =
           UPPER(TRIM(V_SPECIALIZATION)) THEN

        DISPLAY_ERROR(
            'ALL CLASS DETAILS ARE ALREADY UP TO DATE. NO CHANGES FOUND.'
        );
        RETURN;
    END IF;


    -- 21. CALCULATE AVAILABLE CAPACITY

    V_AVAILABLE_CAPACITY := V_CAPACITY - V_BOOKED_COUNT;


    -- 22. UPDATE ALLOWED FIELDS

    UPDATE CLASS_SCHEDULE_GM
    SET
        CLASS_NAME = V_CLASS_NAME,
        TRAINER_ID = V_TRAINER_ID,
        SPECIALIZATION = V_SPECIALIZATION,
        CAPACITY = V_CAPACITY,
        AVAILABLE_CAPACITY = V_AVAILABLE_CAPACITY
    WHERE CLASS_ID = V_CLASS_ID;


    -- 23. DISPLAY OLD AND NEW DETAILS

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================'
    );
    DBMS_OUTPUT.PUT_LINE(
        '                 CLASS SCHEDULE UPDATED SUCCESSFULLY'
    );
    DBMS_OUTPUT.PUT_LINE(
        '================================================================================'
    );

    DBMS_OUTPUT.PUT_LINE('CLASS ID              : ' || V_CLASS_ID);
    DBMS_OUTPUT.PUT_LINE('CLASS STATUS          : ' || V_OLD_STATUS);

    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('OLD CLASS DETAILS');
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------------');

    DBMS_OUTPUT.PUT_LINE('CLASS NAME            : ' || V_OLD_CLASS_NAME);
    DBMS_OUTPUT.PUT_LINE('TRAINER ID            : ' || V_OLD_TRAINER_ID);
    DBMS_OUTPUT.PUT_LINE('SPECIALIZATION        : ' || V_OLD_SPECIALIZATION);
    DBMS_OUTPUT.PUT_LINE('CLASS DATE            : ' || TO_CHAR(V_OLD_CLASS_DATE, 'DD-MM-YYYY'));
    DBMS_OUTPUT.PUT_LINE('START TIME            : ' || V_OLD_START_TIME);
    DBMS_OUTPUT.PUT_LINE('END TIME              : ' || V_OLD_END_TIME);
    DBMS_OUTPUT.PUT_LINE('CAPACITY              : ' || V_OLD_CAPACITY);
    DBMS_OUTPUT.PUT_LINE('AVAILABLE CAPACITY    : ' || V_OLD_AVAILABLE);

    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('NEW CLASS DETAILS');
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------------');

    DBMS_OUTPUT.PUT_LINE('CLASS NAME            : ' || V_CLASS_NAME);
    DBMS_OUTPUT.PUT_LINE('TRAINER ID            : ' || V_TRAINER_ID);
    DBMS_OUTPUT.PUT_LINE('SPECIALIZATION        : ' || V_SPECIALIZATION);
    DBMS_OUTPUT.PUT_LINE('CLASS DATE            : ' || TO_CHAR(V_OLD_CLASS_DATE, 'DD-MM-YYYY'));
    DBMS_OUTPUT.PUT_LINE('START TIME            : ' || V_OLD_START_TIME);
    DBMS_OUTPUT.PUT_LINE('END TIME              : ' || V_OLD_END_TIME);
    DBMS_OUTPUT.PUT_LINE('CAPACITY              : ' || V_CAPACITY);
    DBMS_OUTPUT.PUT_LINE('BOOKED MEMBERS        : ' || V_BOOKED_COUNT);
    DBMS_OUTPUT.PUT_LINE('AVAILABLE CAPACITY    : ' || V_AVAILABLE_CAPACITY);

    DBMS_OUTPUT.PUT_LINE(
        '================================================================================'
    );


EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DISPLAY_ERROR('DUPLICATE CLASS DETAILS FOUND.');

    WHEN OTHERS THEN
        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+: *',
            ''
        );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END UPDATE_CLASS_SCHEDULE_GM;

PROCEDURE DELETE_CLASS_SCHEDULE_GM
(
    P_CLASS_ID IN VARCHAR2
)
AS
    V_CLASS_ID          NUMBER;
    V_CLASS_NAME        VARCHAR2(100);
    V_STATUS            VARCHAR2(20);
    V_CAPACITY          NUMBER;
    V_CANCELLED_COUNT   NUMBER := 0;
    V_ERROR_MESSAGE     VARCHAR2(2000);
    V_SAVEPOINT_CREATED BOOLEAN := FALSE;


    PROCEDURE DISPLAY_ERROR(P_MESSAGE IN VARCHAR2)
    IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       CLASS DELETE FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');
    END DISPLAY_ERROR;


    PROCEDURE DISPLAY_ALL_DETAILS
    IS
        V_COUNT NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');

        DBMS_OUTPUT.PUT_LINE(
            '+----------+----------------------+------------+----------------------+----------------------+------------+------------+------------+----------+-------------------+------------+'
        );
        DBMS_OUTPUT.PUT_LINE(
            '| CLASS_ID | CLASS_NAME           | TRAINER_ID | TRAINER_NAME         | SPECIALIZATION       | CLASS_DATE | START_TIME | END_TIME   | CAPACITY | AVAILABLE_CAPACITY | STATUS     |'
        );
        DBMS_OUTPUT.PUT_LINE(
            '+----------+----------------------+------------+----------------------+----------------------+------------+------------+------------+----------+-------------------+------------+'
        );

        FOR R IN
        (
            SELECT
                C.CLASS_ID,
                C.CLASS_NAME,
                C.TRAINER_ID,
                T.FIRST_NAME || ' ' || T.LAST_NAME AS TRAINER_NAME,
                C.SPECIALIZATION,
                TO_CHAR(C.CLASS_DATE, 'DD-MM-YYYY') AS CLASS_DATE,
                C.START_TIME,
                C.END_TIME,
                C.CAPACITY,
                C.AVAILABLE_CAPACITY,
                C.STATUS
            FROM CLASS_SCHEDULE_GM C
            LEFT JOIN TRAINERS_GM T
                ON C.TRAINER_ID = T.TRAINER_ID
            ORDER BY C.CLASS_ID
        )
        LOOP
            V_COUNT := V_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' ||
                RPAD(TO_CHAR(R.CLASS_ID), 8) || ' | ' ||
                RPAD(SUBSTR(NVL(R.CLASS_NAME, ' '), 1, 20), 20) || ' | ' ||
                RPAD(TO_CHAR(R.TRAINER_ID), 10) || ' | ' ||
                RPAD(SUBSTR(NVL(R.TRAINER_NAME, 'N/A'), 1, 20), 20) || ' | ' ||
                RPAD(SUBSTR(NVL(R.SPECIALIZATION, 'N/A'), 1, 20), 20) || ' | ' ||
                RPAD(NVL(R.CLASS_DATE, ' '), 10) || ' | ' ||
                RPAD(NVL(R.START_TIME, ' '), 10) || ' | ' ||
                RPAD(NVL(R.END_TIME, ' '), 10) || ' | ' ||
                LPAD(TO_CHAR(R.CAPACITY), 8) || ' | ' ||
                LPAD(TO_CHAR(R.AVAILABLE_CAPACITY), 17) || ' | ' ||
                RPAD(NVL(R.STATUS, ' '), 10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+----------+----------------------+------------+----------------------+----------------------+------------+------------+------------+----------+-------------------+------------+'
        );

        IF V_COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('NO CLASS SCHEDULE RECORDS AVAILABLE.');
        END IF;

    END DISPLAY_ALL_DETAILS;


BEGIN

    -- 1. VALIDATE CLASS ID

    IF P_CLASS_ID IS NULL OR TRIM(P_CLASS_ID) IS NULL THEN
        DISPLAY_ERROR('CLASS ID CANNOT BE NULL.');
        DISPLAY_ALL_DETAILS;
        RETURN;
    END IF;

    IF NOT REGEXP_LIKE(TRIM(P_CLASS_ID), '^[0-9]+$') THEN
        DISPLAY_ERROR('INVALID CLASS ID. ENTER WHOLE NUMBERS ONLY.');
        DISPLAY_ALL_DETAILS;
        RETURN;
    END IF;

    BEGIN
        V_CLASS_ID := TO_NUMBER(TRIM(P_CLASS_ID));
    EXCEPTION
        WHEN VALUE_ERROR THEN
            DISPLAY_ERROR('INVALID CLASS ID. ENTER A VALID WHOLE NUMBER.');
            DISPLAY_ALL_DETAILS;
            RETURN;
    END;

    IF V_CLASS_ID <= 0 THEN
        DISPLAY_ERROR('CLASS ID MUST BE GREATER THAN ZERO.');
        DISPLAY_ALL_DETAILS;
        RETURN;
    END IF;


    -- 2. CHECK CLASS EXISTENCE

    BEGIN
        SELECT CLASS_NAME,
               STATUS,
               CAPACITY
        INTO V_CLASS_NAME,
             V_STATUS,
             V_CAPACITY
        FROM CLASS_SCHEDULE_GM
        WHERE CLASS_ID = V_CLASS_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR(
                'CLASS ID ' || V_CLASS_ID || ' DOES NOT EXIST.'
            );
            DISPLAY_ALL_DETAILS;
            RETURN;
    END;


    -- 3. CHECK CLASS STATUS

    IF UPPER(TRIM(V_STATUS)) = 'CANCELLED' THEN
        DISPLAY_ERROR('CLASS IS ALREADY CANCELLED.');
        DISPLAY_ALL_DETAILS;
        RETURN;

    ELSIF UPPER(TRIM(V_STATUS)) = 'COMPLETED' THEN
        DISPLAY_ERROR('COMPLETED CLASS CANNOT BE DELETED.');
        DISPLAY_ALL_DETAILS;
        RETURN;

    ELSIF UPPER(TRIM(V_STATUS)) <> 'SCHEDULED' THEN
        DISPLAY_ERROR('INVALID CLASS STATUS FOR DELETION.');
        DISPLAY_ALL_DETAILS;
        RETURN;
    END IF;


    -- 4. CREATE SAVEPOINT BEFORE RELATED CHANGES

    SAVEPOINT GFMS_CLASS_DELETE_SP;
    V_SAVEPOINT_CREATED := TRUE;


    -- 5. CANCEL ALL BOOKED BOOKINGS FOR THIS CLASS

    UPDATE BOOKINGS_GM
    SET STATUS = 'Cancelled'
    WHERE CLASS_ID = V_CLASS_ID
      AND UPPER(TRIM(STATUS)) = 'BOOKED';

    V_CANCELLED_COUNT := SQL%ROWCOUNT;


    -- 6. UPDATE CLASS STATUS AND RESTORE CAPACITY

    UPDATE CLASS_SCHEDULE_GM
    SET STATUS = 'Cancelled',
        AVAILABLE_CAPACITY = CAPACITY
    WHERE CLASS_ID = V_CLASS_ID;


    -- 7. SUCCESS MESSAGE

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE('================================================================================');
    DBMS_OUTPUT.PUT_LINE('                       CLASS DELETED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('================================================================================');

    DBMS_OUTPUT.PUT_LINE('CLASS ID                  : ' || V_CLASS_ID);
    DBMS_OUTPUT.PUT_LINE('CLASS NAME                : ' || V_CLASS_NAME);
    DBMS_OUTPUT.PUT_LINE('OLD CLASS STATUS          : ' || V_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW CLASS STATUS          : Cancelled');
    DBMS_OUTPUT.PUT_LINE('TOTAL BOOKINGS CANCELLED  : ' || V_CANCELLED_COUNT);
    DBMS_OUTPUT.PUT_LINE('AVAILABLE CAPACITY        : ' || V_CAPACITY);

    DBMS_OUTPUT.PUT_LINE('================================================================================');

    DBMS_OUTPUT.PUT_LINE(
        'NOTE: CHANGES ARE NOT COMMITTED. COMMIT AFTER VERIFYING THE RESULT.'
    );


EXCEPTION
    WHEN OTHERS THEN

        IF V_SAVEPOINT_CREATED THEN
            ROLLBACK TO GFMS_CLASS_DELETE_SP;
        END IF;

        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+:[[:space:]]*',
            ''
        );

        DISPLAY_ERROR(V_ERROR_MESSAGE);
        DISPLAY_ALL_DETAILS;

END DELETE_CLASS_SCHEDULE_GM;

PROCEDURE INSERT_BOOKING_GM
(
    P_CLASS_ID  IN NUMBER,
    P_MEMBER_ID IN NUMBER
)
AS
    V_BOOKING_ID             NUMBER;

    V_CLASS_STATUS           VARCHAR2(20);
    V_CLASS_CAPACITY         NUMBER;
    V_AVAILABLE_CAPACITY     NUMBER;
    V_CLASS_DATE             DATE;
    V_CLASS_START_TIME       VARCHAR2(8);
    V_CLASS_END_TIME         VARCHAR2(8);

    V_MEMBER_STATUS          VARCHAR2(20);
    V_MEMBERSHIP_END_DATE    DATE;
    V_MEMBERSHIP_START_DATE  DATE;

    V_COUNT                  NUMBER := 0;
    V_NEW_START_TIME         DATE;
    V_NEW_END_TIME           DATE;

    V_CONFLICT_CLASS_NAME   VARCHAR2(200);
    V_CONFLICT_START_TIME   VARCHAR2(8);
    V_CONFLICT_END_TIME     VARCHAR2(8);

    V_ERROR_MESSAGE          VARCHAR2(2000);

    PROCEDURE DISPLAY_ERROR
    (
        P_MESSAGE IN VARCHAR2
    )
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       BOOKING CREATION FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');
    END DISPLAY_ERROR;

BEGIN
    SAVEPOINT BEFORE_BOOKING_INSERT;

    --------------------------------------------------
    -- VALIDATE REQUIRED PARAMETERS
    --------------------------------------------------

    IF P_CLASS_ID IS NULL OR P_MEMBER_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'CLASS ID AND MEMBER ID ARE REQUIRED.'
        );
    END IF;

    --------------------------------------------------
    -- VALIDATE CLASS ID
    --------------------------------------------------

    IF P_CLASS_ID <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'CLASS ID MUST BE GREATER THAN ZERO.'
        );
    END IF;

    --------------------------------------------------
    -- VALIDATE MEMBER ID
    --------------------------------------------------

    IF P_MEMBER_ID <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'MEMBER ID MUST BE GREATER THAN ZERO.'
        );
    END IF;

    --------------------------------------------------
    -- CHECK CLASS EXISTENCE AND LOCK CLASS RECORD
    --------------------------------------------------

    BEGIN
        SELECT STATUS,
               CAPACITY,
               AVAILABLE_CAPACITY,
               CLASS_DATE,
               START_TIME,
               END_TIME
        INTO V_CLASS_STATUS,
             V_CLASS_CAPACITY,
             V_AVAILABLE_CAPACITY,
             V_CLASS_DATE,
             V_CLASS_START_TIME,
             V_CLASS_END_TIME
        FROM CLASS_SCHEDULE_GM
        WHERE CLASS_ID = P_CLASS_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20004,
                'CLASS ID ' || P_CLASS_ID || ' DOES NOT EXIST.'
            );
    END;

    --------------------------------------------------
    -- CHECK CLASS STATUS
    --------------------------------------------------

    IF UPPER(TRIM(V_CLASS_STATUS)) <> 'SCHEDULED' THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'BOOKING IS NOT ALLOWED. CLASS STATUS IS ' ||
            V_CLASS_STATUS || '.'
        );
    END IF;

    --------------------------------------------------
    -- CHECK CLASS DATE
    --------------------------------------------------

    IF TRUNC(V_CLASS_DATE) < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'BOOKING IS NOT ALLOWED FOR A PAST CLASS.'
        );
    END IF;

    --------------------------------------------------
    -- CHECK CLASS START TIME
    --------------------------------------------------

    IF TO_DATE(
           TO_CHAR(V_CLASS_DATE, 'YYYYMMDD') || ' ' ||
           TRIM(V_CLASS_START_TIME),
           'YYYYMMDD HH24:MI'
       ) <= SYSDATE THEN

        RAISE_APPLICATION_ERROR(
            -20007,
            'BOOKING IS NOT ALLOWED AFTER THE CLASS START TIME.'
        );
    END IF;

    --------------------------------------------------
    -- CONVERT CLASS TIMINGS
    --------------------------------------------------

    V_NEW_START_TIME := TO_DATE(
        '20000101 ' || TRIM(V_CLASS_START_TIME),
        'YYYYMMDD HH24:MI'
    );

    V_NEW_END_TIME := TO_DATE(
        '20000101 ' || TRIM(V_CLASS_END_TIME),
        'YYYYMMDD HH24:MI'
    );

    --------------------------------------------------
    -- CHECK AVAILABLE CAPACITY
    --------------------------------------------------

    IF NVL(V_AVAILABLE_CAPACITY, 0) <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'BOOKING FAILED. CLASS ID ' || P_CLASS_ID ||
            ' HAS NO AVAILABLE CAPACITY.'
        );
    END IF;

    --------------------------------------------------
    -- CHECK MEMBER EXISTENCE
    --------------------------------------------------

    BEGIN
        SELECT STATUS,
               MEMBERSHIP_START_DATE,
               MEMBERSHIP_END_DATE
        INTO V_MEMBER_STATUS,
             V_MEMBERSHIP_START_DATE,
             V_MEMBERSHIP_END_DATE
        FROM MEMBERS_GM
        WHERE MEMBER_ID = P_MEMBER_ID;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20009,
                'MEMBER ID ' || P_MEMBER_ID || ' DOES NOT EXIST.'
            );
    END;

    --------------------------------------------------
    -- CHECK MEMBERSHIP DATES
    --------------------------------------------------

    IF V_MEMBERSHIP_START_DATE IS NULL
       OR V_MEMBERSHIP_END_DATE IS NULL THEN

        RAISE_APPLICATION_ERROR(
            -20010,
            'MEMBERSHIP START DATE OR END DATE IS MISSING.'
        );
    END IF;

    --------------------------------------------------
    -- CHECK MEMBER STATUS
    --------------------------------------------------

    IF UPPER(TRIM(V_MEMBER_STATUS)) <> 'ACTIVE' THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'BOOKING IS NOT ALLOWED. MEMBER MEMBERSHIP IS ' ||
            V_MEMBER_STATUS || '.'
        );
    END IF;

    --------------------------------------------------
    -- CHECK MEMBERSHIP START DATE
    --------------------------------------------------

    IF TRUNC(V_MEMBERSHIP_START_DATE) > TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'MEMBER MEMBERSHIP HAS NOT STARTED YET.'
        );
    END IF;

    --------------------------------------------------
    -- CHECK MEMBERSHIP EXPIRY DATE
    --------------------------------------------------

    IF TRUNC(V_MEMBERSHIP_END_DATE) < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'BOOKING IS NOT ALLOWED. MEMBER MEMBERSHIP HAS EXPIRED.'
        );
    END IF;

    --------------------------------------------------
    -- PREVENT SAME MEMBER BOOKING SAME CLASS TWICE
    --------------------------------------------------

    SELECT COUNT(*)
    INTO V_COUNT
    FROM BOOKINGS_GM
    WHERE CLASS_ID = P_CLASS_ID
      AND MEMBER_ID = P_MEMBER_ID;

    IF V_COUNT > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20014,
            'MEMBER ID ' || P_MEMBER_ID ||
            ' HAS ALREADY BOOKED CLASS ID ' || P_CLASS_ID || '.'
        );
    END IF;

    --------------------------------------------------
    -- PREVENT OVERLAPPING BOOKINGS ON THE SAME DATE
    -- DISPLAY THE EXISTING CLASS NAME AND TIMINGS
    --------------------------------------------------

    BEGIN
        SELECT C.CLASS_NAME,
               C.START_TIME,
               C.END_TIME
        INTO V_CONFLICT_CLASS_NAME,
             V_CONFLICT_START_TIME,
             V_CONFLICT_END_TIME
        FROM BOOKINGS_GM B
        JOIN CLASS_SCHEDULE_GM C
          ON B.CLASS_ID = C.CLASS_ID
        WHERE B.MEMBER_ID = P_MEMBER_ID
          AND UPPER(TRIM(B.STATUS)) = 'BOOKED'
          AND UPPER(TRIM(C.STATUS)) = 'SCHEDULED'
          AND TRUNC(C.CLASS_DATE) = TRUNC(V_CLASS_DATE)
          AND TO_DATE(
                  '20000101 ' || TRIM(C.START_TIME),
                  'YYYYMMDD HH24:MI'
              ) < V_NEW_END_TIME
          AND TO_DATE(
                  '20000101 ' || TRIM(C.END_TIME),
                  'YYYYMMDD HH24:MI'
              ) > V_NEW_START_TIME
          AND ROWNUM = 1;

        RAISE_APPLICATION_ERROR(
            -20015,
            'BOOKING FAILED. MEMBER ID ' || P_MEMBER_ID ||
            ' ALREADY HAS A BOOKING FOR CLASS "' ||
            V_CONFLICT_CLASS_NAME ||
            '" ON THE SAME DATE DURING ' ||
            V_CONFLICT_START_TIME || ' TO ' ||
            V_CONFLICT_END_TIME || '.'
        );

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            NULL;
    END;

    --------------------------------------------------
    -- GENERATE BOOKING ID
    --------------------------------------------------

    SELECT BOOKING_ID_SEQ.NEXTVAL
    INTO V_BOOKING_ID
    FROM DUAL;

    --------------------------------------------------
    -- INSERT BOOKING DETAILS
    -- BOOKING DATE AUTOMATICALLY SET TO SYSDATE
    -- INITIAL STATUS IS ALWAYS BOOKED
    --------------------------------------------------

    INSERT INTO BOOKINGS_GM
    (
        BOOKING_ID,
        CLASS_ID,
        MEMBER_ID,
        BOOKING_DATE,
        STATUS
    )
    VALUES
    (
        V_BOOKING_ID,
        P_CLASS_ID,
        P_MEMBER_ID,
        SYSDATE,
        'Booked'
    );

    --------------------------------------------------
    -- REDUCE AVAILABLE CAPACITY BY ONE
    --------------------------------------------------

    UPDATE CLASS_SCHEDULE_GM
    SET AVAILABLE_CAPACITY = AVAILABLE_CAPACITY - 1
    WHERE CLASS_ID = P_CLASS_ID
      AND UPPER(TRIM(STATUS)) = 'SCHEDULED'
      AND AVAILABLE_CAPACITY > 0;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20016,
            'BOOKING FAILED. NO AVAILABLE CAPACITY REMAINS.'
        );
    END IF;

    V_AVAILABLE_CAPACITY := V_AVAILABLE_CAPACITY - 1;

    --------------------------------------------------
    -- SUCCESS MESSAGE
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE(
    '================================================================================'
    );
    DBMS_OUTPUT.PUT_LINE(
    '                         BOOKING CREATED SUCCESSFULLY'
    );
    DBMS_OUTPUT.PUT_LINE(
    '================================================================================'
    );
    DBMS_OUTPUT.PUT_LINE('BOOKING ID          : ' || V_BOOKING_ID);
    DBMS_OUTPUT.PUT_LINE('CLASS ID            : ' || P_CLASS_ID);
    DBMS_OUTPUT.PUT_LINE('MEMBER ID           : ' || P_MEMBER_ID);
    DBMS_OUTPUT.PUT_LINE(
        'BOOKING DATE        : ' || TO_CHAR(SYSDATE, 'DD-MON-YYYY')
    );
    DBMS_OUTPUT.PUT_LINE('BOOKING STATUS      : Booked');
    DBMS_OUTPUT.PUT_LINE(
        'AVAILABLE CAPACITY  : ' || V_AVAILABLE_CAPACITY
    );
    DBMS_OUTPUT.PUT_LINE(
    '================================================================================'
    );

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK TO BEFORE_BOOKING_INSERT;

        DISPLAY_ERROR(
            'BOOKING ID OR MEMBER-CLASS BOOKING ALREADY EXISTS.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO BEFORE_BOOKING_INSERT;

        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+: *',
            ''
        );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END INSERT_BOOKING_GM;

PROCEDURE UPDATE_BOOKING_GM
(
    P_BOOKING_ID IN NUMBER,
    P_STATUS     IN VARCHAR2
)
AS
    V_OLD_STATUS          BOOKINGS_GM.STATUS%TYPE;
    V_NEW_STATUS          VARCHAR2(20);

    V_CLASS_ID            CLASS_SCHEDULE_GM.CLASS_ID%TYPE;
    V_CLASS_STATUS        CLASS_SCHEDULE_GM.STATUS%TYPE;
    V_CLASS_DATE          CLASS_SCHEDULE_GM.CLASS_DATE%TYPE;
    V_CLASS_START_TIME    CLASS_SCHEDULE_GM.START_TIME%TYPE;
    V_CLASS_START_DATE    DATE;

    V_ERROR_MESSAGE       VARCHAR2(2000);

    --------------------------------------------------
    -- DISPLAY ERROR
    --------------------------------------------------

    PROCEDURE DISPLAY_ERROR(P_MESSAGE VARCHAR2)
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('        BOOKING UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');
    END DISPLAY_ERROR;

BEGIN
    SAVEPOINT BEFORE_BOOKING_UPDATE;

    --------------------------------------------------
    -- 1. VALIDATE BOOKING ID
    --------------------------------------------------

    IF P_BOOKING_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'BOOKING ID CANNOT BE NULL.'
        );
    END IF;

    IF P_BOOKING_ID <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'BOOKING ID MUST BE GREATER THAN ZERO.'
        );
    END IF;

    --------------------------------------------------
    -- 2. VALIDATE STATUS
    --------------------------------------------------

    IF P_STATUS IS NULL OR TRIM(P_STATUS) IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'BOOKING STATUS IS REQUIRED.'
        );
    END IF;

    V_NEW_STATUS := UPPER(TRIM(P_STATUS));

    --------------------------------------------------
    -- 3. ALLOW ONLY ATTENDED STATUS
    --------------------------------------------------

    IF V_NEW_STATUS = 'CANCELLED' THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'PLEASE USE DELETE_BOOKING_GM TO CANCEL A BOOKING.'
        );
    END IF;

    IF V_NEW_STATUS <> 'ATTENDED' THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'ONLY BOOKED TO ATTENDED STATUS UPDATE IS ALLOWED.'
        );
    END IF;

    --------------------------------------------------
    -- 4. FETCH BOOKING AND CLASS DETAILS
    --------------------------------------------------

    BEGIN
        SELECT B.STATUS,
               C.CLASS_ID,
               C.STATUS,
               C.CLASS_DATE,
               C.START_TIME
        INTO   V_OLD_STATUS,
               V_CLASS_ID,
               V_CLASS_STATUS,
               V_CLASS_DATE,
               V_CLASS_START_TIME
        FROM BOOKINGS_GM B
        JOIN CLASS_SCHEDULE_GM C
          ON B.CLASS_ID = C.CLASS_ID
        WHERE B.BOOKING_ID = P_BOOKING_ID
        FOR UPDATE OF B.STATUS;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20006,
                'BOOKING ID ' || P_BOOKING_ID || ' DOES NOT EXIST.'
            );
    END;

    --------------------------------------------------
    -- 5. CHECK WHETHER CLASS IS ALREADY CANCELLED
    --------------------------------------------------

    IF UPPER(TRIM(V_CLASS_STATUS)) = 'CANCELLED' THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'UPDATE FAILED. CLASS ID ' || V_CLASS_ID ||
            ' IS ALREADY CANCELLED.'
        );
    END IF;

    --------------------------------------------------
    -- 6. CHECK BOOKING STATUS
    --------------------------------------------------

    IF UPPER(TRIM(V_OLD_STATUS)) = 'CANCELLED' THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'CANCELLED BOOKINGS CANNOT BE MARKED AS ATTENDED.'
        );

    ELSIF UPPER(TRIM(V_OLD_STATUS)) = 'ATTENDED' THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'BOOKING ID ' || P_BOOKING_ID ||
            ' IS ALREADY MARKED AS ATTENDED.'
        );

    ELSIF UPPER(TRIM(V_OLD_STATUS)) <> 'BOOKED' THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'ONLY BOOKED RECORDS CAN BE UPDATED TO ATTENDED.'
        );
    END IF;

    --------------------------------------------------
    -- 7. CHECK CLASS START DATE AND TIME
    --------------------------------------------------

    V_CLASS_START_DATE :=
        TO_DATE(
            TO_CHAR(V_CLASS_DATE, 'YYYYMMDD') || ' ' ||
            SUBSTR(TRIM(V_CLASS_START_TIME), 1, 5),
            'YYYYMMDD HH24:MI'
        );

    --------------------------------------------------
    -- 8. PREVENT ATTENDANCE FOR FUTURE CLASSES
    --------------------------------------------------

    IF V_CLASS_START_DATE > SYSDATE THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'BOOKING CANNOT BE MARKED AS ATTENDED BEFORE THE CLASS STARTS.'
        );
    END IF;

    --------------------------------------------------
    -- 9. UPDATE BOOKING STATUS
    --------------------------------------------------

    UPDATE BOOKINGS_GM
    SET STATUS = 'Attended'
    WHERE BOOKING_ID = P_BOOKING_ID
      AND UPPER(TRIM(STATUS)) = 'BOOKED';

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'BOOKING STATUS COULD NOT BE UPDATED.'
        );
    END IF;

    --------------------------------------------------
    -- 10. SUCCESS MESSAGE
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE('================================================');
    DBMS_OUTPUT.PUT_LINE('          BOOKING UPDATED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('================================================');
    DBMS_OUTPUT.PUT_LINE('BOOKING ID : ' || P_BOOKING_ID);
    DBMS_OUTPUT.PUT_LINE('CLASS ID   : ' || V_CLASS_ID);
    DBMS_OUTPUT.PUT_LINE('OLD STATUS : ' || V_OLD_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW STATUS : Attended');
    DBMS_OUTPUT.PUT_LINE('================================================');

EXCEPTION
    WHEN OTHERS THEN

        ROLLBACK TO BEFORE_BOOKING_UPDATE;

        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+: *',
            ''
        );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END UPDATE_BOOKING_GM;

PROCEDURE DELETE_BOOKING_GM
(
    P_BOOKING_ID IN VARCHAR2
)
AS
    V_BOOKING_ID          NUMBER;
    V_STATUS              VARCHAR2(20);
    V_CLASS_ID            NUMBER;
    V_CAPACITY            NUMBER;
    V_OLD_AVAILABLE       NUMBER;
    V_NEW_AVAILABLE       NUMBER;
    V_ERROR_MESSAGE       VARCHAR2(2000);

    --------------------------------------------------
    -- DISPLAY AVAILABLE BOOKING DETAILS
    --------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_DETAILS
    AS
        V_COUNT NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE(CHR(10));

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------+------------------------+------------+---------------+---------------+---------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
        '|                         AVAILABLE BOOKING DETAILS                                                                      |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------+------------------------+------------+---------------+---------------+---------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| ' || RPAD('BOOKING ID',10) ||
            ' | ' || RPAD('CLASS ID',9) ||
            ' | ' || RPAD('CLASS NAME',22) ||
            ' | ' || RPAD('MEMBER ID',10) ||
            ' | ' || RPAD('FIRST NAME',13) ||
            ' | ' || RPAD('LAST NAME',13) ||
            ' | ' || RPAD('BOOKING DATE',13) ||
            ' | ' || RPAD('STATUS',10) || ' |'
        );

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------+------------------------+------------+---------------+---------------+---------------+------------+'
        );

        FOR R IN
        (
            SELECT B.BOOKING_ID,
                   B.CLASS_ID,
                   C.CLASS_NAME,
                   B.MEMBER_ID,
                   M.FIRST_NAME,
                   M.LAST_NAME,
                   B.BOOKING_DATE,
                   B.STATUS
            FROM BOOKINGS_GM B
            LEFT JOIN CLASS_SCHEDULE_GM C
                ON B.CLASS_ID = C.CLASS_ID
            LEFT JOIN MEMBERS_GM M
                ON B.MEMBER_ID = M.MEMBER_ID
            ORDER BY B.BOOKING_ID
        )
        LOOP
            V_COUNT := V_COUNT + 1;

            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.BOOKING_ID),10) ||
                ' | ' || RPAD(TO_CHAR(R.CLASS_ID),9) ||
                ' | ' || RPAD(NVL(R.CLASS_NAME,'N/A'),22) ||
                ' | ' || RPAD(TO_CHAR(R.MEMBER_ID),10) ||
                ' | ' || RPAD(NVL(R.FIRST_NAME,'N/A'),13) ||
                ' | ' || RPAD(NVL(R.LAST_NAME,'N/A'),13) ||
                ' | ' || RPAD(TO_CHAR(R.BOOKING_DATE,'DD-MON-YYYY'),13) ||
                ' | ' || RPAD(UPPER(TRIM(R.STATUS)),10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------+------------------------+------------+---------------+---------------+---------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE('TOTAL BOOKINGS : ' || V_COUNT);

        DBMS_OUTPUT.PUT_LINE(
        '+------------+-----------+------------------------+------------+---------------+---------------+---------------+------------+'
        );

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE(
                'UNABLE TO DISPLAY AVAILABLE BOOKING DETAILS.'
            );
    END DISPLAY_AVAILABLE_DETAILS;

    --------------------------------------------------
    -- DISPLAY ERROR
    --------------------------------------------------

    PROCEDURE DISPLAY_ERROR(P_MESSAGE VARCHAR2)
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('       BOOKING CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');

        DISPLAY_AVAILABLE_DETAILS;
    END DISPLAY_ERROR;

BEGIN
    SAVEPOINT BEFORE_BOOKING_CANCELLATION;

    --------------------------------------------------
    -- VALIDATE NULL INPUT
    --------------------------------------------------

    IF P_BOOKING_ID IS NULL OR TRIM(P_BOOKING_ID) IS NULL THEN
        DISPLAY_ERROR('BOOKING ID CANNOT BE NULL.');
        RETURN;
    END IF;

    --------------------------------------------------
    -- VALIDATE NUMERIC INPUT
    --------------------------------------------------

    IF NOT REGEXP_LIKE(TRIM(P_BOOKING_ID), '^[0-9]+$') THEN
        DISPLAY_ERROR(
            'INVALID BOOKING ID. ENTER A POSITIVE WHOLE NUMBER.'
        );
        RETURN;
    END IF;

    --------------------------------------------------
    -- CONVERT TO NUMBER
    --------------------------------------------------

    V_BOOKING_ID := TO_NUMBER(TRIM(P_BOOKING_ID));

    --------------------------------------------------
    -- VALIDATE POSITIVE BOOKING ID
    --------------------------------------------------

    IF V_BOOKING_ID <= 0 THEN
        DISPLAY_ERROR(
            'BOOKING ID MUST BE GREATER THAN ZERO.'
        );
        RETURN;
    END IF;

    --------------------------------------------------
    -- CHECK BOOKING EXISTENCE AND LOCK RECORD
    --------------------------------------------------

    BEGIN
        SELECT STATUS,
               CLASS_ID
        INTO V_STATUS,
             V_CLASS_ID
        FROM BOOKINGS_GM
        WHERE BOOKING_ID = V_BOOKING_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR(
                'BOOKING ID ' || V_BOOKING_ID || ' DOES NOT EXIST.'
            );
            RETURN;
    END;

    --------------------------------------------------
    -- VALIDATE BOOKING STATUS
    --------------------------------------------------

    IF UPPER(TRIM(V_STATUS)) = 'CANCELLED' THEN
        DISPLAY_ERROR(
            'BOOKING ID ' || V_BOOKING_ID || ' IS ALREADY CANCELLED.'
        );
        RETURN;
    END IF;

    IF UPPER(TRIM(V_STATUS)) = 'ATTENDED' THEN
        DISPLAY_ERROR(
            'ATTENDED BOOKINGS CANNOT BE CANCELLED.'
        );
        RETURN;
    END IF;

    IF UPPER(TRIM(V_STATUS)) <> 'BOOKED' THEN
        DISPLAY_ERROR(
            'ONLY BOOKED RECORDS CAN BE CANCELLED.'
        );
        RETURN;
    END IF;

    --------------------------------------------------
    -- LOCK CLASS RECORD AND GET CAPACITY DETAILS
    --------------------------------------------------

    BEGIN
        SELECT CAPACITY,
               AVAILABLE_CAPACITY
        INTO V_CAPACITY,
             V_OLD_AVAILABLE
        FROM CLASS_SCHEDULE_GM
        WHERE CLASS_ID = V_CLASS_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20001,
                'RELATED CLASS RECORD DOES NOT EXIST.'
            );
    END;

    --------------------------------------------------
    -- CANCEL BOOKING
    --------------------------------------------------

    UPDATE BOOKINGS_GM
    SET STATUS = 'Cancelled'
    WHERE BOOKING_ID = V_BOOKING_ID
      AND UPPER(TRIM(STATUS)) = 'BOOKED';

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'BOOKING COULD NOT BE CANCELLED.'
        );
    END IF;

    --------------------------------------------------
    -- RESTORE AVAILABLE CLASS CAPACITY
    --------------------------------------------------

    UPDATE CLASS_SCHEDULE_GM
    SET AVAILABLE_CAPACITY =
        LEAST(NVL(AVAILABLE_CAPACITY, 0) + 1, CAPACITY)
    WHERE CLASS_ID = V_CLASS_ID;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'CLASS CAPACITY COULD NOT BE UPDATED.'
        );
    END IF;

    V_NEW_AVAILABLE := LEAST(
        NVL(V_OLD_AVAILABLE, 0) + 1,
        V_CAPACITY
    );

    --------------------------------------------------
    -- SUCCESS MESSAGE
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE(
    '================================================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
    '                         BOOKING CANCELLED SUCCESSFULLY'
    );

    DBMS_OUTPUT.PUT_LINE(
    '================================================================================'
    );

    DBMS_OUTPUT.PUT_LINE('BOOKING ID                : ' || V_BOOKING_ID);
    DBMS_OUTPUT.PUT_LINE('CLASS ID                  : ' || V_CLASS_ID);
    DBMS_OUTPUT.PUT_LINE('OLD BOOKING STATUS        : ' || V_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW BOOKING STATUS        : Cancelled');
    DBMS_OUTPUT.PUT_LINE('OLD AVAILABLE CAPACITY    : ' || V_OLD_AVAILABLE);
    DBMS_OUTPUT.PUT_LINE('NEW AVAILABLE CAPACITY    : ' || V_NEW_AVAILABLE);

    DBMS_OUTPUT.PUT_LINE(
    '================================================================================'
    );

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO BEFORE_BOOKING_CANCELLATION;

        V_ERROR_MESSAGE := REGEXP_REPLACE(
            SQLERRM,
            '^ORA-[0-9]+: *',
            ''
        );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END DELETE_BOOKING_GM;

PROCEDURE RENEW_MEMBERSHIP_GM
(
    P_MEMBER_ID   IN VARCHAR2,
    P_PLAN_ID     IN VARCHAR2,
    P_PAYMENT_MODE IN VARCHAR2
)
AS
    V_MEMBER_ID       NUMBER;
    V_PLAN_ID         NUMBER;

    V_FIRST_NAME      MEMBERS_GM.FIRST_NAME%TYPE;
    V_LAST_NAME       MEMBERS_GM.LAST_NAME%TYPE;
    V_OLD_PLAN_ID     MEMBERS_GM.PLAN_ID%TYPE;
    V_OLD_START_DATE  MEMBERS_GM.MEMBERSHIP_START_DATE%TYPE;
    V_OLD_END_DATE    MEMBERS_GM.MEMBERSHIP_END_DATE%TYPE;
    V_OLD_STATUS      MEMBERS_GM.STATUS%TYPE;

    V_DURATION        NUMBER;
    V_PLAN_STATUS     MEMBERSHIP_PLANS_GM.STATUS%TYPE;
    V_PLAN_PRICE      MEMBERSHIP_PLANS_GM.PRICE%TYPE;
    V_NUMERIC_PRICE   VARCHAR2(30);
    V_AMOUNT          NUMBER(8,2);

    V_NEW_START_DATE  DATE;
    V_NEW_END_DATE    DATE;

    V_PAYMENT_ID      PAYMENTS_GM.PAYMENT_ID%TYPE;
    V_PAYMENT_MODE    PAYMENTS_GM.PAYMENT_MODE%TYPE;

    V_ERROR_MESSAGE   VARCHAR2(2000);

    --------------------------------------------------
    -- DISPLAY AVAILABLE MEMBER DETAILS
    --------------------------------------------------

    PROCEDURE DISPLAY_AVAILABLE_DETAILS
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(CHR(10) ||
            '                         AVAILABLE MEMBER DETAILS');

        DBMS_OUTPUT.PUT_LINE(
            '+------------+-----------------+-----------------+----------+--------------+--------------+------------+'
        );

        DBMS_OUTPUT.PUT_LINE(
            '| MEMBER ID  | FIRST NAME      | LAST NAME       | PLAN ID  | START DATE   | END DATE     | STATUS     |'
        );

        DBMS_OUTPUT.PUT_LINE(
            '+------------+-----------------+-----------------+----------+--------------+--------------+------------+'
        );

        FOR R IN
        (
            SELECT MEMBER_ID,
                   FIRST_NAME,
                   LAST_NAME,
                   PLAN_ID,
                   MEMBERSHIP_START_DATE,
                   MEMBERSHIP_END_DATE,
                   STATUS
            FROM MEMBERS_GM
            ORDER BY MEMBER_ID
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                '| ' || RPAD(TO_CHAR(R.MEMBER_ID), 10) ||
                ' | ' || RPAD(NVL(R.FIRST_NAME, '-'), 15) ||
                ' | ' || RPAD(NVL(R.LAST_NAME, '-'), 15) ||
                ' | ' || RPAD(TO_CHAR(R.PLAN_ID), 8) ||
                ' | ' || RPAD(NVL(TO_CHAR(R.MEMBERSHIP_START_DATE, 'DD-MON-YYYY'), '-'), 12) ||
                ' | ' || RPAD(NVL(TO_CHAR(R.MEMBERSHIP_END_DATE, 'DD-MON-YYYY'), '-'), 12) ||
                ' | ' || RPAD(NVL(R.STATUS, '-'), 10) || ' |'
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '+------------+-----------------+-----------------+----------+--------------+--------------+------------+'
        );
    END DISPLAY_AVAILABLE_DETAILS;


    --------------------------------------------------
    -- DISPLAY ERROR
    --------------------------------------------------

    PROCEDURE DISPLAY_ERROR(P_MESSAGE VARCHAR2)
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(CHR(10) ||
            '========================================');

        DBMS_OUTPUT.PUT_LINE('RENEW MEMBERSHIP FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(P_MESSAGE));

        DBMS_OUTPUT.PUT_LINE(
            '========================================================================================================'
        );

        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');

        DISPLAY_AVAILABLE_DETAILS;

        DBMS_OUTPUT.PUT_LINE(
            '========================================'
        );
    END DISPLAY_ERROR;


BEGIN
    SAVEPOINT BEFORE_MEMBERSHIP_RENEWAL;

    --------------------------------------------------
    -- 1. VALIDATE MEMBER ID
    --------------------------------------------------

    IF P_MEMBER_ID IS NULL OR TRIM(P_MEMBER_ID) IS NULL THEN
        DISPLAY_ERROR('MEMBER ID IS REQUIRED.');
        RETURN;
    END IF;

    IF NOT REGEXP_LIKE(TRIM(P_MEMBER_ID), '^[0-9]+$') THEN
        DISPLAY_ERROR('MEMBER ID MUST CONTAIN ONLY NUMERIC DIGITS.');
        RETURN;
    END IF;

    V_MEMBER_ID := TO_NUMBER(TRIM(P_MEMBER_ID));

    IF V_MEMBER_ID <= 0 THEN
        DISPLAY_ERROR('MEMBER ID MUST BE GREATER THAN ZERO.');
        RETURN;
    END IF;


    --------------------------------------------------
    -- 2. VALIDATE PLAN ID
    --------------------------------------------------

    IF P_PLAN_ID IS NULL OR TRIM(P_PLAN_ID) IS NULL THEN
        DISPLAY_ERROR('PLAN ID IS REQUIRED.');
        RETURN;
    END IF;

    IF NOT REGEXP_LIKE(TRIM(P_PLAN_ID), '^[0-9]+$') THEN
        DISPLAY_ERROR('PLAN ID MUST CONTAIN ONLY NUMERIC DIGITS.');
        RETURN;
    END IF;

    V_PLAN_ID := TO_NUMBER(TRIM(P_PLAN_ID));

    IF V_PLAN_ID <= 0 THEN
        DISPLAY_ERROR('PLAN ID MUST BE GREATER THAN ZERO.');
        RETURN;
    END IF;


    --------------------------------------------------
    -- 3. VALIDATE PAYMENT MODE
    --------------------------------------------------

    IF P_PAYMENT_MODE IS NULL
       OR TRIM(P_PAYMENT_MODE) IS NULL THEN

        DISPLAY_ERROR('PAYMENT MODE IS REQUIRED.');
        RETURN;

    END IF;

    V_PAYMENT_MODE :=
        INITCAP(LOWER(TRIM(P_PAYMENT_MODE)));

    IF V_PAYMENT_MODE NOT IN ('Cash', 'Card', 'Upi') THEN

        DISPLAY_ERROR(
            'INVALID PAYMENT MODE. AVAILABLE MODES ARE CASH, CARD AND UPI.'
        );

        RETURN;

    END IF;


    --------------------------------------------------
    -- 4. FETCH AND LOCK MEMBER RECORD
    --------------------------------------------------

    BEGIN
        SELECT FIRST_NAME,
               LAST_NAME,
               PLAN_ID,
               MEMBERSHIP_START_DATE,
               MEMBERSHIP_END_DATE,
               STATUS
        INTO   V_FIRST_NAME,
               V_LAST_NAME,
               V_OLD_PLAN_ID,
               V_OLD_START_DATE,
               V_OLD_END_DATE,
               V_OLD_STATUS
        FROM MEMBERS_GM
        WHERE MEMBER_ID = V_MEMBER_ID
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR('MEMBER ID DOES NOT EXIST.');
            RETURN;
    END;


    --------------------------------------------------
    -- 5. CHECK MEMBER EXPIRY
    --------------------------------------------------

    IF UPPER(TRIM(V_OLD_STATUS)) <> 'EXPIRED' THEN

        DISPLAY_ERROR(
            'ONLY EXPIRED MEMBERS CAN RENEW THEIR MEMBERSHIP. CURRENT STATUS: ' ||
            V_OLD_STATUS
        );

        RETURN;

    END IF;

    IF V_OLD_END_DATE IS NULL
       OR TRUNC(V_OLD_END_DATE) >= TRUNC(SYSDATE) THEN

        DISPLAY_ERROR(
            'MEMBERSHIP END DATE HAS NOT PASSED. RENEWAL IS NOT ALLOWED.'
        );

        RETURN;

    END IF;


    --------------------------------------------------
    -- 6. FETCH AND VALIDATE NEW MEMBERSHIP PLAN
    --------------------------------------------------

    BEGIN
        SELECT DURATION_MONTHS,
               STATUS,
               PRICE
        INTO   V_DURATION,
               V_PLAN_STATUS,
               V_PLAN_PRICE
        FROM MEMBERSHIP_PLANS_GM
        WHERE PLAN_ID = V_PLAN_ID;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DISPLAY_ERROR('PLAN ID DOES NOT EXIST.');
            RETURN;
    END;

    IF UPPER(TRIM(V_PLAN_STATUS)) <> 'ACTIVE' THEN

        DISPLAY_ERROR(
            'SELECTED MEMBERSHIP PLAN IS NOT ACTIVE.'
        );

        RETURN;

    END IF;

    IF V_DURATION IS NULL OR V_DURATION <= 0 THEN

        DISPLAY_ERROR('INVALID MEMBERSHIP PLAN DURATION.');
        RETURN;

    END IF;


    --------------------------------------------------
    -- 7. CONVERT PLAN PRICE INTO PAYMENT AMOUNT
    --------------------------------------------------

    V_NUMERIC_PRICE := REGEXP_REPLACE(
        TRIM(V_PLAN_PRICE),
        '[^0-9.]',
        ''
    );

    IF V_NUMERIC_PRICE IS NULL
       OR NOT REGEXP_LIKE(
           V_NUMERIC_PRICE,
           '^[0-9]+([.][0-9]{1,2})?$'
       ) THEN

        DISPLAY_ERROR(
            'INVALID MEMBERSHIP PLAN PRICE. PLEASE CHECK THE PLAN DETAILS.'
        );

        RETURN;

    END IF;

    V_AMOUNT := TO_NUMBER(V_NUMERIC_PRICE);


    --------------------------------------------------
    -- 8. VALIDATE PAYMENT AMOUNT
    --------------------------------------------------

    IF V_AMOUNT <= 0 OR V_AMOUNT > 999999.99 THEN

        DISPLAY_ERROR(
            'INVALID PAYMENT AMOUNT. PAYMENT AMOUNT MUST BE GREATER THAN ZERO.'
        );

        RETURN;

    END IF;


    --------------------------------------------------
    -- 9. CALCULATE NEW MEMBERSHIP DATES
    --------------------------------------------------

    V_NEW_START_DATE := TRUNC(SYSDATE);

    V_NEW_END_DATE :=
        ADD_MONTHS(V_NEW_START_DATE, V_DURATION) - 1;


    --------------------------------------------------
    -- 10. GENERATE PAYMENT ID
    --------------------------------------------------

    V_PAYMENT_ID := PAYMENT_ID_SEQ.NEXTVAL;


    --------------------------------------------------
    -- 11. INSERT NEW PENDING PAYMENT
    --------------------------------------------------

    INSERT INTO PAYMENTS_GM
    (
        PAYMENT_ID,
        MEMBER_ID,
        PLAN_ID,
        PAYMENT_DATE,
        AMOUNT_PAID,
        PAYMENT_MODE,
        STATUS
    )
    VALUES
    (
        V_PAYMENT_ID,
        V_MEMBER_ID,
        V_PLAN_ID,
        SYSDATE,
        V_AMOUNT,
        V_PAYMENT_MODE,
        'Pending'
    );


    --------------------------------------------------
    -- 12. UPDATE EXISTING MEMBER RECORD
    --------------------------------------------------

    UPDATE MEMBERS_GM
    SET PLAN_ID               = V_PLAN_ID,
        MEMBERSHIP_START_DATE = V_NEW_START_DATE,
        MEMBERSHIP_END_DATE   = V_NEW_END_DATE,
        STATUS                = 'Pending'
    WHERE MEMBER_ID = V_MEMBER_ID;


    --------------------------------------------------
    -- 13. DISPLAY SUCCESS DETAILS
    --------------------------------------------------

    DBMS_OUTPUT.PUT_LINE(CHR(10) ||
        '========================================');

    DBMS_OUTPUT.PUT_LINE('MEMBERSHIP RENEWED SUCCESSFULLY');

    DBMS_OUTPUT.PUT_LINE('========================================');

    DBMS_OUTPUT.PUT_LINE('MEMBER ID          : ' || V_MEMBER_ID);

    DBMS_OUTPUT.PUT_LINE('MEMBER NAME        : ' ||
        V_FIRST_NAME || ' ' || V_LAST_NAME);

    DBMS_OUTPUT.PUT_LINE('OLD PLAN ID        : ' || V_OLD_PLAN_ID);

    DBMS_OUTPUT.PUT_LINE('NEW PLAN ID        : ' || V_PLAN_ID);

    DBMS_OUTPUT.PUT_LINE('OLD START DATE     : ' ||
        NVL(TO_CHAR(V_OLD_START_DATE, 'DD-MON-YYYY'), 'NULL'));

    DBMS_OUTPUT.PUT_LINE('NEW START DATE     : ' ||
        TO_CHAR(V_NEW_START_DATE, 'DD-MON-YYYY'));

    DBMS_OUTPUT.PUT_LINE('OLD END DATE       : ' ||
        NVL(TO_CHAR(V_OLD_END_DATE, 'DD-MON-YYYY'), 'NULL'));

    DBMS_OUTPUT.PUT_LINE('NEW END DATE       : ' ||
        TO_CHAR(V_NEW_END_DATE, 'DD-MON-YYYY'));

    DBMS_OUTPUT.PUT_LINE('OLD STATUS         : ' || V_OLD_STATUS);

    DBMS_OUTPUT.PUT_LINE('NEW STATUS         : Pending');

    DBMS_OUTPUT.PUT_LINE('----------------------------------------');

    DBMS_OUTPUT.PUT_LINE('PAYMENT DETAILS');

    DBMS_OUTPUT.PUT_LINE('PAYMENT ID         : ' || V_PAYMENT_ID);

    DBMS_OUTPUT.PUT_LINE('PAYMENT AMOUNT     : ' || TO_CHAR(V_AMOUNT, 'FM9999990.00'));

    DBMS_OUTPUT.PUT_LINE('PAYMENT MODE       : ' || V_PAYMENT_MODE);

    DBMS_OUTPUT.PUT_LINE('PAYMENT STATUS     : Pending');

    DBMS_OUTPUT.PUT_LINE(
        '========================================'
    );


EXCEPTION
    WHEN OTHERS THEN

        ROLLBACK TO BEFORE_MEMBERSHIP_RENEWAL;

        V_ERROR_MESSAGE := SQLERRM;

        IF INSTR(V_ERROR_MESSAGE, ':') > 0 THEN
            V_ERROR_MESSAGE :=
                SUBSTR(
                    V_ERROR_MESSAGE,
                    INSTR(V_ERROR_MESSAGE, ':') + 1
                );
        END IF;

        V_ERROR_MESSAGE :=
            TRIM(
                REGEXP_REPLACE(
                    V_ERROR_MESSAGE,
                    'ORA-[0-9]+:',
                    ''
                )
            );

        DISPLAY_ERROR(V_ERROR_MESSAGE);

END;


------------------------------------------------------------
-- UPDATE PAYMENT
------------------------------------------------------------
PROCEDURE UPDATE_PAYMENT_GM
(
    P_PAYMENT_ID   IN NUMBER,
    P_PAYMENT_MODE IN VARCHAR2,
    P_STATUS       IN VARCHAR2
)
AS
    V_PAYMENT_ID       PAYMENTS_GM.PAYMENT_ID%TYPE;
    V_MEMBER_ID        PAYMENTS_GM.MEMBER_ID%TYPE;
    V_OLD_MODE         PAYMENTS_GM.PAYMENT_MODE%TYPE;
    V_OLD_STATUS       PAYMENTS_GM.STATUS%TYPE;
    V_NEW_MODE         PAYMENTS_GM.PAYMENT_MODE%TYPE;
    V_NEW_STATUS       PAYMENTS_GM.STATUS%TYPE;
    V_FIRST_NAME       MEMBERS_GM.FIRST_NAME%TYPE;
    V_LAST_NAME        MEMBERS_GM.LAST_NAME%TYPE;
    V_ERROR_MESSAGE    VARCHAR2(2000);
BEGIN
    SAVEPOINT BEFORE_PAYMENT_UPDATE;

    IF P_PAYMENT_ID IS NULL OR P_PAYMENT_ID <= 0 THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: VALID PAYMENT ID IS REQUIRED.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('AVAILABLE DETAILS:');
        DISPLAY_PAYMENTS_GM;
        RETURN;
    END IF;

    IF P_STATUS IS NULL OR TRIM(P_STATUS) IS NULL
       OR P_STATUS = '<<STATUS_NOT_PROVIDED>>' THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: PAYMENT STATUS IS REQUIRED.');
        DBMS_OUTPUT.PUT_LINE('ONLY PENDING TO SUCCESS IS ALLOWED.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    END IF;

    V_NEW_STATUS := INITCAP(LOWER(TRIM(P_STATUS)));
    IF V_NEW_STATUS <> 'Success' THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: ONLY PENDING TO SUCCESS IS ALLOWED.');
        DBMS_OUTPUT.PUT_LINE('USE DELETE_PAYMENT_GM TO CANCEL A PAYMENT.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    END IF;

    IF P_PAYMENT_MODE IS NOT NULL AND TRIM(P_PAYMENT_MODE) IS NOT NULL THEN
        V_NEW_MODE := INITCAP(LOWER(TRIM(P_PAYMENT_MODE)));
        IF V_NEW_MODE NOT IN ('Cash', 'Card', 'Upi') THEN
            DBMS_OUTPUT.PUT_LINE('========================================');
            DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATE FAILED');
            DBMS_OUTPUT.PUT_LINE('ERROR: INVALID PAYMENT MODE. AVAILABLE MODES ARE CASH, CARD AND UPI.');
            DBMS_OUTPUT.PUT_LINE('========================================');
            RETURN;
        END IF;
    END IF;

    BEGIN
        SELECT MEMBER_ID, PAYMENT_MODE, STATUS
        INTO V_MEMBER_ID, V_OLD_MODE, V_OLD_STATUS
        FROM PAYMENTS_GM
        WHERE PAYMENT_ID = P_PAYMENT_ID
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('========================================');
            DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATE FAILED');
            DBMS_OUTPUT.PUT_LINE('ERROR: PAYMENT ID DOES NOT EXIST.');
            DBMS_OUTPUT.PUT_LINE('========================================');
            RETURN;
    END;

    IF UPPER(TRIM(V_OLD_STATUS)) <> 'PENDING' THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: ONLY PENDING PAYMENTS CAN BE UPDATED.');
        DBMS_OUTPUT.PUT_LINE('CURRENT PAYMENT STATUS: ' || V_OLD_STATUS);
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    END IF;

    IF V_NEW_MODE IS NOT NULL THEN
        UPDATE PAYMENTS_GM
        SET PAYMENT_MODE = V_NEW_MODE,
            STATUS = 'Success'
        WHERE PAYMENT_ID = P_PAYMENT_ID;
    ELSE
        UPDATE PAYMENTS_GM
        SET STATUS = 'Success'
        WHERE PAYMENT_ID = P_PAYMENT_ID;
    END IF;

    UPDATE MEMBERS_GM
    SET STATUS = 'Active'
    WHERE MEMBER_ID = V_MEMBER_ID
      AND UPPER(TRIM(STATUS)) = 'PENDING';

    SELECT FIRST_NAME, LAST_NAME
    INTO V_FIRST_NAME, V_LAST_NAME
    FROM MEMBERS_GM
    WHERE MEMBER_ID = V_MEMBER_ID;

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('PAYMENT ID       : ' || P_PAYMENT_ID);
    DBMS_OUTPUT.PUT_LINE('MEMBER NAME      : ' || V_FIRST_NAME || ' ' || V_LAST_NAME);
    DBMS_OUTPUT.PUT_LINE('OLD PAYMENT MODE : ' || V_OLD_MODE);
    DBMS_OUTPUT.PUT_LINE('NEW PAYMENT MODE : ' || NVL(V_NEW_MODE, V_OLD_MODE));
    DBMS_OUTPUT.PUT_LINE('OLD STATUS       : ' || V_OLD_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW STATUS       : Success');
    DBMS_OUTPUT.PUT_LINE('MEMBER STATUS    : Active (if previously Pending)');
    DBMS_OUTPUT.PUT_LINE('========================================');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO BEFORE_PAYMENT_UPDATE;
        V_ERROR_MESSAGE := REGEXP_REPLACE(SQLERRM, '^ORA-[0-9]+: *', '');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT UPDATE FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(V_ERROR_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');
END UPDATE_PAYMENT_GM;


------------------------------------------------------------
-- DELETE (SOFT-CANCEL) PAYMENT
------------------------------------------------------------
PROCEDURE DELETE_PAYMENT_GM
(
    P_PAYMENT_ID IN VARCHAR2
)
AS
    V_PAYMENT_ID       PAYMENTS_GM.PAYMENT_ID%TYPE;
    V_MEMBER_ID        PAYMENTS_GM.MEMBER_ID%TYPE;
    V_OLD_STATUS       PAYMENTS_GM.STATUS%TYPE;
    V_MEMBER_STATUS    MEMBERS_GM.STATUS%TYPE;
    V_ERROR_MESSAGE    VARCHAR2(2000);
BEGIN
    SAVEPOINT BEFORE_PAYMENT_CANCELLATION;

    IF P_PAYMENT_ID IS NULL OR TRIM(P_PAYMENT_ID) IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: PAYMENT ID IS REQUIRED.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    END IF;

    IF NOT REGEXP_LIKE(TRIM(P_PAYMENT_ID), '^[0-9]+$') THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: PAYMENT ID MUST CONTAIN ONLY NUMERIC DIGITS.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    END IF;

    V_PAYMENT_ID := TO_NUMBER(TRIM(P_PAYMENT_ID));
    IF V_PAYMENT_ID <= 0 THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: PAYMENT ID MUST BE GREATER THAN ZERO.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    END IF;

    BEGIN
        SELECT MEMBER_ID, STATUS
        INTO V_MEMBER_ID, V_OLD_STATUS
        FROM PAYMENTS_GM
        WHERE PAYMENT_ID = V_PAYMENT_ID
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('========================================');
            DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
            DBMS_OUTPUT.PUT_LINE('ERROR: PAYMENT ID DOES NOT EXIST.');
            DBMS_OUTPUT.PUT_LINE('========================================');
            RETURN;
    END;

    IF UPPER(TRIM(V_OLD_STATUS)) = 'SUCCESS' THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: SUCCESSFUL PAYMENTS CANNOT BE CANCELLED.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    ELSIF UPPER(TRIM(V_OLD_STATUS)) = 'CANCELLED' THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: PAYMENT IS ALREADY CANCELLED.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    ELSIF UPPER(TRIM(V_OLD_STATUS)) <> 'PENDING' THEN
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: ONLY PENDING PAYMENTS CAN BE CANCELLED.');
        DBMS_OUTPUT.PUT_LINE('========================================');
        RETURN;
    END IF;

    UPDATE PAYMENTS_GM
    SET STATUS = 'Cancelled'
    WHERE PAYMENT_ID = V_PAYMENT_ID;

    UPDATE MEMBERS_GM
    SET STATUS = 'Cancelled'
    WHERE MEMBER_ID = V_MEMBER_ID
      AND UPPER(TRIM(STATUS)) = 'PENDING';

    SELECT STATUS
    INTO V_MEMBER_STATUS
    FROM MEMBERS_GM
    WHERE MEMBER_ID = V_MEMBER_ID;

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('PAYMENT ID       : ' || V_PAYMENT_ID);
    DBMS_OUTPUT.PUT_LINE('OLD STATUS       : ' || V_OLD_STATUS);
    DBMS_OUTPUT.PUT_LINE('NEW STATUS       : Cancelled');
    DBMS_OUTPUT.PUT_LINE('MEMBER ID        : ' || V_MEMBER_ID);
    DBMS_OUTPUT.PUT_LINE('MEMBER STATUS    : ' || V_MEMBER_STATUS);
    DBMS_OUTPUT.PUT_LINE('========================================');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO BEFORE_PAYMENT_CANCELLATION;
        V_ERROR_MESSAGE := REGEXP_REPLACE(SQLERRM, '^ORA-[0-9]+: *', '');
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('PAYMENT CANCELLATION FAILED');
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || UPPER(V_ERROR_MESSAGE));
        DBMS_OUTPUT.PUT_LINE('========================================');
END DELETE_PAYMENT_GM;


------------------------------------------------------------
-- SYSTEM PROCEDURE USED BY THE CLASS COMPLETION SCHEDULER
------------------------------------------------------------
PROCEDURE COMPLETE_PASSED_CLASSES_GM
AS
    V_COMPLETED_COUNT NUMBER := 0;
BEGIN
    UPDATE CLASS_SCHEDULE_GM
    SET STATUS = 'Completed'
    WHERE UPPER(TRIM(STATUS)) = 'SCHEDULED'
      AND CLASS_DATE IS NOT NULL
      AND END_TIME IS NOT NULL
      AND REGEXP_LIKE(TRIM(END_TIME), '^[0-2][0-9]:[0-5][0-9](:[0-5][0-9])?$')
      AND CASE
            WHEN LENGTH(TRIM(END_TIME)) = 8 THEN
                TO_DATE(TO_CHAR(CLASS_DATE, 'YYYYMMDD') || ' ' || TRIM(END_TIME),
                        'YYYYMMDD HH24:MI:SS')
            ELSE
                TO_DATE(TO_CHAR(CLASS_DATE, 'YYYYMMDD') || ' ' || TRIM(END_TIME),
                        'YYYYMMDD HH24:MI')
          END <= SYSDATE;

    V_COMPLETED_COUNT := SQL%ROWCOUNT;

    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('CLASS COMPLETION CHECK COMPLETED');
    DBMS_OUTPUT.PUT_LINE('CLASSES MARKED COMPLETED: ' || V_COMPLETED_COUNT);
    DBMS_OUTPUT.PUT_LINE('========================================');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('CLASS COMPLETION FAILED: ' || SQLERRM);
        RAISE;
END COMPLETE_PASSED_CLASSES_GM;

END GFMS;
/
