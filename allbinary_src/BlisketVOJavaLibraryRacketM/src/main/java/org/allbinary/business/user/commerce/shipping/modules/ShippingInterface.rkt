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
;; package org.allbinary.business.user.commerce.shipping.modules

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ShippingInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.modules.ShippingInterface")
    (define/public (jm_getCost_1 _order)
      (raise (JR.newException "AbstractMethodError" "getCost")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getDescription_0)
      (raise (JR.newException "AbstractMethodError" "getDescription")))))
(define (ShippingInterface.jclassValue) ShippingInterface%)
(JR.registerType "ShippingInterface" ShippingInterface%)

(define (ShippingInterface.jinit_0 this)
  (void))
(define (ShippingInterface.jnew_0)
  (define this (new ShippingInterface% [jclass "ShippingInterface"]))
  (ShippingInterface.jinit_0 this)
  this)



