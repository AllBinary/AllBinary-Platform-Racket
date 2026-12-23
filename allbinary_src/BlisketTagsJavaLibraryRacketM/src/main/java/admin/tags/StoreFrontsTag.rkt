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
(lazy-require ["../../admin/taghelpers/StoreFrontsHelperFactory.rkt" (StoreFrontsHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/StoreFrontsRequestHelperFactory.rkt" (StoreFrontsRequestHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define StoreFrontsTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.StoreFrontsTag")
    (define/public (jm_generateSelect_0)
    (let ([_anyType JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to generate storefronts select")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateSelect()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (JR.send this jm_getTagHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "generateSelect" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_install_0)
    (let ([_anyType JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to generate storefronts select")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateSelect()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (JR.send this jm_getTagRequestHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "install" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_sendStoreCreatedEmails_0)
    (let ([_anyType JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to send email")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "sendStoreCreatedEmails()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (JR.send this jm_getTagRequestHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "sendStoreCreatedEmails" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/override (jm_doStartTag_0)
    (let ([_storeFrontData JR.null])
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
                    (set! _storeFrontData (StoreFrontData.jm_getInstance_0))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_SELECT _storeFrontData)) 0)
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_generateSelect_0)))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSTALL _storeFrontData)) 0)
                        (begin
                        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 "current" (JR.send this jm_getCurrent_0))
                        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 "total" (JR.send this jm_getTotal_0))
                        (when (eq? (JR.valueCall (JR.send this jm_getCurrent_0) 'jm_intValue_0) (JR.valueCall (JR.send this jm_getTotal_0) 'jm_intValue_0))
                            (begin
                            (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))))
                        (JR.send this jm_install_0))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSTALL_COMPLETE _storeFrontData)) 0)
                        (begin
                        (JR.send this jm_sendStoreCreatedEmails_0))
                        (begin
                        (jreturn (super jm_doStartTag_0))))))))))
            (jreturn (TableTag.jstatic_SKIP_BODY))))))))
(define (StoreFrontsTag.jclassValue) StoreFrontsTag%)
(JR.registerType "StoreFrontsTag" StoreFrontsTag%)

(JR.registerClass! StoreFrontsTag% TableTag% #f)

(define (StoreFrontsTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (StoreFrontsHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (StoreFrontsRequestHelperFactory.jnew_0)))))
(define (StoreFrontsTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new StoreFrontsTag% [jclass "StoreFrontsTag"]))
  (StoreFrontsTag.jinit_0 this)
  this)



