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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "../../tags/CustomTagSupport.rkt"
  "../../java/lang/Boolean.rkt")
(lazy-require ["../../admin/taghelpers/OrderHelperFactory.rkt" (OrderHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_PROCESS)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define OrderTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.OrderTag")
    (field [f_logUtil JR.null])
    (field [f_command JR.null])
    (field [f_storeName JR.null])
    (field [f_propertiesHashMap JR.null])
    (define/public (jm_setCommand_1 _command)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _value))))
    (define/public (jm_process_0)
    (let ([_anyType JR.null][_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to Process Order: ")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (OrderHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_setPaymentGateway_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to setPaymentGateway for Order")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setPaymentGateway()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (OrderHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "setPaymentGateway" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))])
            (when (not (JR.null? (JR.get-field f_command this)))
                (begin
                (JR.set-field! f_propertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
                (JR.send (JR.get-field f_propertiesHashMap this) jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_storeName this))
                (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESS)) 0)
                    (begin
                    (JR.send this jm_process_0))
                    (when (eq? (JR.compareTo (JR.get-field f_command this) (JR.toString (PaymentGatewayData.jstatic_NAME))) 0)
                    (begin
                    (when (eq? (JR.send this jm_setPaymentGateway_0) #t)
                        (begin
                        (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))))))))
            (jreturn (TagSupport.jstatic_SKIP_BODY))))))))
(define (OrderTag.jclassValue) OrderTag%)
(JR.registerType "OrderTag" OrderTag%)

(JR.registerClass! OrderTag% CustomTagSupport% #f)

(define (OrderTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (OrderTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new OrderTag% [jclass "OrderTag"]))
  (OrderTag.jinit_0 this)
  this)



