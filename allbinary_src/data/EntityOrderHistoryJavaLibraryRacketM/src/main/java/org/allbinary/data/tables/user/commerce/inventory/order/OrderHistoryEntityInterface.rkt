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
;; package org.allbinary.data.tables.user.commerce.inventory.order

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define OrderHistoryEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface")
    (define/public (jm_insert_2 _userName _order)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_setStatus_2 _orderId _status)
      (raise (JR.newException "AbstractMethodError" "setStatus")))
    (define/public (jm_setPaymentMethod_2 _orderId _status)
      (raise (JR.newException "AbstractMethodError" "setPaymentMethod")))
    (define/public (jm_getStoreOrders_1 _storeFrontInterface)
      (raise (JR.newException "AbstractMethodError" "getStoreOrders")))
    (define/public (jm_getOrders_1 _userName)
      (raise (JR.newException "AbstractMethodError" "getOrders")))
    (define/public (jm_getOrders_3 _status _fromDate _toDate)
      (raise (JR.newException "AbstractMethodError" "getOrders")))
    (define/public (jm_getOrder_1 _id)
      (raise (JR.newException "AbstractMethodError" "getOrder")))
    (define/public (jm_update_2 _whereHashMap _orderHashMap)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (OrderHistoryEntityInterface.jclassValue) OrderHistoryEntityInterface%)
(JR.registerType "OrderHistoryEntityInterface" OrderHistoryEntityInterface%)

(define (OrderHistoryEntityInterface.jinit_0 this)
  (void))
(define (OrderHistoryEntityInterface.jnew_0)
  (define this (new OrderHistoryEntityInterface% [jclass "OrderHistoryEntityInterface"]))
  (OrderHistoryEntityInterface.jinit_0 this)
  this)



