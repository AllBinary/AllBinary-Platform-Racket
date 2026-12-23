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
  "../../tags/StoreValidationTransformTag.rkt")
(lazy-require ["../../admin/taghelpers/PaymentProcessHelperFactory.rkt" (PaymentProcessHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/StoreValidationTransformTag.rkt"))

(define PaymentProcessTag%
  (class StoreValidationTransformTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.PaymentProcessTag")
    (define/public (jm_process_0)
    (let ([_anyType JR.null][_helperClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LICENSINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "LicensingException" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _anyType (JR.send (PaymentProcessHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))])
            (if (or (or (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY)) 0)) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)) 0))
                (begin
                (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat (JR.str (JR.send this jm_process_0)) "<br />"))
                (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0)
                    (begin
                    (jreturn (JR.get-field f_SKIP_BODY this)))
                    (begin
                    (jreturn (JR.get-field f_EVAL_BODY_INCLUDE this)))))
                (begin
                (raise (JR.newException "Exception" "No Such Payment Processing Command"))))))))))
(define (PaymentProcessTag.jclassValue) PaymentProcessTag%)
(JR.registerType "PaymentProcessTag" PaymentProcessTag%)

(JR.registerClass! PaymentProcessTag% StoreValidationTransformTag% #f)

(define (PaymentProcessTag.jinit_0 this)
  (StoreValidationTransformTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PaymentProcessTag.jnew_0)
  (JR.clinitChain StoreValidationTransformTag%)
  (define this (new PaymentProcessTag% [jclass "PaymentProcessTag"]))
  (PaymentProcessTag.jinit_0 this)
  this)



