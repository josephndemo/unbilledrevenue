SELECT CASL.SERVICE_INFO_V MSISDN,
         CASL.ACCOUNT_CODE_N ACCNT,
         CASL.ACCOUNT_LINK_CODE_N SALC,
         CID.BILL_CYCLE_FULL_CODE_N BILL_CYCLE,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V = '1130000022'
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS ONNET,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V = '1130000025'
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS CUG,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V = '1130000026'
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS OFFNET,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V = '1130000029'
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS CALL_FORWD,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '1130000032', '1130000041' )
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS INTNL,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '1130000042','1130000045',
                '1130000051', '1130000053', '1130000057','1130000063', '1130000064', '1130000050'   )
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS SMS,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ('1130000054','1130000055' )
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS GPRS,
          SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ('1130000014' )
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS RBT,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V in ( '1130000004', '1130000005', '1130000006','1130000065', '1130000066' )
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS ROAMING,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ('1140000003', '1140000004')
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS DEPOSITS,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '2120000001', 
                '2120000006', '2120000007', '2120000008', 
                '2120000009', '2120000010', '2120000012', 
                '2120000013', '2120000014', '2120000015', 
                '2120000017', '4120011400' )
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS CR_NOTES,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V = '2120000005'
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS DR_NOTES,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '2310000001', '2310000005', '2310023100')
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS PCKG_RENT,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V = '2310000004'
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS VAS_RENT, 
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '1140000001', '1140000002') 
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS ONETIME_CRGE,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '1140000005')
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS CONNECT_FEE,           
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '1150000013')
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS POSPRE_CHRG,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN (  '1190000001')
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS OTHER_CRGE,
         SUM(CASE
                WHEN CID.ARTICLE_CODE_V IN ( '4700010001', '4700010002')
                THEN
                   CID.TRANS_AMT_N / 100
                ELSE
                   0.00
             END)
            AS TAX,
         (CSI.INVOICE_AMT_N + CSI.TAX_AMT_N) / 100 INV_AMNT
    FROM CB_ACCOUNT_MASTER CAM,
         CB_ACCOUNT_SERVICE_LIST CASL,
         CB_INVOICE_DETAILS CID,
         CB_ARTICLES CA,
         CB_SUB_INVOICE CSI
   WHERE     CAM.ACCOUNT_CODE_N = CASL.ACCOUNT_CODE_N
         AND CAM.ACCOUNT_LINK_CODE_N = CID.MAIN_ACCOUNT_LINK_CODE_N
         AND CASL.ACCOUNT_LINK_CODE_N = CID.SERV_ACC_LINK_CODE_N
         AND CID.ARTICLE_CODE_V = CA.ARTICLE_CODE_V
         AND CID.TRANS_NUM_V = CSI.TRANS_NUM_V
         AND CASL.ACCOUNT_LINK_CODE_N = CSI.ACCOUNT_LINK_CODE_N
         --AND CAM.ACCOUNT_CODE_N in (2056502)   
         --AND CASL.SERVICE_INFO_V in () /* Use appropriate account code or comment this line to produce the report for all accounts */
         AND CID.BILL_CYCLE_FULL_CODE_N = '1220000012017070' /* Use appropriate bill cycle full code or comment this line to produce the report for all bill cycles */
GROUP BY CASL.SERVICE_INFO_V,
         CASL.ACCOUNT_CODE_N,
         CASL.ACCOUNT_LINK_CODE_N,
         CID.BILL_CYCLE_FULL_CODE_N,
         (CSI.INVOICE_AMT_N + CSI.TAX_AMT_N) / 100
ORDER BY  1,2, 4;
