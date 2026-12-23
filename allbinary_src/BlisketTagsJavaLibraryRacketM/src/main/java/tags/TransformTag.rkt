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
  "../tags/transform/info/TransformInfoTag.rkt")
(lazy-require ["../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../taghelpers/ViewHelperFactory.rkt" (ViewHelperFactory.jnew_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../tags/transform/info/TransformInfoTag.rkt"))

(define TransformTag%
  (class TransformInfoTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.TransformTag")
    (define/public (jm_view_0)
    (let ([_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (set! _result (JR.send (JR.send (JR.javaClass (JR.send this jm_getHelper_0)) jm_getMethod_2 "view" JR.null) jm_invoke_2 (JR.send this jm_getHelper_0) JR.null))
            (jreturn _result)))))
    (define/override (jm_doStartTag_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TransformInfoTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TransformInfoTag.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Creating with: \n" (JR.toString (JR.send this jm_getPropertiesHashMap_0))) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "ViewTag Start For: ")
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getName_0))
                (JR.send _stringBuffer jm_append_1 "\nViewFile: ")
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getObjectFile_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (JR.send this jm_setHelper_0)
            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_view_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Tag End" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (jreturn (TransformInfoTag.jstatic_SKIP_BODY))))))))
(define (TransformTag.jclassValue) TransformTag%)
(JR.registerType "TransformTag" TransformTag%)

(JR.registerClass! TransformTag% TransformInfoTag% #f)

(define (TransformTag.jinit_0 this)
  (TransformInfoTag.jinit_1 this (ViewHelperFactory.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (TransformTag.jnew_0)
  (JR.clinitChain TransformInfoTag%)
  (define this (new TransformTag% [jclass "TransformTag"]))
  (TransformTag.jinit_0 this)
  this)

(define (TransformTag.jinit_1 this _tagHelperFactoryInterface)
  (TransformInfoTag.jinit_1 this _tagHelperFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (TransformTag.jnew_1 _tagHelperFactoryInterface)
  (JR.clinitChain TransformInfoTag%)
  (define this (new TransformTag% [jclass "TransformTag"]))
  (TransformTag.jinit_1 this _tagHelperFactoryInterface)
  this)



