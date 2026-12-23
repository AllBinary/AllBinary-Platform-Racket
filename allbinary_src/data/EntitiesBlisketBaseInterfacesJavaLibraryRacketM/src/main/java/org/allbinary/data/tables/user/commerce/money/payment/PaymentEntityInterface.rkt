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
;; package org.allbinary.data.tables.user.commerce.money.payment

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"
  "../../../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define PaymentEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface")
    (define/public (jm_getLastId_1 _userName)
      (raise (JR.newException "AbstractMethodError" "getLastId")))
    (define/public (jm_setDefault_2 _userName _index)
      (raise (JR.newException "AbstractMethodError" "setDefault")))
    (define/public (jm_getDefault_1 _userName)
      (raise (JR.newException "AbstractMethodError" "getDefault")))
    (define/public (jm_get_1 _userName)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_add_2 _userName _paymentInterface)
      (raise (JR.newException "AbstractMethodError" "add")))
    (define/public (jm_remove_2 _userName _index)
      (raise (JR.newException "AbstractMethodError" "remove")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))))
(define (PaymentEntityInterface.jclassValue) PaymentEntityInterface%)
(JR.registerType "PaymentEntityInterface" PaymentEntityInterface%)

(define (PaymentEntityInterface.jinit_0 this)
  (void))
(define (PaymentEntityInterface.jnew_0)
  (define this (new PaymentEntityInterface% [jclass "PaymentEntityInterface"]))
  (PaymentEntityInterface.jinit_0 this)
  this)



