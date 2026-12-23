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
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingInterface.rkt"))

(define BasicWeightShippingModule%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule")
    (field [f_commonStrings JR.null])
    (field [f_name JR.null])
    (field [f_description JR.null])
    (define/public (jm_getCost_1 _order)
    (let ([_basket JR.null][_money JR.null])
      (let/ec jreturn
        (set! _basket (JR.send _order jm_getBasket_0))
        (set! _money (Money.jnew_0))
        (JR.send _money jm_add_1 (JR.send _basket jm_getTotalWeight_0))
        (JR.send _money jm_multiply_1 1)
        (JR.send _money jm_add_1 "3.50")
        (jreturn _money))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_description this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (BasicWeightShippingModule.jclassValue) BasicWeightShippingModule%)
(JR.registerType "BasicWeightShippingModule" BasicWeightShippingModule%)

(define (BasicWeightShippingModule.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_name this "Basic Shipping (5 to 7 working days)")
    (set-field! f_description this "We will soon provide a variety of shipping methods.")
    (let ()
      (let/ec jreturn (void))))
(define (BasicWeightShippingModule.jnew_0)
  (define this (new BasicWeightShippingModule% [jclass "BasicWeightShippingModule"]))
  (BasicWeightShippingModule.jinit_0 this)
  this)



