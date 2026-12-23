#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransactionResultInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface")
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))
    (define/public (jm_getValues_0)
      (raise (JR.newException "AbstractMethodError" "getValues")))
    (define/public (jm_getResult_0)
      (raise (JR.newException "AbstractMethodError" "getResult")))
    (define/public (jm_getPnRef_0)
      (raise (JR.newException "AbstractMethodError" "getPnRef")))
    (define/public (jm_getRespMsg_0)
      (raise (JR.newException "AbstractMethodError" "getRespMsg")))
    (define/public (jm_getAvsAddr_0)
      (raise (JR.newException "AbstractMethodError" "getAvsAddr")))
    (define/public (jm_getAvsZip_0)
      (raise (JR.newException "AbstractMethodError" "getAvsZip")))
    (define/public (jm_getOrigResult_0)
      (raise (JR.newException "AbstractMethodError" "getOrigResult")))
    (define/public (jm_getStatus_0)
      (raise (JR.newException "AbstractMethodError" "getStatus")))
    (define/public (jm_getFraudCode_0)
      (raise (JR.newException "AbstractMethodError" "getFraudCode")))
    (define/public (jm_getFraudMsg_0)
      (raise (JR.newException "AbstractMethodError" "getFraudMsg")))
    (define/public (jm_getErrCode_0)
      (raise (JR.newException "AbstractMethodError" "getErrCode")))
    (define/public (jm_getScore_0)
      (raise (JR.newException "AbstractMethodError" "getScore")))
    (define/public (jm_getReason1_0)
      (raise (JR.newException "AbstractMethodError" "getReason1")))
    (define/public (jm_getReason2_0)
      (raise (JR.newException "AbstractMethodError" "getReason2")))
    (define/public (jm_getReason3_0)
      (raise (JR.newException "AbstractMethodError" "getReason3")))
    (define/public (jm_getException1_0)
      (raise (JR.newException "AbstractMethodError" "getException1")))
    (define/public (jm_getException2_0)
      (raise (JR.newException "AbstractMethodError" "getException2")))
    (define/public (jm_getException3_0)
      (raise (JR.newException "AbstractMethodError" "getException3")))
    (define/public (jm_getException4_0)
      (raise (JR.newException "AbstractMethodError" "getException4")))
    (define/public (jm_getException5_0)
      (raise (JR.newException "AbstractMethodError" "getException5")))
    (define/public (jm_getException6_0)
      (raise (JR.newException "AbstractMethodError" "getException6")))
    (define/public (jm_getException7_0)
      (raise (JR.newException "AbstractMethodError" "getException7")))))
(define (TransactionResultInterface.jclassValue) TransactionResultInterface%)
(JR.registerType "TransactionResultInterface" TransactionResultInterface%)

(define (TransactionResultInterface.jinit_0 this)
  (void))
(define (TransactionResultInterface.jnew_0)
  (define this (new TransactionResultInterface% [jclass "TransactionResultInterface"]))
  (TransactionResultInterface.jinit_0 this)
  this)



