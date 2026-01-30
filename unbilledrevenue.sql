--WITH ROAMING SEPARATION:
SELECT   MOBILE_NUM,                                                                                                   
         MAX (DECODE (B.CALLTYPE,'CALL', B.AMT_1/1000,0)) VOICE,                                                       
         MAX (DECODE (B.CALLTYPE, 'CALL_FWD', B.AMT_1/1000, 0)) CALL_FWD,                                              
         MAX (DECODE (B.CALLTYPE, 'GPRS', B.AMT_1/1000, 0)) GPRS,                                                      
         MAX (DECODE (B.CALLTYPE, 'SMS', B.AMT_1/1000, 0)) SMS, 
         MAX (DECODE (B.CALLTYPE, 'ROAMING_voice', B.AMT_1/1000, 0)) ROAMING_VOICE, 
         MAX (DECODE (B.CALLTYPE, 'ROAM_SMS', B.AMT_1/1000, 0)) ROAM_SMS, 
         MAX (DECODE (B.CALLTYPE, 'ROAM_GPRS', B.AMT_1/1000, 0)) ROAM_GPRS,                                                     
         MAX (DECODE (B.CALLTYPE, 'MMS', B.AMT_1/1000, 0)) MMS,                                                        
         MAX (DECODE (B.CALLTYPE, 'OT', B.AMT_1/1000, 0)) OT,SUM(AMT_1)/1000 TOTAL                                     
    FROM (SELECT   MOBL_NUM_V MOBILE_NUM,CALLTYPE,SUM(AMT) AMT_1                                                       
              FROM (SELECT A.MOBL_NUM_V, A.PROCESSED_DATE_D DATE_D,                                                    
                           CASE                                                                                        
                              WHEN A.SWITCH_CALL_TYPE_V = '029'                                                        
                                 THEN 'CALL_FWD' 
                              WHEN A.SWITCH_CALL_TYPE_V =ANY ('071','072')                                                        
                                 THEN 'ROAMING_voice'   
                              WHEN A.SWITCH_CALL_TYPE_V = ANY ('075','076')                                                       
                                 THEN 'ROAM_SMS' 
                                 WHEN A.SWITCH_CALL_TYPE_V = ANY ('030','031')                                                       
                                 THEN 'SMS' 
                              WHEN A.SWITCH_CALL_TYPE_V = '080'                                                        
                                 THEN 'ROAM_GPRS'                                                                
                              ELSE                                                                                     
                                    CASE WHEN PRN_SWITCH_TYPE_FNC                                                      
                                     (A.SWITCH_CALL_TYPE_V,                                                            
                                      A.RECORD_TYPE_V,                                                                 
                                      A.DEST_SERVICE_TYPE_CODE_V,                                                      
                                      A.RATING_ZONE_CODE_V,                                                            
                                      A.CALLED_CALLING_NUM_V                                                           
                                     ) IN ('CUG','T','M','R','P','I') THEN                                             
                                     'CALL'                                                                            
                                     ELSE                                                                              
                                     PRN_SWITCH_TYPE_FNC                                                               
                                     (A.SWITCH_CALL_TYPE_V,                                                            
                                      A.RECORD_TYPE_V,                                                                 
                                      A.DEST_SERVICE_TYPE_CODE_V,                                                      
                                      A.RATING_ZONE_CODE_V,                                                            
                                      A.CALLED_CALLING_NUM_V                                                           
                                     )                                                                                 
                                    END                                                                                                                                                                                                      
                           END AS CALLTYPE, A.CHARGE_AMOUNT_N AMT                                                      
                      FROM CB_UPLOAD_ALL_CDRS A                                                                        
                     --WHERE BILL_CYCL_FULL_CODE_N = 1.01000001201308E15  
                     WHERE BILL_CYCL_FULL_CODE_N = 1.22000001201702E15                                             
                     )                                                                                                       
GROUP BY MOBL_NUM_V, CALLTYPE)B                                                                   
GROUP BY MOBILE_NUM                                                                                                    
ORDER BY 1                                                                                                            
                    

--ACTIVATION

SELECT SERVICE_KEY_CODE_V, count(*) FROM CB_SUBS_POS_SERVICES
WHERE TRANS_DATE_DT between '22-Mar-2024' and '22-apr-2024'
AND SERV_ACC_LINK_CODE_N IN (select ACCOUNT_LINK_CODE_N from gsm_service_mast where SUB_SERVICE_CODE_V='POSTPAID')
group by SERVICE_KEY_CODE_V

--PRETERMINATION
SELECT * FROM CB_SERV_MAST_VIEW WHERE
PRE_TERMINATE_DATE_D between '22-Mar-2024' and '22-apr-2024'