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
;; package org.allbinary.business.user.commerce.money.payment.types

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["./CreditCardType.rkt" (CreditCardType.jnew_1)])
(provide (all-defined-out))

(define CreditCardTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.CreditCardTypeFactory")
    (field [f_VISA JR.null])
    (field [f_MASTERCARD JR.null])
    (field [f_DISCOVER JR.null])
    (field [f_AMERICANEXPRESS JR.null])))
(define (CreditCardTypeFactory.jclassValue) CreditCardTypeFactory%)
(JR.registerType "CreditCardTypeFactory" CreditCardTypeFactory%)

(define CreditCardTypeFactory.jcell_instance 'jnone)
(define (CreditCardTypeFactory.jstatic_instance)
  (when (eq? CreditCardTypeFactory.jcell_instance 'jnone) (set! CreditCardTypeFactory.jcell_instance (CreditCardTypeFactory.jnew_0)))
  CreditCardTypeFactory.jcell_instance)
(define (CreditCardTypeFactory.jsetstatic_instance value) (set! CreditCardTypeFactory.jcell_instance value))

(define (CreditCardTypeFactory.jinit_0 this)
    (set-field! f_VISA this (CreditCardType.jnew_1 "Visa"))
    (set-field! f_MASTERCARD this (CreditCardType.jnew_1 "MasterCard"))
    (set-field! f_DISCOVER this (CreditCardType.jnew_1 "Discover"))
    (set-field! f_AMERICANEXPRESS this (CreditCardType.jnew_1 "AMX"))
  (void))
(define (CreditCardTypeFactory.jnew_0)
  (define this (new CreditCardTypeFactory% [jclass "CreditCardTypeFactory"]))
  (CreditCardTypeFactory.jinit_0 this)
  this)

(define (CreditCardTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CreditCardTypeFactory.jstatic_instance)))))



