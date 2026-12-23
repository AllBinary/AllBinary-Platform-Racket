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

(define PaymentException%
  (class Exception%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.PaymentException")))
(define (PaymentException.jclassValue) PaymentException%)
(JR.registerType "PaymentException" PaymentException%)

(define (PaymentException.jinit_1 this _error)
  (JR.superInit this 'jsuper_1 _error)
    (let ()
      (let/ec jreturn
        (void))))
(define (PaymentException.jnew_1 _error)
  (define this (new PaymentException% [jclass "PaymentException"]))
  (PaymentException.jinit_1 this _error)
  this)



