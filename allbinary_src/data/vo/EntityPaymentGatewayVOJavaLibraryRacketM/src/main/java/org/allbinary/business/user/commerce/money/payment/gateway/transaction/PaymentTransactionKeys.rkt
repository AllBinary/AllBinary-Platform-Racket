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

(define PaymentTransactionKeys%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeys")
    (field [f_key JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))))
(define (PaymentTransactionKeys.jclassValue) PaymentTransactionKeys%)
(JR.registerType "PaymentTransactionKeys" PaymentTransactionKeys%)

(define (PaymentTransactionKeys.jinit_1 this _value)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_key this _value))))
(define (PaymentTransactionKeys.jnew_1 _value)
  (define this (new PaymentTransactionKeys% [jclass "PaymentTransactionKeys"]))
  (PaymentTransactionKeys.jinit_1 this _value)
  this)



