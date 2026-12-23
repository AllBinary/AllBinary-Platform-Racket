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
  "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define OrderItemsEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityInterface")
    (define/public (jm_setStatus_3 _orderId _groupId _status)
      (raise (JR.newException "AbstractMethodError" "setStatus")))
    (define/public (jm_isEverythingShipped_1 _orderId)
      (raise (JR.newException "AbstractMethodError" "isEverythingShipped")))
    (define/public (jm_getBasketReview_1 _orderId)
      (raise (JR.newException "AbstractMethodError" "getBasketReview")))
    (define/public (jm_insert_2 _userName _order)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))))
(define (OrderItemsEntityInterface.jclassValue) OrderItemsEntityInterface%)
(JR.registerType "OrderItemsEntityInterface" OrderItemsEntityInterface%)

(define (OrderItemsEntityInterface.jinit_0 this)
  (void))
(define (OrderItemsEntityInterface.jnew_0)
  (define this (new OrderItemsEntityInterface% [jclass "OrderItemsEntityInterface"]))
  (OrderItemsEntityInterface.jinit_0 this)
  this)



