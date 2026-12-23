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
  "../java/lang/Boolean.rkt"
  "./TransformTag.rkt")
(lazy-require ["../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../taghelpers/ValidatedViewHelperFactory.rkt" (ValidatedViewHelperFactory.jnew_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformTag.rkt"))

(define ValidationTransformTag%
  (class TransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.ValidationTransformTag")
    (field [f_xslFile JR.null])
    (field [f_logic #f])
    (define/public (jm_setXsl_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_xslFile this _value)
        (JR.send this jm_setTemplateFile_1 (JR.get-field f_xslFile this)))))
    (define/public (jm_setLogic_1 _logic)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_logic this _logic))))
    (define/public (jm_isValid_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _helperClass (JR.javaClass (JR.send this jm_getHelper_0)))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.send this jm_getHelper_0) JR.null))
            (jreturn _result)))))
    (define/public (jm_validationInfo_0)
    (let ([_addressHelperClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "validationInfo()" _e)))
            (raise _e)))])
            (set! _addressHelperClass (JR.javaClass (JR.send this jm_getHelper_0)))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "validationInfo" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.send this jm_getHelper_0) JR.null))
            (jreturn _result)))))
    (define/override (jm_doStartTag_0)
    (let ([_stringBuffer JR.null][_request JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TransformTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TransformTag.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (set! _request (JR.send (JR.get-field f_pageContext this) jm_getRequest_0))
                (JR.send _stringBuffer jm_append_1 "ValidationViewTag Start For: ")
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getName_0))
                (JR.send _stringBuffer jm_append_1 "\nView FIle: ")
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getObjectFile_0))
                (JR.send _stringBuffer jm_append_1 "\nRequest URI: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _request jm_getRequestURI_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (JR.send this jm_setHelper_0)
            (if (JR.send this jm_isValid_0)
                (begin
                (super jm_doStartTag_0)
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "View File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send this jm_getObjectFile_0))
                    (JR.send _stringBuffer jm_append_1 "\nLogic includes body if true=")
                    (JR.send _stringBuffer jm_appendboolean_1 (JR.get-field f_logic this))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                (if (JR.get-field f_logic this)
                    (begin
                    (jreturn (TransformTag.jstatic_EVAL_BODY_INCLUDE)))
                    (begin
                    (jreturn (TransformTag.jstatic_SKIP_BODY)))))
                (begin
                (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_validationInfo_0))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "View File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send this jm_getObjectFile_0))
                    (JR.send _stringBuffer jm_append_1 "\nisValid()=false")
                    (JR.send _stringBuffer jm_append_1 "\nLogic skips body if true=")
                    (JR.send _stringBuffer jm_appendboolean_1 (JR.get-field f_logic this))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                (if (JR.get-field f_logic this)
                    (begin
                    (jreturn (TransformTag.jstatic_SKIP_BODY)))
                    (begin
                    (jreturn (TransformTag.jstatic_EVAL_BODY_INCLUDE))))))))))
    (define/override (jm_doEndTag_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Tag Ended" this "doEndTag")))
        (JR.set-field! f_logic this #t)
        (jreturn (super jm_doEndTag_0)))))))
(define (ValidationTransformTag.jclassValue) ValidationTransformTag%)
(JR.registerType "ValidationTransformTag" ValidationTransformTag%)

(JR.registerClass! ValidationTransformTag% TransformTag% #f)

(define (ValidationTransformTag.jinit_0 this)
  (TransformTag.jinit_1 this (ValidatedViewHelperFactory.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_logic this #t))))
(define (ValidationTransformTag.jnew_0)
  (JR.clinitChain TransformTag%)
  (define this (new ValidationTransformTag% [jclass "ValidationTransformTag"]))
  (ValidationTransformTag.jinit_0 this)
  this)



