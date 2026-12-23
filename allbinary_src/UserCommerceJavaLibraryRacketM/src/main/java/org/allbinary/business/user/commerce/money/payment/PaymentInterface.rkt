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
;; package org.allbinary.business.user.commerce.money.payment

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PaymentInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.PaymentInterface")
    (define/public (jm_setName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setName")))
    (define/public (jm_setType_1 _value)
      (raise (JR.newException "AbstractMethodError" "setType")))
    (define/public (jm_setExpiration_1 _value)
      (raise (JR.newException "AbstractMethodError" "setExpiration")))
    (define/public (jm_setNumber_1 _value)
      (raise (JR.newException "AbstractMethodError" "setNumber")))
    (define/public (jm_getId_0)
      (raise (JR.newException "AbstractMethodError" "getId")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getType_0)
      (raise (JR.newException "AbstractMethodError" "getType")))
    (define/public (jm_getExpiration_0)
      (raise (JR.newException "AbstractMethodError" "getExpiration")))
    (define/public (jm_getEncryption_0)
      (raise (JR.newException "AbstractMethodError" "getEncryption")))
    (define/public (jm_getNumber_0)
      (raise (JR.newException "AbstractMethodError" "getNumber")))
    (define/public (jm_getLastFour_0)
      (raise (JR.newException "AbstractMethodError" "getLastFour")))
    (define/public (jm_isDefault_0)
      (raise (JR.newException "AbstractMethodError" "isDefault")))))
(define (PaymentInterface.jclassValue) PaymentInterface%)
(JR.registerType "PaymentInterface" PaymentInterface%)

(define (PaymentInterface.jinit_0 this)
  (void))
(define (PaymentInterface.jnew_0)
  (define this (new PaymentInterface% [jclass "PaymentInterface"]))
  (PaymentInterface.jinit_0 this)
  this)



