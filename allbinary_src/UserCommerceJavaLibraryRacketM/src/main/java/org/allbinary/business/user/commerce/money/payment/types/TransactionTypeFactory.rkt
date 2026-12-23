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
(lazy-require ["./TransactionType.rkt" (TransactionType.jnew_1)])
(provide (all-defined-out))

(define TransactionTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory")
    (field [f_SALE JR.null])
    (field [f_CREDIT JR.null])
    (field [f_AUTHORIZATION JR.null])
    (field [f_DELAYEDCAPTURE JR.null])
    (field [f_VOID JR.null])
    (field [f_INQUIRY JR.null])))
(define (TransactionTypeFactory.jclassValue) TransactionTypeFactory%)
(JR.registerType "TransactionTypeFactory" TransactionTypeFactory%)

(define TransactionTypeFactory.jcell_instance 'jnone)
(define (TransactionTypeFactory.jstatic_instance)
  (when (eq? TransactionTypeFactory.jcell_instance 'jnone) (set! TransactionTypeFactory.jcell_instance (TransactionTypeFactory.jnew_0)))
  TransactionTypeFactory.jcell_instance)
(define (TransactionTypeFactory.jsetstatic_instance value) (set! TransactionTypeFactory.jcell_instance value))

(define (TransactionTypeFactory.jinit_0 this)
    (set-field! f_SALE this (TransactionType.jnew_1 "Sale"))
    (set-field! f_CREDIT this (TransactionType.jnew_1 "Credit"))
    (set-field! f_AUTHORIZATION this (TransactionType.jnew_1 "Authorization"))
    (set-field! f_DELAYEDCAPTURE this (TransactionType.jnew_1 "Delayed Capture"))
    (set-field! f_VOID this (TransactionType.jnew_1 "Void"))
    (set-field! f_INQUIRY this (TransactionType.jnew_1 "Inquiry"))
  (void))
(define (TransactionTypeFactory.jnew_0)
  (define this (new TransactionTypeFactory% [jclass "TransactionTypeFactory"]))
  (TransactionTypeFactory.jinit_0 this)
  this)

(define (TransactionTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransactionTypeFactory.jstatic_instance)))))



