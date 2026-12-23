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
;; package org.allbinary.data.tables.user.commerce.money.payment.transaction

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define TransactionResultEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityInterface")
    (define/public (jm_getTransactionResultInterface_1 _orderNumber)
      (raise (JR.newException "AbstractMethodError" "getTransactionResultInterface")))
    (define/public (jm_remove_2 _userName _orderNumber)
      (raise (JR.newException "AbstractMethodError" "remove")))
    (define/public (jm_add_3 _userName _orderNumber _resultInterface)
      (raise (JR.newException "AbstractMethodError" "add")))))
(define (TransactionResultEntityInterface.jclassValue) TransactionResultEntityInterface%)
(JR.registerType "TransactionResultEntityInterface" TransactionResultEntityInterface%)

(define (TransactionResultEntityInterface.jinit_0 this)
  (void))
(define (TransactionResultEntityInterface.jnew_0)
  (define this (new TransactionResultEntityInterface% [jclass "TransactionResultEntityInterface"]))
  (TransactionResultEntityInterface.jinit_0 this)
  this)



