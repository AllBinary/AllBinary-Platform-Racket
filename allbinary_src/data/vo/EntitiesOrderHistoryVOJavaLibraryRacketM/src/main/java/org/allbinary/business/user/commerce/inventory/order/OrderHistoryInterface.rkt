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
(provide (all-defined-out))

(define OrderHistoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface")
    (define/public (jm_setUserName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setUserName")))
    (define/public (jm_setDefaultShippingAddress_1 _shippingAddress)
      (raise (JR.newException "AbstractMethodError" "setDefaultShippingAddress")))
    (define/public (jm_setBillingAddress_1 _billingAddress)
      (raise (JR.newException "AbstractMethodError" "setBillingAddress")))
    (define/public (jm_setPaymentInfo_1 _payment)
      (raise (JR.newException "AbstractMethodError" "setPaymentInfo")))
    (define/public (jm_setShipDate_1 _value)
      (raise (JR.newException "AbstractMethodError" "setShipDate")))
    (define/public (jm_setOrderDate_1 _value)
      (raise (JR.newException "AbstractMethodError" "setOrderDate")))
    (define/public (jm_setTransDate_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTransDate")))
    (define/public (jm_setCancelDate_1 _value)
      (raise (JR.newException "AbstractMethodError" "setCancelDate")))
    (define/public (jm_setStatus_1 _value)
      (raise (JR.newException "AbstractMethodError" "setStatus")))
    (define/public (jm_setSubTotal_1 _value)
      (raise (JR.newException "AbstractMethodError" "setSubTotal")))
    (define/public (jm_setShippingCost_1 _value)
      (raise (JR.newException "AbstractMethodError" "setShippingCost")))
    (define/public (jm_setTaxes_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTaxes")))
    (define/public (jm_setTotal_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTotal")))
    (define/public (jm_getUserName_0)
      (raise (JR.newException "AbstractMethodError" "getUserName")))
    (define/public (jm_getShippingAddress_0)
      (raise (JR.newException "AbstractMethodError" "getShippingAddress")))
    (define/public (jm_getBillingAddress_0)
      (raise (JR.newException "AbstractMethodError" "getBillingAddress")))
    (define/public (jm_getPaymentInfo_0)
      (raise (JR.newException "AbstractMethodError" "getPaymentInfo")))
    (define/public (jm_getShipDate_0)
      (raise (JR.newException "AbstractMethodError" "getShipDate")))
    (define/public (jm_getOrderDate_0)
      (raise (JR.newException "AbstractMethodError" "getOrderDate")))
    (define/public (jm_getTransDate_0)
      (raise (JR.newException "AbstractMethodError" "getTransDate")))
    (define/public (jm_getCancelDate_0)
      (raise (JR.newException "AbstractMethodError" "getCancelDate")))
    (define/public (jm_getStatus_0)
      (raise (JR.newException "AbstractMethodError" "getStatus")))
    (define/public (jm_getSubTotal_0)
      (raise (JR.newException "AbstractMethodError" "getSubTotal")))
    (define/public (jm_getShippingCost_0)
      (raise (JR.newException "AbstractMethodError" "getShippingCost")))
    (define/public (jm_getTaxes_0)
      (raise (JR.newException "AbstractMethodError" "getTaxes")))
    (define/public (jm_getTotal_0)
      (raise (JR.newException "AbstractMethodError" "getTotal")))
    (define/public (jm_getPaymentMethod_0)
      (raise (JR.newException "AbstractMethodError" "getPaymentMethod")))))
(define (OrderHistoryInterface.jclassValue) OrderHistoryInterface%)
(JR.registerType "OrderHistoryInterface" OrderHistoryInterface%)

(define (OrderHistoryInterface.jinit_0 this)
  (void))
(define (OrderHistoryInterface.jnew_0)
  (define this (new OrderHistoryInterface% [jclass "OrderHistoryInterface"]))
  (OrderHistoryInterface.jinit_0 this)
  this)



