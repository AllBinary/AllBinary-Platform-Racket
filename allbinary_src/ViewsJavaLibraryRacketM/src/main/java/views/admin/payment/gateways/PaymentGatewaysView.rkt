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
  "../../../../java/util/HashMap.rkt"
  "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewaysData.rkt" (PaymentGatewaysData.jstatic_NAME)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/payment/types/PaymentTypeUtil.rkt" (PaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define PaymentGatewaysView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.payment.gateways.PaymentGatewaysView")
    (field [f_paymentGatewayVector JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_storeName JR.null][_paymentGatewaysNode JR.null][_size JR.null][_paymentType JR.null][_hashMap JR.null][_paymentGatewayNode JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (set! _storeName (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0))
            (set! _paymentGatewaysNode (JR.send _document jm_createElement_1 (PaymentGatewaysData.jstatic_NAME)))
            (set! _size (JR.send (JR.get-field f_paymentGatewayVector this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _paymentType (JR.send (JR.get-field f_paymentGatewayVector this) jm_get_1 _index))
                (set! _hashMap (JR.send _paymentType jm_toHashMap_0))
                (JR.send _hashMap jm_put_2 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.send (JR.send (JR.send (PaymentTypeUtil.jm_getInstance_0) jm_getDefault_1 _storeName) jm_getBasicPaymentType_0) jm_getName_0))
                (set! _paymentGatewayNode (ModDomHelper.jm_createNodeWithValueNodes_3 _document (JR.toString (PaymentGatewayData.jstatic_NAME)) _hashMap))
                (JR.send _paymentGatewaysNode jm_appendChild_1 _paymentGatewayNode))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _paymentGatewaysNode)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ([_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view payment gateways")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (jreturn _error)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (PaymentGatewaysView.jclassValue) PaymentGatewaysView%)
(JR.registerType "PaymentGatewaysView" PaymentGatewaysView%)

(JR.registerClass! PaymentGatewaysView% HttpStoreComponentView% #f)

(define (PaymentGatewaysView.jinit_2 this _transformInfoInterface _gatewayVector)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_paymentGatewayVector this _gatewayVector))))
(define (PaymentGatewaysView.jnew_2 _transformInfoInterface _gatewayVector)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new PaymentGatewaysView% [jclass "PaymentGatewaysView"]))
  (PaymentGatewaysView.jinit_2 this _transformInfoInterface _gatewayVector)
  this)



