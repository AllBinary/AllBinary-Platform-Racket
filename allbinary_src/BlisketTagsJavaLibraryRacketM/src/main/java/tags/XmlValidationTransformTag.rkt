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
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformTag.rkt"))

(define XmlValidationTransformTag%
  (class TransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.XmlValidationTransformTag")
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
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TransformTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TransformTag.jstatic_SKIP_BODY))))])
            (JR.send this jm_setHelper_0)
            (if (JR.send this jm_isValid_0)
                (begin
                (super jm_doStartTag_0)
                (jreturn (JR.get-field f_EVAL_BODY_INCLUDE this)))
                (begin
                (super jm_doStartTag_0)
                (jreturn (JR.get-field f_SKIP_BODY this))))))))))
(define (XmlValidationTransformTag.jclassValue) XmlValidationTransformTag%)
(JR.registerType "XmlValidationTransformTag" XmlValidationTransformTag%)

(JR.registerClass! XmlValidationTransformTag% TransformTag% #f)

(define (XmlValidationTransformTag.jinit_0 this)
  (TransformTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (XmlValidationTransformTag.jnew_0)
  (JR.clinitChain TransformTag%)
  (define this (new XmlValidationTransformTag% [jclass "XmlValidationTransformTag"]))
  (XmlValidationTransformTag.jinit_0 this)
  this)



