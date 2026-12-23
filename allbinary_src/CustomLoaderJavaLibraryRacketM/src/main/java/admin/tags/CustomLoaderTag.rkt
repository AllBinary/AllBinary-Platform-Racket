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
(lazy-require ["../../admin/taghelpers/CustomLoaderHelperFactory.rkt" (CustomLoaderHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_SET)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define CustomLoaderTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.CustomLoaderTag")
    (field [f_logUtil JR.null])
    (field [f_command JR.null])
    (field [f_webappPath JR.null])
    (field [f_propertiesHashMap JR.null])
    (define/public (jm_setCommand_1 _command)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command))))
    (define/public (jm_setWebappPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_webappPath this _value))))
    (define/public (jm_setCustomLoaderWebappPath_0)
    (let ([_anyType JR.null][_helperClass JR.null][_methodParams JR.null][_methodArgs JR.null][_setMethod JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setCustomLoaderWebappPath()" _e)))))])
            (set! _anyType (JR.send (CustomLoaderHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _methodParams (vector (JR.javaClass (JR.get-field f_webappPath this))))
            (set! _methodArgs (vector (JR.get-field f_webappPath this)))
            (set! _setMethod (JR.send _helperClass jm_getMethod_2 "setWebappPath" _methodParams))
            (JR.send _setMethod jm_invoke_2 _anyType _methodArgs)))))
    (define/public (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (when (not (JR.null? (JR.get-field f_command this)))
                (begin
                (JR.set-field! f_propertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
                (when (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_SET)) 0)
                    (begin
                    (JR.send this jm_setCustomLoaderWebappPath_0)))))
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))))))
(define (CustomLoaderTag.jclassValue) CustomLoaderTag%)
(JR.registerType "CustomLoaderTag" CustomLoaderTag%)

(JR.registerClass! CustomLoaderTag% CustomTagSupport% #f)

(define (CustomLoaderTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (CustomLoaderTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new CustomLoaderTag% [jclass "CustomLoaderTag"]))
  (CustomLoaderTag.jinit_0 this)
  this)



