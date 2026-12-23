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
;; package org.allbinary.business.user.commerce.shipping

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ShippingMethodsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.ShippingMethodsInterface")
    (define/public (jm_get_0)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_getShippingInterface_1 _name)
      (raise (JR.newException "AbstractMethodError" "getShippingInterface")))
    (define/public (jm_getDefault_0)
      (raise (JR.newException "AbstractMethodError" "getDefault")))))
(define (ShippingMethodsInterface.jclassValue) ShippingMethodsInterface%)
(JR.registerType "ShippingMethodsInterface" ShippingMethodsInterface%)

(define (ShippingMethodsInterface.jinit_0 this)
  (void))
(define (ShippingMethodsInterface.jnew_0)
  (define this (new ShippingMethodsInterface% [jclass "ShippingMethodsInterface"]))
  (ShippingMethodsInterface.jinit_0 this)
  this)



