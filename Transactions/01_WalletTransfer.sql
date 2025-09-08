DO $$
BEGIN;

UPDATE "StudentWallets" SET balance = balance - 50 WHERE studentid = 1;

UPDATE "StudentWallets" SET balance = balance + 50 WHERE studentid = 2;

IF ((SELECT balance FROM "StudentWallets" WHERE studentid = 1) < 0 ) THEN
    INSERT INTO "TransferLogs"(fromstudentid, tostudentid, status) VALUES 
    (1,2, 'INSUFFICIENT_FUNDS');
    
    RAISE EXCEPTION 'INSUFFICIENT_FUNDS';
ELSE
    INSERT INTO "TransferLogs"(fromstudentid, tostudentid, status) VALUES
        (1,2, 'AOKAY');
END IF;

COMMIT;
END $$;

/*Doesn't work, the if-else seems not to work without the DO block, and the error case doesn't seem to work with it.