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
(lazy-require ["../../admin/taghelpers/PaymentGatewayHelperFactory.rkt" (PaymentGatewayHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define PaymentGatewayTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.PaymentGatewayTag")
    (define/public (jm_process_0)
    (let ([_anyType JR.null][_helperClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "LicensingException" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _anyType (JR.send (PaymentGatewayHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/override (jm_doStartTag_0)
    (let ([_output JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TableTag.jstatic_SKIP_BODY))))])
            (when (JR.send this jm_isEnabled_0)
                (begin
                (if (or (or (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY)) 0)) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)) 0))
                    (begin
                    (set! _output (JR.send this jm_process_0))
                    (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />")))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0)
                        (begin
                        (jreturn (JR.get-field f_SKIP_BODY this)))
                        (begin
                        (jreturn (JR.get-field f_EVAL_BODY_INCLUDE this)))))
                    (begin
                    (jreturn (super jm_doStartTag_0))))))
            (jreturn (TableTag.jstatic_SKIP_BODY))))))))
(define (PaymentGatewayTag.jclassValue) PaymentGatewayTag%)
(JR.registerType "PaymentGatewayTag" PaymentGatewayTag%)

(JR.registerClass! PaymentGatewayTag% TableTag% #f)

(define (PaymentGatewayTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (PaymentGatewayHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (PaymentGatewayHelperFactory.jnew_0)))))
(define (PaymentGatewayTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new PaymentGatewayTag% [jclass "PaymentGatewayTag"]))
  (PaymentGatewayTag.jinit_0 this)
  this)



