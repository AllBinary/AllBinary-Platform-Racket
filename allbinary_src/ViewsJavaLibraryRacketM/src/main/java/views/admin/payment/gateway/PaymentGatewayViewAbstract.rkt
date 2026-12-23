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
  "../../../../org/allbinary/logic/visual/transform/info/TransformInfoHttpComposite.rkt")
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayPrimaryKey.rkt" (PaymentGatewayPrimaryKey.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/visual/transform/info/TransformInfoHttpComposite.rkt"))

(define PaymentGatewayViewAbstract%
  (class TransformInfoHttpComposite%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.payment.gateway.PaymentGatewayViewAbstract")
    (field [f_paymentGatewayPrimaryKey JR.null])
    (define/public (jm_getFormData_1 _request)
    (let ([_storeName JR.null][_gatewayName JR.null])
      (let/ec jreturn
        (set! _storeName (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0))
        (set! _gatewayName (JR.send _request jm_getParameter_1 (JR.toString (PaymentGatewayData.jstatic_NAME))))
        (JR.send this jm_setPaymentGatewayPrimaryKey_1 (PaymentGatewayPrimaryKey.jnew_2 _storeName _gatewayName)))))
    (define/public (jm_getPaymentGatewayPrimaryKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_paymentGatewayPrimaryKey this)))))
    (define/public (jm_setPaymentGatewayPrimaryKey_1 _paymentGatewayPrimaryKey)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paymentGatewayPrimaryKey this _paymentGatewayPrimaryKey))))))
(define (PaymentGatewayViewAbstract.jclassValue) PaymentGatewayViewAbstract%)
(JR.registerType "PaymentGatewayViewAbstract" PaymentGatewayViewAbstract%)

(JR.registerClass! PaymentGatewayViewAbstract% TransformInfoHttpComposite% #f)

(define (PaymentGatewayViewAbstract.jinit_1 this _transformInfoInterface)
  (TransformInfoHttpComposite.jinit_1 this _transformInfoInterface)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_getFormData_1 (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0)))))
(define (PaymentGatewayViewAbstract.jnew_1 _transformInfoInterface)
  (JR.clinitChain TransformInfoHttpComposite%)
  (define this (new PaymentGatewayViewAbstract% [jclass "PaymentGatewayViewAbstract"]))
  (PaymentGatewayViewAbstract.jinit_1 this _transformInfoInterface)
  this)



