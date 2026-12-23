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
(lazy-require ["../../admin/taghelpers/BasicTextEmailHelperFactory.rkt" (BasicTextEmailHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define BasicTextEmailTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.BasicTextEmailTag")
    (field [f_logUtil JR.null])
    (field [f_subject JR.null])
    (field [f_body JR.null])
    (define/public (jm_setSubject_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_subject this _value))))
    (define/public (jm_setBody_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_body this _value))))
    (define/public (jm_send_0)
    (let ([_propertiesHashMap JR.null][_anyType JR.null][_method JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to Send Email.")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "send()" _e)))
            (jreturn _error)))])
            (set! _propertiesHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _propertiesHashMap jm_put_2 "Subject" (JR.get-field f_subject this))
            (JR.send _propertiesHashMap jm_put_2 "Body" (JR.get-field f_body this))
            (set! _anyType (JR.send (BasicTextEmailHelperFactory.jnew_0) jm_getInstance_2 _propertiesHashMap (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "send" JR.null))
            (JR.send _method jm_invoke_2 _anyType JR.null)
            (jreturn "Email Sent")))))
    (define/public (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))])
            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_send_0))
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))))))
(define (BasicTextEmailTag.jclassValue) BasicTextEmailTag%)
(JR.registerType "BasicTextEmailTag" BasicTextEmailTag%)

(JR.registerClass! BasicTextEmailTag% CustomTagSupport% #f)

(define (BasicTextEmailTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn (void))))
(define (BasicTextEmailTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new BasicTextEmailTag% [jclass "BasicTextEmailTag"]))
  (BasicTextEmailTag.jinit_0 this)
  this)



