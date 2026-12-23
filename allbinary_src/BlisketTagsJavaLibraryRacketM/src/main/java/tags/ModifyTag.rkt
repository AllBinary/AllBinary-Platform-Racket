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
  "./HelperTag.rkt")
(lazy-require ["../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./HelperTag.rkt"))

(define ModifyTag%
  (class HelperTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.ModifyTag")
    (define/public (jm_insert_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to insert")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert()" _e)))
            (jreturn _error)))])
            (set! _helperClass (JR.javaClass (JR.send this jm_getHelper_0)))
            (set! _method (JR.send _helperClass jm_getMethod_2 "insert" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.send this jm_getHelper_0) JR.null))
            (jreturn _result)))))
    (define/public (jm_delete_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to delete")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
            (jreturn _error)))])
            (set! _helperClass (JR.javaClass (JR.send this jm_getHelper_0)))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_delete (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.send this jm_getHelper_0) JR.null))
            (jreturn _result)))))
    (define/public (jm_update_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _helperClass (JR.javaClass (JR.send this jm_getHelper_0)))
            (set! _method (JR.send _helperClass jm_getMethod_2 "update" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.send this jm_getHelper_0) JR.null))
            (jreturn _result)))))
    (define/public (jm_doStartTag_0)
    (let ([_request JR.null][_stringBuffer JR.null][_commonStrings JR.null][_output JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (HelperTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (HelperTag.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _request (JR.send (JR.get-field f_pageContext this) jm_getRequest_0))
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Command: ")
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getCommand_0))
                (JR.send _stringBuffer jm_append_1 " Request URI: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _request jm_getRequestURI_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (void)))
            (when (not (JR.null? (JR.send this jm_getCommand_0)))
                (begin
                (JR.send this jm_setHelper_0)
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT _commonStrings)) 0)
                    (begin
                    (set! _output (JR.send this jm_insert_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />")))))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DELETE _commonStrings)) 0)
                    (begin
                    (set! _output (JR.send this jm_delete_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />")))))
                    (when (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_UPDATE _commonStrings)) 0)
                    (begin
                    (set! _output (JR.send this jm_update_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />"))))))))))
            (jreturn (JR.get-field f_EVAL_BODY_INCLUDE this))))))))
(define (ModifyTag.jclassValue) ModifyTag%)
(JR.registerType "ModifyTag" ModifyTag%)

(JR.registerClass! ModifyTag% HelperTag% #f)

(define (ModifyTag.jinit_1 this _tagHelperFactoryInterface)
  (HelperTag.jinit_1 this _tagHelperFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (ModifyTag.jnew_1 _tagHelperFactoryInterface)
  (JR.clinitChain HelperTag%)
  (define this (new ModifyTag% [jclass "ModifyTag"]))
  (ModifyTag.jinit_1 this _tagHelperFactoryInterface)
  this)



