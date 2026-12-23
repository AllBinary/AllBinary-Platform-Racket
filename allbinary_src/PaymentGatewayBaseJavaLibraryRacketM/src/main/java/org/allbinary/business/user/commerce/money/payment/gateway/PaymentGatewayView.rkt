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
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./PaymentGatewayMapping.rkt" (PaymentGatewayMapping.jnew_1)])
(lazy-require ["./PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define PaymentGatewayView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_paymentGatewayInterface JR.null])
    (define/public (jm_getPaymentGatewayInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_paymentGatewayInterface this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_paymentGatewayNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "toXmlNode")))
            (set! _hashMap (JR.send (PaymentGatewayMapping.jnew_1 (JR.get-field f_paymentGatewayInterface this)) jm_toHashMap_0))
            (JR.send _hashMap jm_putAll_1 (JR.send this jm_toHashMap_0))
            (set! _paymentGatewayNode (ModDomHelper.jm_createNodeWithValueNodes_3 _document (JR.toString (PaymentGatewayData.jstatic_NAME)) _hashMap))
            (jreturn _paymentGatewayNode)))))))
(define (PaymentGatewayView.jclassValue) PaymentGatewayView%)
(JR.registerType "PaymentGatewayView" PaymentGatewayView%)

(define (PaymentGatewayView.jinit_1 this _paymentGatewayInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paymentGatewayInterface this _paymentGatewayInterface))))
(define (PaymentGatewayView.jnew_1 _paymentGatewayInterface)
  (define this (new PaymentGatewayView% [jclass "PaymentGatewayView"]))
  (PaymentGatewayView.jinit_1 this _paymentGatewayInterface)
  this)



