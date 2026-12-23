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
  "../../../../../../../allbinary_java.rkt"
  "./ShippingInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingInterface.rkt"))

(define FedExShippingModule%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.modules.FedExShippingModule")
    (field [f_name JR.null])
    (field [f_description JR.null])
    (define/public (jm_getCost_1 _order)
    (let ()
      (let/ec jreturn
        (jreturn (Money.jnew_0)))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_description this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (FedExShippingModule.jclassValue) FedExShippingModule%)
(JR.registerType "FedExShippingModule" FedExShippingModule%)

(define (FedExShippingModule.jinit_0 this)
    (set-field! f_name this "FedEx")
    (set-field! f_description this "Fast Mail")
    (let ()
      (let/ec jreturn (void))))
(define (FedExShippingModule.jnew_0)
  (define this (new FedExShippingModule% [jclass "FedExShippingModule"]))
  (FedExShippingModule.jinit_0 this)
  this)



