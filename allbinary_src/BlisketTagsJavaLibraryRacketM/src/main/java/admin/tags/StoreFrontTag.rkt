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
  "../../tags/CustomTagSupport.rkt")
(lazy-require ["../../admin/taghelpers/StoreFrontHelperFactory.rkt" (StoreFrontHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_GETCURRENTLOCATION GLOBALS2.jstatic_GETCURRENTHOMELOCATION)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define StoreFrontTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.StoreFrontTag")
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
    (define/public (jm_getCurrentLocation_0)
    (let ([_anyType JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to retrieve current location")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getCurrentLocation()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (StoreFrontHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "getCurrentLocation" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_getCurrentHomeLocation_0)
    (let ([_anyType JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to retrieve current home location")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getCurrentHomeLocation()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (StoreFrontHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "getCurrentHomeLocation" JR.null))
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
                (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_GETCURRENTLOCATION)) 0)
                    (begin
                    (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_getCurrentLocation_0)))
                    (when (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_GETCURRENTHOMELOCATION)) 0)
                    (begin
                    (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_getCurrentHomeLocation_0)))))))
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))))))
(define (StoreFrontTag.jclassValue) StoreFrontTag%)
(JR.registerType "StoreFrontTag" StoreFrontTag%)

(JR.registerClass! StoreFrontTag% CustomTagSupport% #f)

(define (StoreFrontTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new StoreFrontTag% [jclass "StoreFrontTag"]))
  (StoreFrontTag.jinit_0 this)
  this)



