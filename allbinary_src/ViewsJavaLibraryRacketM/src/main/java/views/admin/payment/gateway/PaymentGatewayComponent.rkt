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
;; package views.admin.payment.gateway

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil.rkt" (BasicPaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))

(define PaymentGatewayComponent%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.payment.gateway.PaymentGatewayComponent")
    (field [f_paymentGatewayInterface JR.null])
    (define/public (jm_addDomNodeInterfaces_0)
    (let ([_paymentType JR.null][_paymentGatewayDomNodeFactoryInterface JR.null][_domNodeInterface JR.null])
      (let/ec jreturn
        (set! _paymentType (JR.send (BasicPaymentTypeUtil.jm_getInstance_0) jm_get_1 (JR.send (JR.get-field f_paymentGatewayInterface this) jm_getName_0)))
        (set! _paymentGatewayDomNodeFactoryInterface (JR.send _paymentType jm_getPaymentGatewayDomNodeFactoryInterface_0))
        (set! _domNodeInterface (JR.send _paymentGatewayDomNodeFactoryInterface jm_getInstance_1 (JR.get-field f_paymentGatewayInterface this)))
        (JR.send this jm_addDomNodeInterface_1 _domNodeInterface))))
    (define/override (jm_view_0)
    (let ([_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view payment gateway")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (jreturn _error)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (PaymentGatewayComponent.jclassValue) PaymentGatewayComponent%)
(JR.registerType "PaymentGatewayComponent" PaymentGatewayComponent%)

(JR.registerClass! PaymentGatewayComponent% HttpStoreComponentView% #f)

(define (PaymentGatewayComponent.jinit_2 this _transformInfoInterface _paymentGatewayInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_paymentGatewayInterface this _paymentGatewayInterface))))
(define (PaymentGatewayComponent.jnew_2 _transformInfoInterface _paymentGatewayInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new PaymentGatewayComponent% [jclass "PaymentGatewayComponent"]))
  (PaymentGatewayComponent.jinit_2 this _transformInfoInterface _paymentGatewayInterface)
  this)



