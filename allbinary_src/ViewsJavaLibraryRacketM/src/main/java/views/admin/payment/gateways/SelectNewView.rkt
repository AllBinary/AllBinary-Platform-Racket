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
;; package views.admin.payment.gateways

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../views/admin/payment/gateway/PaymentGatewayViewAbstract.rkt")
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil.rkt" (BasicPaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory.rkt" (PaymentGatewayEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./PaymentGatewaysView.rkt" (PaymentGatewaysView.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/admin/payment/gateway/PaymentGatewayViewAbstract.rkt"))

(define SelectNewView%
  (class PaymentGatewayViewAbstract%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.payment.gateways.SelectNewView")
    (define/public (jm_view_0)
    (let ([_paymentGatewayEntityInterface JR.null][_existingGateways JR.null][_allGatewaysLessExisting JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view" _e)))
            (raise _e)))])
            (set! _paymentGatewayEntityInterface (PaymentGatewayEntityFactory.jm_getInstance_0))
            (set! _existingGateways (JR.send _paymentGatewayEntityInterface jm_findPaymentTypeVectorByStore_1 (JR.send (JR.send this jm_getPaymentGatewayPrimaryKey_0) jm_getStoreName_0)))
            (set! _allGatewaysLessExisting (JR.send (BasicPaymentTypeUtil.jm_getInstance_0) jm_difference_1 _existingGateways))
            (jreturn (JR.send (PaymentGatewaysView.jnew_2 (JR.send this jm_getTransformInfoInterface_0) _allGatewaysLessExisting) jm_view_0))))))))
(define (SelectNewView.jclassValue) SelectNewView%)
(JR.registerType "SelectNewView" SelectNewView%)

(JR.registerClass! SelectNewView% PaymentGatewayViewAbstract% #f)

(define (SelectNewView.jinit_1 this _transformInfoInterface)
  (PaymentGatewayViewAbstract.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (SelectNewView.jnew_1 _transformInfoInterface)
  (JR.clinitChain PaymentGatewayViewAbstract%)
  (define this (new SelectNewView% [jclass "SelectNewView"]))
  (SelectNewView.jinit_1 this _transformInfoInterface)
  this)



