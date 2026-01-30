/* Step 1 - To find if duplicate records exist for any suscriber code */ 
SELECT SUBSCRIBER_CODE_N, COUNT(1)
                    FROM CB_BLACK_LIST_USER
                   WHERE STATUS_V = 'B'
                GROUP BY SUBSCRIBER_CODE_N
                  HAVING COUNT (1) > 1;

/* Step 2 - Delete the duplicate records for the suscriber code found in step 1 */ 
DELETE
  FROM CB_BLACK_LIST_USER A
 WHERE A.SUBSCRIBER_CODE_N IN (300378)
 AND STATUS_V = 'B'
       AND A.ROWID >
             (SELECT MIN (B.ROWID)
                FROM CB_BLACK_LIST_USER B
               WHERE     A.SUBSCRIBER_CODE_N = B.SUBSCRIBER_CODE_N
               AND STATUS_V = 'B')

COMMIT;


select * from CB_BLACK_LIST_USER where SUBSCRIBER_CODE_N='300378'

update CB_BLACK_LIST_USER set STATUS_V='U', UNBLACKLIST_COMMENTS_V='PAYMENT RECEIVED.AUTO UNBLACKLIST',UNBLACKLISTED_DATE_DT=sysdate where SUBSCRIBER_CODE_N='300378' and STATUS_V='B'


UNBLACKLISTED_DATE_DT