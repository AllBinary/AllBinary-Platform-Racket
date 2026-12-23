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
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define PaymentGatewayPageData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData")
    (field [f_MAKEPAYMENT JR.null])
    (field [f_CHECKOUT JR.null])
    (field [f_SHIPPING JR.null])
    (field [f_SHIPPINGADDRESS JR.null])
    (field [f_SHIPPINGADDRESSACTION JR.null])
    (field [f_BILLINGADDRESS JR.null])
    (field [f_PAYMENT JR.null])
    (field [f_AUTHORIZE JR.null])
    (field [f_FINISH JR.null])))
(define (PaymentGatewayPageData.jclassValue) PaymentGatewayPageData%)
(JR.registerType "PaymentGatewayPageData" PaymentGatewayPageData%)

(define PaymentGatewayPageData.jcell_EXTENSION 'jnone)
(define (PaymentGatewayPageData.jstatic_EXTENSION)
  (when (eq? PaymentGatewayPageData.jcell_EXTENSION 'jnone) (set! PaymentGatewayPageData.jcell_EXTENSION ".jsp"))
  PaymentGatewayPageData.jcell_EXTENSION)
(define (PaymentGatewayPageData.jsetstatic_EXTENSION value) (set! PaymentGatewayPageData.jcell_EXTENSION value))

(define PaymentGatewayPageData.jcell_NAME 'jnone)
(define (PaymentGatewayPageData.jstatic_NAME)
  (when (eq? PaymentGatewayPageData.jcell_NAME 'jnone) (set! PaymentGatewayPageData.jcell_NAME (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
  PaymentGatewayPageData.jcell_NAME)
(define (PaymentGatewayPageData.jsetstatic_NAME value) (set! PaymentGatewayPageData.jcell_NAME value))

(define PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT 'jnone)
(define (PaymentGatewayPageData.jstatic_FORWARDMAKEPAYMENT)
  (when (eq? PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT 'jnone) (set! PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT "MakePayment.jsp"))
  PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT)
(define (PaymentGatewayPageData.jsetstatic_FORWARDMAKEPAYMENT value) (set! PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT value))

(define PaymentGatewayPageData.jcell_PAYMENTOPTIONS 'jnone)
(define (PaymentGatewayPageData.jstatic_PAYMENTOPTIONS)
  (when (eq? PaymentGatewayPageData.jcell_PAYMENTOPTIONS 'jnone) (set! PaymentGatewayPageData.jcell_PAYMENTOPTIONS (JR.concat "PaymentOptions" (PaymentGatewayPageData.jstatic_EXTENSION))))
  PaymentGatewayPageData.jcell_PAYMENTOPTIONS)
(define (PaymentGatewayPageData.jsetstatic_PAYMENTOPTIONS value) (set! PaymentGatewayPageData.jcell_PAYMENTOPTIONS value))

(define PaymentGatewayPageData.jcell_STARTCHECKOUT 'jnone)
(define (PaymentGatewayPageData.jstatic_STARTCHECKOUT)
  (when (eq? PaymentGatewayPageData.jcell_STARTCHECKOUT 'jnone) (set! PaymentGatewayPageData.jcell_STARTCHECKOUT (JR.concat "StartCheckout" (PaymentGatewayPageData.jstatic_EXTENSION))))
  PaymentGatewayPageData.jcell_STARTCHECKOUT)
(define (PaymentGatewayPageData.jsetstatic_STARTCHECKOUT value) (set! PaymentGatewayPageData.jcell_STARTCHECKOUT value))

(define (PaymentGatewayPageData.jinit_2 this _location _paymentMethod)
    
    
    
    
    
    
    
    
    
    (let ([_paymentMethodString JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _paymentMethodString (JR.concat (PaymentGatewayPageData.jstatic_NAME) _paymentMethod))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 _location)
        (JR.send _stringBuffer jm_append_1 "MakePayment")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_MAKEPAYMENT this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "Checkout")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_CHECKOUT this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "Shipping")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_SHIPPING this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "ShippingAddress")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_SHIPPINGADDRESS this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "ShippingAddressAction")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_SHIPPINGADDRESSACTION this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "BillingAddress")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_BILLINGADDRESS this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "Payment")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_PAYMENT this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "Authorize")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_AUTHORIZE this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _paymentMethodString)
        (JR.send _stringBuffer jm_append_1 "PaymentFinish")
        (JR.send _stringBuffer jm_append_1 (PaymentGatewayPageData.jstatic_EXTENSION))
        (JR.set-field! f_FINISH this (JR.send _stringBuffer jm_toString_0)))))
(define (PaymentGatewayPageData.jnew_2 _location _paymentMethod)
  (define this (new PaymentGatewayPageData% [jclass "PaymentGatewayPageData"]))
  (PaymentGatewayPageData.jinit_2 this _location _paymentMethod)
  this)



