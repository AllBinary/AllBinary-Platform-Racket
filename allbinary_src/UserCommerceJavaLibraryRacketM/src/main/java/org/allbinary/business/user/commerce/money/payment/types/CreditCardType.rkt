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
(provide (all-defined-out))

(define CreditCardType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.CreditCardType")
    (field [f_name JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (CreditCardType.jclassValue) CreditCardType%)
(JR.registerType "CreditCardType" CreditCardType%)

(define CreditCardType.jcell_MAXLEN 'jnone)
(define (CreditCardType.jstatic_MAXLEN)
  (when (eq? CreditCardType.jcell_MAXLEN 'jnone) (set! CreditCardType.jcell_MAXLEN 19))
  CreditCardType.jcell_MAXLEN)
(define (CreditCardType.jsetstatic_MAXLEN value) (set! CreditCardType.jcell_MAXLEN value))

(define (CreditCardType.jinit_1 this _cardType)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _cardType))))
(define (CreditCardType.jnew_1 _cardType)
  (define this (new CreditCardType% [jclass "CreditCardType"]))
  (CreditCardType.jinit_1 this _cardType)
  this)



