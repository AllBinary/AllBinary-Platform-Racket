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
  "./PaymentGatewayViewAbstract.rkt")
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil.rkt" (BasicPaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory.rkt" (PaymentGatewayEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./PaymentGatewayComponent.rkt" (PaymentGatewayComponent.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./PaymentGatewayViewAbstract.rkt"))

(define GatewayView%
  (class PaymentGatewayViewAbstract%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.payment.gateway.GatewayView")
    (define/override (jm_getFormData_1 _request)
    (let ()
      (let/ec jreturn
        (super jm_getFormData_1 _request)
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.send (JR.send this jm_getPaymentGatewayPrimaryKey_0) jm_getName_0))
            (begin
            (JR.send (JR.send this jm_getPaymentGatewayPrimaryKey_0) jm_setName_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getPaymentMethod_0)))))))
    (define/public (jm_view_0)
    (let ([_paymentGatewayInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "edit()" _e)))
            (raise _e)))])
            (set! _paymentGatewayInterface (JR.send (PaymentGatewayEntityFactory.jm_getInstance_0) jm_getPaymentGatewayInterface_2 (JR.send (JR.send this jm_getPaymentGatewayPrimaryKey_0) jm_getStoreName_0) (JR.send (BasicPaymentTypeUtil.jm_getInstance_0) jm_get_1 (JR.send (JR.send this jm_getPaymentGatewayPrimaryKey_0) jm_getName_0))))
            (jreturn (JR.send (PaymentGatewayComponent.jnew_2 (JR.send this jm_getTransformInfoInterface_0) _paymentGatewayInterface) jm_view_0))))))))
(define (GatewayView.jclassValue) GatewayView%)
(JR.registerType "GatewayView" GatewayView%)

(JR.registerClass! GatewayView% PaymentGatewayViewAbstract% #f)

(define (GatewayView.jinit_1 this _transformInfoInterface)
  (PaymentGatewayViewAbstract.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GatewayView.jnew_1 _transformInfoInterface)
  (JR.clinitChain PaymentGatewayViewAbstract%)
  (define this (new GatewayView% [jclass "GatewayView"]))
  (GatewayView.jinit_1 this _transformInfoInterface)
  this)



