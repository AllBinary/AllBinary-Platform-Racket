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
;; package org.allbinary.business.user.commerce.inventory.order

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/generator/OrderIdGenerator.rkt" (OrderIdGenerator.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity.rkt" (OrderHistoryEntity.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntity.rkt" (OrderItemsEntity.jnew_0)])
(provide (all-defined-out))

(define OrderProcessorUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil")
    (field [f_ORDER_PROCESSED JR.null])
    (define/public (jm_process_2 _userName _order)
    (let ([_orderItems JR.null][_orderHistory JR.null])
      (let/ec jreturn
        (set! _orderItems (OrderItemsEntity.jnew_0))
        (set! _orderHistory (OrderHistoryEntity.jnew_0))
        (JR.send _order jm_setId_1 (JR.send (OrderIdGenerator.jnew_0) jm_getNext_0))
        (JR.send _orderItems jm_insert_2 _userName _order)
        (JR.send _orderHistory jm_insert_2 _userName _order)
        (jreturn (JR.get-field f_ORDER_PROCESSED this)))))))
(define (OrderProcessorUtil.jclassValue) OrderProcessorUtil%)
(JR.registerType "OrderProcessorUtil" OrderProcessorUtil%)

(define OrderProcessorUtil.jcell_instance 'jnone)
(define (OrderProcessorUtil.jstatic_instance)
  (when (eq? OrderProcessorUtil.jcell_instance 'jnone) (set! OrderProcessorUtil.jcell_instance (OrderProcessorUtil.jnew_0)))
  OrderProcessorUtil.jcell_instance)
(define (OrderProcessorUtil.jsetstatic_instance value) (set! OrderProcessorUtil.jcell_instance value))

(define (OrderProcessorUtil.jinit_0 this)
    (set-field! f_ORDER_PROCESSED this "Order Processed")
  (void))
(define (OrderProcessorUtil.jnew_0)
  (define this (new OrderProcessorUtil% [jclass "OrderProcessorUtil"]))
  (OrderProcessorUtil.jinit_0 this)
  this)

(define (OrderProcessorUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OrderProcessorUtil.jstatic_instance)))))



