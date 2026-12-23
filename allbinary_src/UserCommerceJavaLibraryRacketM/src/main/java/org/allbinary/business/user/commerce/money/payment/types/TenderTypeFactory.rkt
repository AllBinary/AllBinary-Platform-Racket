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
(lazy-require ["./TenderType.rkt" (TenderType.jnew_1)])
(provide (all-defined-out))

(define TenderTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory")
    (field [f_CREDITCARD JR.null])
    (field [f_CHECK JR.null])
    (field [f_ACH JR.null])))
(define (TenderTypeFactory.jclassValue) TenderTypeFactory%)
(JR.registerType "TenderTypeFactory" TenderTypeFactory%)

(define TenderTypeFactory.jcell_instance 'jnone)
(define (TenderTypeFactory.jstatic_instance)
  (when (eq? TenderTypeFactory.jcell_instance 'jnone) (set! TenderTypeFactory.jcell_instance (TenderTypeFactory.jnew_0)))
  TenderTypeFactory.jcell_instance)
(define (TenderTypeFactory.jsetstatic_instance value) (set! TenderTypeFactory.jcell_instance value))

(define (TenderTypeFactory.jinit_0 this)
    (set-field! f_CREDITCARD this (TenderType.jnew_1 "Credit Card"))
    (set-field! f_CHECK this (TenderType.jnew_1 "Check"))
    (set-field! f_ACH this (TenderType.jnew_1 "Ach"))
  (void))
(define (TenderTypeFactory.jnew_0)
  (define this (new TenderTypeFactory% [jclass "TenderTypeFactory"]))
  (TenderTypeFactory.jinit_0 this)
  this)

(define (TenderTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TenderTypeFactory.jstatic_instance)))))



