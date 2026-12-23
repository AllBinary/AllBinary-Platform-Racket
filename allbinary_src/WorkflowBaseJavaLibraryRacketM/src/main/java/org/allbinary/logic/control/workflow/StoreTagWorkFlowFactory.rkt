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
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define StoreTagWorkFlowFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_3 _abeClientInformation _propertiesHashMap _pageContext)
    (let ([_workFlowClassName JR.null][_stringBuffer JR.null][_commonStrings JR.null][_params JR.null][_classes JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _workFlowClassName (JR.send _propertiesHashMap jm_get_1 (DynamicObjectData.jstatic_NAME)))
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Error Creating WorkFlow: ")
                (JR.send _stringBuffer jm_append_1 _workFlowClassName)
                (JR.send _stringBuffer jm_append_1 "->")
                (JR.send _stringBuffer jm_append_1 (JR.javaClass (StoreTagWorkFlowFactory.jstatic_instance)))
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _workFlowClassName (JR.send _propertiesHashMap jm_get_1 (DynamicObjectData.jstatic_NAME)))
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Error Creating WorkFlow: ")
                (JR.send _stringBuffer jm_append_1 _workFlowClassName)
                (JR.send _stringBuffer jm_append_1 "->")
                (JR.send _stringBuffer jm_append_1 (JR.javaClass (StoreTagWorkFlowFactory.jstatic_instance)))
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (set! _workFlowClassName (JR.send _propertiesHashMap jm_get_1 (DynamicObjectData.jstatic_NAME)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Creating WorkFlow: ")
                (JR.send _stringBuffer jm_append_1 _workFlowClassName)
                (JR.send _stringBuffer jm_append_1 "->")
                (JR.send _stringBuffer jm_append_1 (JR.javaClass (StoreTagWorkFlowFactory.jstatic_instance)))
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_GET_INSTANCE _commonStrings))))
            (set! _params (JR.newArray JR.null 2))
            (set! _classes (JR.newArray JR.null 2))
            (vector-set! _classes 0 (JR.javaClass _propertiesHashMap))
            (vector-set! _classes 1 (JR.send (AbeFactory.jm_getInstance_0) jm_getClass_2 _abeClientInformation "javax.servlet.jsp.PageContext"))
            (vector-set! _params 0 _propertiesHashMap)
            (vector-set! _params 1 _pageContext)
            (jreturn (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation _workFlowClassName _classes _params))))))))
(define (StoreTagWorkFlowFactory.jclassValue) StoreTagWorkFlowFactory%)
(JR.registerType "StoreTagWorkFlowFactory" StoreTagWorkFlowFactory%)

(define StoreTagWorkFlowFactory.jcell_instance 'jnone)
(define (StoreTagWorkFlowFactory.jstatic_instance)
  (when (eq? StoreTagWorkFlowFactory.jcell_instance 'jnone) (set! StoreTagWorkFlowFactory.jcell_instance (StoreTagWorkFlowFactory.jnew_0)))
  StoreTagWorkFlowFactory.jcell_instance)
(define (StoreTagWorkFlowFactory.jsetstatic_instance value) (set! StoreTagWorkFlowFactory.jcell_instance value))

(define (StoreTagWorkFlowFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (StoreTagWorkFlowFactory.jnew_0)
  (define this (new StoreTagWorkFlowFactory% [jclass "StoreTagWorkFlowFactory"]))
  (StoreTagWorkFlowFactory.jinit_0 this)
  this)

(define (StoreTagWorkFlowFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreTagWorkFlowFactory.jstatic_instance)))))



