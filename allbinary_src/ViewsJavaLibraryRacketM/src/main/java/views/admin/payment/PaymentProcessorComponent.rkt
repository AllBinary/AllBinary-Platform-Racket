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
;; package views.admin.payment

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/business/user/commerce/money/payment/gateway/processor/PaymentProcessorInterfaceFactory.rkt" (PaymentProcessorInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))

(define PaymentProcessorComponent%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.payment.PaymentProcessorComponent")
    (define/public (jm_addDomNodeInterfaces_0)
    (let ([_paymentProcessorInterface JR.null][_httpTransformInfoInterface JR.null])
      (let/ec jreturn
        (set! _paymentProcessorInterface (JR.send (PaymentProcessorInterfaceFactory.jm_getInstance_0) jm_getInstance_1 (JR.send this jm_getTransformInfoInterface_0)))
        (JR.send _paymentProcessorInterface jm_process_0)
        (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
        (JR.send (JR.send _httpTransformInfoInterface jm_getWeblisketSession_0) jm_removeBasket_0)
        (JR.send this jm_addDomNodeInterface_1 _paymentProcessorInterface))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (PaymentProcessorComponent.jclassValue) PaymentProcessorComponent%)
(JR.registerType "PaymentProcessorComponent" PaymentProcessorComponent%)

(JR.registerClass! PaymentProcessorComponent% HttpStoreComponentView% #f)

(define (PaymentProcessorComponent.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (PaymentProcessorComponent.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new PaymentProcessorComponent% [jclass "PaymentProcessorComponent"]))
  (PaymentProcessorComponent.jinit_1 this _transformInfoInterface)
  this)



