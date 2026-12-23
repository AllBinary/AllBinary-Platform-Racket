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
;; package org.allbinary.business.user.commerce.money.payment.gateway.processor

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define PaymentProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterface")
    (define/public (jm_process_0)
      (raise (JR.newException "AbstractMethodError" "process")))))
(define (PaymentProcessorInterface.jclassValue) PaymentProcessorInterface%)
(JR.registerType "PaymentProcessorInterface" PaymentProcessorInterface%)

(define (PaymentProcessorInterface.jinit_0 this)
  (void))
(define (PaymentProcessorInterface.jnew_0)
  (define this (new PaymentProcessorInterface% [jclass "PaymentProcessorInterface"]))
  (PaymentProcessorInterface.jinit_0 this)
  this)



