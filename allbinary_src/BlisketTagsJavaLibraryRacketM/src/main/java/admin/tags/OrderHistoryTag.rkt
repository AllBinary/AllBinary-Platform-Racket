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
  "./TableTag.rkt")
(lazy-require ["../../admin/taghelpers/OrderHistoryHelperFactory.rkt" (OrderHistoryHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/OrderHistoryRequestHelperFactory.rkt" (OrderHistoryRequestHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_STATUS OrderHistoryData.jstatic_SETSTATUS)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define OrderHistoryTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.OrderHistoryTag")
    (field [f_status JR.null])
    (define/public (jm_setStatus_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_status this _value))))
    (define/public (jm_setOrderStatus_0)
    (let ([_request JR.null][_anyType JR.null][_helperClass JR.null][_methodParams JR.null][_method JR.null][_methodArgs JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set Order Status")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setOrderStatus()" _e)))
            (jreturn _error)))])
            (set! _request (JR.send (JR.get-field f_pageContext this) jm_getRequest_0))
            (set! _anyType (JR.send (OrderHistoryRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (if (JR.null? (JR.get-field f_status this))
                (begin
                (set! _helperClass (JR.javaClass _anyType))
                (set! _method (JR.send _helperClass jm_getMethod_2 "setOrderStatus" JR.null))
                (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
                (jreturn _result))
                (begin
                (set! _helperClass (JR.javaClass _anyType))
                (set! _methodParams (vector (JR.javaClass (JR.get-field f_status this))))
                (set! _method (JR.send _helperClass jm_getMethod_2 "setOrderStatus" _methodParams))
                (set! _methodArgs (vector (JR.get-field f_status this)))
                (set! _result (JR.send _method jm_invoke_2 _anyType _methodArgs))
                (jreturn _result)))))))
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TableTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TableTag.jstatic_SKIP_BODY))))])
            (when (JR.send this jm_isEnabled_0)
                (begin
                (when (not (JR.null? (JR.send this jm_getCommand_0)))
                    (begin
                    (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (OrderHistoryData.jstatic_STATUS) (JR.get-field f_status this))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (OrderHistoryData.jstatic_SETSTATUS)) 0)
                        (begin
                        (JR.send this jm_setOrderStatus_0))
                        (begin
                        (jreturn (super jm_doStartTag_0))))))))
            (jreturn (TableTag.jstatic_SKIP_BODY))))))))
(define (OrderHistoryTag.jclassValue) OrderHistoryTag%)
(JR.registerType "OrderHistoryTag" OrderHistoryTag%)

(JR.registerClass! OrderHistoryTag% TableTag% #f)

(define (OrderHistoryTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (OrderHistoryHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (OrderHistoryRequestHelperFactory.jnew_0)))))
(define (OrderHistoryTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new OrderHistoryTag% [jclass "OrderHistoryTag"]))
  (OrderHistoryTag.jinit_0 this)
  this)



