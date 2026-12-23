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
(lazy-require ["../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./WorkFlowWrapper.rkt" (WorkFlowWrapper.jnew_1)])
(provide (all-defined-out))

(define DbWorkFlowFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.DbWorkFlowFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_2 _abeClientInformation _hashMap)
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
            (set! _params (JR.newArray JR.null 1))
            (set! _classes (JR.newArray JR.null 1))
            (vector-set! _classes 0 (JR.javaClass _hashMap))
            (vector-set! _params 0 _hashMap)
            (set! _anyType (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation _className _classes _params))
            (jreturn (WorkFlowWrapper.jnew_1 _anyType))))))))
(define (DbWorkFlowFactory.jclassValue) DbWorkFlowFactory%)
(JR.registerType "DbWorkFlowFactory" DbWorkFlowFactory%)

(define DbWorkFlowFactory.jcell_instance 'jnone)
(define (DbWorkFlowFactory.jstatic_instance)
  (when (eq? DbWorkFlowFactory.jcell_instance 'jnone) (set! DbWorkFlowFactory.jcell_instance (DbWorkFlowFactory.jnew_0)))
  DbWorkFlowFactory.jcell_instance)
(define (DbWorkFlowFactory.jsetstatic_instance value) (set! DbWorkFlowFactory.jcell_instance value))

(define (DbWorkFlowFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (DbWorkFlowFactory.jnew_0)
  (define this (new DbWorkFlowFactory% [jclass "DbWorkFlowFactory"]))
  (DbWorkFlowFactory.jinit_0 this)
  this)

(define (DbWorkFlowFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DbWorkFlowFactory.jstatic_instance)))))



