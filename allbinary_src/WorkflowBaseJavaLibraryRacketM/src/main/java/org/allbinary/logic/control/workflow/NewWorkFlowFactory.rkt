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
;; package org.allbinary.logic.control.workflow

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../org/allbinary/business/DynamicObjectData.rkt" (DynamicObjectData.jstatic_NAME)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./WorkFlowWrapper.rkt" (WorkFlowWrapper.jnew_1)])
(provide (all-defined-out))

(define NewWorkFlowFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.NewWorkFlowFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_3 _abeClientInformation _hashMap _pageContext)
    (let ([_className JR.null][_params JR.null][_classes JR.null][_anyType JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getInstance(HashMap)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getInstance(HashMap)" _e)))
            (raise _e)))])
            (set! _className (JR.send _hashMap jm_get_1 (DynamicObjectData.jstatic_NAME)))
            (set! _params (JR.newArray JR.null 2))
            (set! _classes (JR.newArray JR.null 2))
            (vector-set! _classes 0 (JR.javaClass _hashMap))
            (vector-set! _classes 1 (JR.send (AbeFactory.jm_getInstance_0) jm_getClass_2 _abeClientInformation "javax.servlet.jsp.PageContext"))
            (vector-set! _params 0 _hashMap)
            (vector-set! _params 1 _pageContext)
            (set! _anyType (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation _className _classes _params))
            (jreturn (WorkFlowWrapper.jnew_1 _anyType))))))
    (define/public (jm_getInstance_2 _abeClientInformation _className)
    (let ([_stringUtil JR.null][_anyType JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (if (and (not (JR.null? _className)) (not (eq? (JR.compareTo _className (JR.get-field f_EMPTY_STRING _stringUtil)) 0)))
                (begin
                (set! _anyType (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation _className JR.null JR.null))
                (jreturn (WorkFlowWrapper.jnew_1 _anyType)))
                (begin
                (raise (JR.newException "Exception" "No WorkFlow ClassName"))))))))))
(define (NewWorkFlowFactory.jclassValue) NewWorkFlowFactory%)
(JR.registerType "NewWorkFlowFactory" NewWorkFlowFactory%)

(define NewWorkFlowFactory.jcell_instance 'jnone)
(define (NewWorkFlowFactory.jstatic_instance)
  (when (eq? NewWorkFlowFactory.jcell_instance 'jnone) (set! NewWorkFlowFactory.jcell_instance (NewWorkFlowFactory.jnew_0)))
  NewWorkFlowFactory.jcell_instance)
(define (NewWorkFlowFactory.jsetstatic_instance value) (set! NewWorkFlowFactory.jcell_instance value))

(define (NewWorkFlowFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (NewWorkFlowFactory.jnew_0)
  (define this (new NewWorkFlowFactory% [jclass "NewWorkFlowFactory"]))
  (NewWorkFlowFactory.jinit_0 this)
  this)

(define (NewWorkFlowFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NewWorkFlowFactory.jstatic_instance)))))



