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
;; package tags

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/lang/Integer.rkt"
  "./HelperTag.rkt")
(lazy-require ["../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../taghelpers/StoreTagWorkFlowHelperFactory.rkt" (StoreTagWorkFlowHelperFactory.jnew_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./HelperTag.rkt"))

;and hidden field removal
(define StoreWorkFlowTag%
  (class HelperTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.StoreWorkFlowTag")
    (field [f_viewName JR.null])
    (field [f_viewFile JR.null])
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_viewName this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_viewName this)))))
    (define/public (jm_process_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
            (set! _helperClass (JR.javaClass (JR.send this jm_getHelper_0)))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.send this jm_getHelper_0) JR.null))
            (jreturn (JR.i32 (JR.toIntegral _result)))))))
    (define/public (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (HelperTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (HelperTag.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (JR.send this jm_setHelper_0)
            (jreturn (JR.send this jm_process_0))))))))
(define (StoreWorkFlowTag.jclassValue) StoreWorkFlowTag%)
(JR.registerType "StoreWorkFlowTag" StoreWorkFlowTag%)

(JR.registerClass! StoreWorkFlowTag% HelperTag% #f)

(define (StoreWorkFlowTag.jinit_0 this)
  (HelperTag.jinit_1 this (StoreTagWorkFlowHelperFactory.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (StoreWorkFlowTag.jnew_0)
  (JR.clinitChain HelperTag%)
  (define this (new StoreWorkFlowTag% [jclass "StoreWorkFlowTag"]))
  (StoreWorkFlowTag.jinit_0 this)
  this)



