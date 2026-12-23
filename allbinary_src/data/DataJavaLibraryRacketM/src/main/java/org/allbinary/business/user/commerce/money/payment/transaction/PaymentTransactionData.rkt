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
;; package org.allbinary.business.user.commerce.money.payment.transaction

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PaymentTransactionData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.transaction.PaymentTransactionData")))
(define (PaymentTransactionData.jclassValue) PaymentTransactionData%)
(JR.registerType "PaymentTransactionData" PaymentTransactionData%)

(define PaymentTransactionData.jcell_NAME 'jnone)
(define (PaymentTransactionData.jstatic_NAME)
  (when (eq? PaymentTransactionData.jcell_NAME 'jnone) (set! PaymentTransactionData.jcell_NAME "PAYMENTTRANSACTION_NAME"))
  PaymentTransactionData.jcell_NAME)
(define (PaymentTransactionData.jsetstatic_NAME value) (set! PaymentTransactionData.jcell_NAME value))

(define (PaymentTransactionData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PaymentTransactionData.jnew_0)
  (define this (new PaymentTransactionData% [jclass "PaymentTransactionData"]))
  (PaymentTransactionData.jinit_0 this)
  this)



