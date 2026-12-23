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
;; package org.allbinary.business.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./ItemInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ItemInterface.rkt"))

(define OrderItemInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.OrderItemInterface")
    (define/public (jm_setGroup_1 _value)
      (raise (JR.newException "AbstractMethodError" "setGroup")))
    (define/public (jm_setTax_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTax")))
    (define/public (jm_setShippingType_1 _value)
      (raise (JR.newException "AbstractMethodError" "setShippingType")))
    (define/public (jm_setShippingCost_1 _value)
      (raise (JR.newException "AbstractMethodError" "setShippingCost")))
    (define/public (jm_setShippingAddress_1 _value)
      (raise (JR.newException "AbstractMethodError" "setShippingAddress")))
    (define/public (jm_setSpecial_1 _value)
      (raise (JR.newException "AbstractMethodError" "setSpecial")))
    (define/public (jm_getGroup_0)
      (raise (JR.newException "AbstractMethodError" "getGroup")))
    (define/public (jm_getTax_0)
      (raise (JR.newException "AbstractMethodError" "getTax")))
    (define/public (jm_getShippingType_0)
      (raise (JR.newException "AbstractMethodError" "getShippingType")))
    (define/public (jm_getShippingCost_0)
      (raise (JR.newException "AbstractMethodError" "getShippingCost")))
    (define/public (jm_getShippingAddress_0)
      (raise (JR.newException "AbstractMethodError" "getShippingAddress")))
    (define/public (jm_getSpecial_0)
      (raise (JR.newException "AbstractMethodError" "getSpecial")))))
(define (OrderItemInterface.jclassValue) OrderItemInterface%)
(JR.registerType "OrderItemInterface" OrderItemInterface%)

(define (OrderItemInterface.jinit_0 this)
  (void))
(define (OrderItemInterface.jnew_0)
  (define this (new OrderItemInterface% [jclass "OrderItemInterface"]))
  (OrderItemInterface.jinit_0 this)
  this)



