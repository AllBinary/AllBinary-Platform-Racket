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
(lazy-require ["../../admin/taghelpers/BillingAddressHelperFactory.rkt" (BillingAddressHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/user/address/BillingAddressData.rkt" (BillingAddressData.jstatic_SELECT BillingAddressData.jstatic_SETTOSHIPPINGADDRESS)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define BillingAddressTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.BillingAddressTag")
    (field [f_value JR.null])
    (define/public (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_value this _value))))
    (define/public (jm_set_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set billing Address")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "set()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (BillingAddressHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "set" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_setToShippingAddress_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to Set Billing address to Shipping Address")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setToShippingAddress()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (BillingAddressHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "setToShippingAddress" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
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
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (BillingAddressData.jstatic_SELECT)) 0)
                        (begin
                        (JR.send this jm_set_0)
                        (jreturn (JR.get-field f_EVAL_BODY_INCLUDE this)))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (BillingAddressData.jstatic_SETTOSHIPPINGADDRESS)) 0)
                        (begin
                        (JR.send this jm_setToShippingAddress_0))
                        (begin
                        (jreturn (super jm_doStartTag_0)))))))))
            (jreturn (TableTag.jstatic_SKIP_BODY))))))))
(define (BillingAddressTag.jclassValue) BillingAddressTag%)
(JR.registerType "BillingAddressTag" BillingAddressTag%)

(JR.registerClass! BillingAddressTag% TableTag% #f)

(define (BillingAddressTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (BillingAddressHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (BillingAddressHelperFactory.jnew_0)))))
(define (BillingAddressTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new BillingAddressTag% [jclass "BillingAddressTag"]))
  (BillingAddressTag.jinit_0 this)
  this)



