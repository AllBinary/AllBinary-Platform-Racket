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
;; package org.allbinary.business.user.commerce.money.payment.types

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME PaymentGatewayData.jstatic_VALUE)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./BasicPaymentTypeUtil.rkt" (BasicPaymentTypeUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define BasicPaymentType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType")
    (field [f_name JR.null])
    (field [f_value JR.null])
    (field [f_paymentGatewayInterfaceFactoryInterface JR.null])
    (field [f_paymentGatewayDomNodeFactoryInterface JR.null])
    (define/public (jm_init_1 _paymentMethod)
    (let ([_hashMap JR.null][_UNDERSCORE JR.null][_replace JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _UNDERSCORE "_")
        (JR.send _hashMap jm_put_2 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)) _UNDERSCORE)
        (JR.send _hashMap jm_put_2 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)) _UNDERSCORE)
        (JR.send _hashMap jm_put_2 "-" _UNDERSCORE)
        (set! _replace (Replace.jnew_1 _hashMap))
        (JR.set-field! f_name this (JR.send _replace jm_all_1 _paymentMethod))
        (JR.set-field! f_value this _paymentMethod)
        (JR.send (BasicPaymentTypeUtil.jm_getInstance_0) jm_add_1 this))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_getPaymentGatewayInterfaceFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_paymentGatewayInterfaceFactoryInterface this))
            (begin
            (raise (JR.newException "Exception" "PaymentGatewayInterfaceFactoryInterface is Null"))))
        (jreturn (JR.get-field f_paymentGatewayInterfaceFactoryInterface this)))))
    (define/public (jm_getPaymentGatewayDomNodeFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_paymentGatewayDomNodeFactoryInterface this))
            (begin
            (raise (JR.newException "Exception" "PaymentGatewayDomNodeFactoryInterface is Null"))))
        (jreturn (JR.get-field f_paymentGatewayDomNodeFactoryInterface this)))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getName_0)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.get-field f_name this))
        (JR.send _vector jm_add_1 (JR.get-field f_value this))
        (jreturn _vector))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.get-field f_name this))
        (JR.send _hashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_VALUE)) (JR.get-field f_value this))
        (jreturn _hashMap))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (BasicPaymentType.jclassValue) BasicPaymentType%)
(JR.registerType "BasicPaymentType" BasicPaymentType%)

(define (BasicPaymentType.jinit_1 this _paymentMethod)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_1 _paymentMethod))))
(define (BasicPaymentType.jnew_1 _paymentMethod)
  (define this (new BasicPaymentType% [jclass "BasicPaymentType"]))
  (BasicPaymentType.jinit_1 this _paymentMethod)
  this)

(define (BasicPaymentType.jinit_3 this _paymentMethod _paymentGatewayInterfaceFactoryInterface _paymentGatewayDomNodeFactoryInterface)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_1 _paymentMethod)
        (JR.set-field! f_paymentGatewayInterfaceFactoryInterface this _paymentGatewayInterfaceFactoryInterface)
        (JR.set-field! f_paymentGatewayDomNodeFactoryInterface this _paymentGatewayDomNodeFactoryInterface))))
(define (BasicPaymentType.jnew_3 _paymentMethod _paymentGatewayInterfaceFactoryInterface _paymentGatewayDomNodeFactoryInterface)
  (define this (new BasicPaymentType% [jclass "BasicPaymentType"]))
  (BasicPaymentType.jinit_3 this _paymentMethod _paymentGatewayInterfaceFactoryInterface _paymentGatewayDomNodeFactoryInterface)
  this)



