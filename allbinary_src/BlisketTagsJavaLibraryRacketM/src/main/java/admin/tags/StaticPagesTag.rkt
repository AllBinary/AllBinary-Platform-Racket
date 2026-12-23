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
(lazy-require ["../../admin/taghelpers/StaticPagesHelperFactory.rkt" (StaticPagesHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/StaticPagesRequestHelperFactory.rkt" (StaticPagesRequestHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/control/search/SearchData.rkt" (SearchData.jstatic_GENERATESTATICPAGES SearchData.jstatic_MAKEPUBLIC)])
(lazy-require ["../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define StaticPagesTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.StaticPagesTag")
    (field [f_xslFile JR.null])
    (define/public (jm_setXsl_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_xslFile this _value))))
    (define/public (jm_generateStaticPages_0)
    (let ([_anyType JR.null][_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to generate staticpages table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateStaticPages()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (StaticPagesRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _method (JR.send _helperClass jm_getMethod_2 "generateStaticPages" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_makePublic_0)
    (let ([_anyType JR.null][_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to makePublic")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "makePublic()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (StaticPagesRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _method (JR.send _helperClass jm_getMethod_2 "makePublic" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/override (jm_doStartTag_0)
    (let ([_output JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TableTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TableTag.jstatic_SKIP_BODY))))])
            (when (JR.send this jm_isEnabled_0)
                (begin
                (when (not (JR.null? (JR.send this jm_getCommand_0)))
                    (begin
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (SearchData.jstatic_GENERATESTATICPAGES)) 0)
                        (begin
                        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_TEMPLATEFILENAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_xslFile this))
                        (set! _output (JR.send this jm_generateStaticPages_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 _output))))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (SearchData.jstatic_MAKEPUBLIC)) 0)
                        (begin
                        (set! _output (JR.send this jm_makePublic_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 _output))))
                        (begin
                        (jreturn (super jm_doStartTag_0)))))))))
            (jreturn (TableTag.jstatic_SKIP_BODY))))))))
(define (StaticPagesTag.jclassValue) StaticPagesTag%)
(JR.registerType "StaticPagesTag" StaticPagesTag%)

(JR.registerClass! StaticPagesTag% TableTag% #f)

(define (StaticPagesTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (StaticPagesHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (StaticPagesRequestHelperFactory.jnew_0)))))
(define (StaticPagesTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new StaticPagesTag% [jclass "StaticPagesTag"]))
  (StaticPagesTag.jinit_0 this)
  this)



