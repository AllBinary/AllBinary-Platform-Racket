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
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define PaymentTransactionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface")
    (define/public (jm_getOrderHistory_0)
      (raise (JR.newException "AbstractMethodError" "getOrderHistory")))))
(define (PaymentTransactionInterface.jclassValue) PaymentTransactionInterface%)
(JR.registerType "PaymentTransactionInterface" PaymentTransactionInterface%)

(define (PaymentTransactionInterface.jinit_0 this)
  (void))
(define (PaymentTransactionInterface.jnew_0)
  (define this (new PaymentTransactionInterface% [jclass "PaymentTransactionInterface"]))
  (PaymentTransactionInterface.jinit_0 this)
  this)



