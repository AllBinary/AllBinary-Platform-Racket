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

(define OrderInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.OrderInterface")
    (define/public (jm_setShippingMethod_1 _shippingType)
      (raise (JR.newException "AbstractMethodError" "setShippingMethod")))
    (define/public (jm_setPaymentMethod_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPaymentMethod")))
    (define/public (jm_setSpecial_1 _special)
      (raise (JR.newException "AbstractMethodError" "setSpecial")))
    (define/public (jm_setStoreName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setStoreName")))
    (define/public (jm_setUserComments_1 _value)
      (raise (JR.newException "AbstractMethodError" "setUserComments")))
    (define/public (jm_setUserCancelComments_1 _value)
      (raise (JR.newException "AbstractMethodError" "setUserCancelComments")))
    (define/public (jm_setStoreComments_1 _value)
      (raise (JR.newException "AbstractMethodError" "setStoreComments")))
    (define/public (jm_setStoreCancelComments_1 _value)
      (raise (JR.newException "AbstractMethodError" "setStoreCancelComments")))
    (define/public (jm_getBasket_0)
      (raise (JR.newException "AbstractMethodError" "getBasket")))
    (define/public (jm_getShippingMethod_0)
      (raise (JR.newException "AbstractMethodError" "getShippingMethod")))
    (define/public (jm_getPaymentMethod_0)
      (raise (JR.newException "AbstractMethodError" "getPaymentMethod")))
    (define/public (jm_getSpecial_0)
      (raise (JR.newException "AbstractMethodError" "getSpecial")))
    (define/public (jm_getId_0)
      (raise (JR.newException "AbstractMethodError" "getId")))
    (define/public (jm_getStoreName_0)
      (raise (JR.newException "AbstractMethodError" "getStoreName")))
    (define/public (jm_getUserComments_0)
      (raise (JR.newException "AbstractMethodError" "getUserComments")))
    (define/public (jm_getUserCancelComments_0)
      (raise (JR.newException "AbstractMethodError" "getUserCancelComments")))
    (define/public (jm_getStoreComments_0)
      (raise (JR.newException "AbstractMethodError" "getStoreComments")))
    (define/public (jm_getStoreCancelComments_0)
      (raise (JR.newException "AbstractMethodError" "getStoreCancelComments")))))
(define (OrderInterface.jclassValue) OrderInterface%)
(JR.registerType "OrderInterface" OrderInterface%)

(define (OrderInterface.jinit_0 this)
  (void))
(define (OrderInterface.jnew_0)
  (define this (new OrderInterface% [jclass "OrderInterface"]))
  (OrderInterface.jinit_0 this)
  this)



