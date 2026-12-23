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
  "../../../../../../allbinary_java.rkt"
  "./ShippingMethodsInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./ShippingMethodsFactory.rkt" (ShippingMethodsFactory.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingMethodsInterface.rkt"))

(define ShippingMethods%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.ShippingMethods")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_shippingVector JR.null])
    (field [f_defaultShippingMethodInterface JR.null])
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingVector this)))))
    (define/public (jm_getShippingInterface_1 _name)
    (let ([_shipping JR.null][_size JR.null][_index JR.null][_error JR.null])
      (let/ec jreturn
        (set! _shipping JR.null)
        (set! _size (JR.send (JR.get-field f_shippingVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _shipping (JR.send (JR.get-field f_shippingVector this) jm_get_1 _index))
            (when (eq? (JR.compareTo _name (JR.send _shipping jm_getName_0)) 0)
                (begin
                (jreturn _shipping))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _error (JR.concat "Error Finding Shipping: " _name))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SHIPPINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getShippingInterface(String name)")))
        (raise (JR.newException "Exception" _error)))))
    (define/public (jm_getDefault_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_defaultShippingMethodInterface this)))))))
(define (ShippingMethods.jclassValue) ShippingMethods%)
(JR.registerType "ShippingMethods" ShippingMethods%)

(define (ShippingMethods.jinit_2 this _abeClientInformation _storeFrontInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_defaultShippingMethodInterface this (JR.send (ShippingMethodsFactory.jnew_2 _abeClientInformation _storeFrontInterface) jm_getDefaultInstance_0))
        (JR.set-field! f_shippingVector this (JR.send (ShippingMethodsFactory.jnew_2 _abeClientInformation _storeFrontInterface) jm_getInstance_0)))))
(define (ShippingMethods.jnew_2 _abeClientInformation _storeFrontInterface)
  (define this (new ShippingMethods% [jclass "ShippingMethods"]))
  (ShippingMethods.jinit_2 this _abeClientInformation _storeFrontInterface)
  this)



