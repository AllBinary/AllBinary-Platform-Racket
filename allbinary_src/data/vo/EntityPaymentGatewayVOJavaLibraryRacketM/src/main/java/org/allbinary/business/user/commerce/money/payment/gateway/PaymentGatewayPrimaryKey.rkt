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
;; package org.allbinary.business.user.commerce.money.payment.gateway

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/io/Serializable.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define PaymentGatewayPrimaryKey%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey")
    (field [f_storeName JR.null])
    (field [f_name JR.null])
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeName this)))))
    (define/public (jm_setStoreName_1 _storeName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _storeName))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey")
        (JR.send _stringBuffer jm_append_1 "org.allbinary.business.context.modules.storefront.StoreFront")
        (JR.send _stringBuffer jm_append_1 " =")
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getStoreName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "PaymentGateway")
        (JR.send _stringBuffer jm_append_1 "=")
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getName_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (PaymentGatewayPrimaryKey.jclassValue) PaymentGatewayPrimaryKey%)
(JR.registerType "PaymentGatewayPrimaryKey" PaymentGatewayPrimaryKey%)

(define (PaymentGatewayPrimaryKey.jinit_2 this _storeName _gatewayName)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setStoreName_1 _storeName)
        (JR.send this jm_setName_1 _gatewayName))))
(define (PaymentGatewayPrimaryKey.jnew_2 _storeName _gatewayName)
  (define this (new PaymentGatewayPrimaryKey% [jclass "PaymentGatewayPrimaryKey"]))
  (PaymentGatewayPrimaryKey.jinit_2 this _storeName _gatewayName)
  this)



