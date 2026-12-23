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
;; package org.allbinary.logic.communication.log.config.type

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2 DomSearchHelper.jm_getNodeNoThrow_2)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putSE_4)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/LoggingInitInfo.rkt" (LoggingInitInfo.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["./LogConfigTypeData.rkt" (LogConfigTypeData.jm_getInstance_0)])
(lazy-require ["./LogConfigType.rkt" (LogConfigType.jstatic_availableLogConfigTypes)])
(provide (all-defined-out))

(define LogConfigTypes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.type.LogConfigTypes")))
(define (LogConfigTypes.jclassValue) LogConfigTypes%)
(JR.registerType "LogConfigTypes" LogConfigTypes%)

(define LogConfigTypes.jclinit_done #f)
(define (LogConfigTypes.jclinit)
  (unless LogConfigTypes.jclinit_done
    (set! LogConfigTypes.jclinit_done #t)
    (LogConfigTypes.jinitializer)))

(JR.registerClass! LogConfigTypes% #f LogConfigTypes.jclinit)

(define LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION 'jnone)
(define (LogConfigTypes.jstatic_JSP_ERROR_NO_FUNCTION)
  (when (eq? LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION 'jnone) (set! LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION "in JSP Not In Function"))
  LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION)
(define (LogConfigTypes.jsetstatic_JSP_ERROR_NO_FUNCTION value)
  (LogConfigTypes.jclinit) (set! LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION value))

(define LogConfigTypes.jcell_LOGGING 'jnone)
(define (LogConfigTypes.jstatic_LOGGING)
  (LogConfigTypes.jclinit)
  (when (eq? LogConfigTypes.jcell_LOGGING 'jnone) (set! LogConfigTypes.jcell_LOGGING (BasicArrayListD.jnew_0)))
  LogConfigTypes.jcell_LOGGING)
(define (LogConfigTypes.jsetstatic_LOGGING value)
  (LogConfigTypes.jclinit) (set! LogConfigTypes.jcell_LOGGING value))

(define (LogConfigTypes.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LogConfigTypes.jnew_0)
  (LogConfigTypes.jclinit)
  (define this (new LogConfigTypes% [jclass "LogConfigTypes"]))
  (LogConfigTypes.jinit_0 this)
  this)

(define (LogConfigTypes.jm_init_0)
  (LogConfigTypes.jclinit)
    (let ([_loggingInitInfo JR.null][_logConfigTypeVector JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putSE_4 "Unable to initialize LogConfigTypes" "LogConfigTypes" "init()" _e)))])
            (PreLogUtil.jm_put_3 "Initialize LogconfigTypes" "LogConfigTypes" "init()")
            (LogConfigTypeFactory.jm_getInstance_0)
            (set! _loggingInitInfo (LoggingInitInfo.jnew_0))
            (set! _logConfigTypeVector (JR.send _loggingInitInfo jm_getTypeList_0))
            (PreLogUtil.jm_put_3 (JR.concat "Number Of Log Configs: " (JR.str (JR.send _loggingInitInfo jm_getNumberOfLogConfigs_0))) "LogConfigTypes" "init()")
            (PreLogUtil.jm_put_3 (JR.concat "Number Of Log Config Type Names: " (JR.str (JR.send _logConfigTypeVector jm_size_0))) "LogConfigTypes" "init()")
            (JR.send (LogConfigTypes.jstatic_LOGGING) jm_addAllList_1 _logConfigTypeVector)
            (JR.send (LogConfigTypes.jstatic_LOGGING) jm_add_1 (JR.get-field f_NETBEANS_MODULE (LogConfigTypeFactory.jm_getInstance_0)))))))

(define (LogConfigTypes.jm_getInstance_1 _node)
  (LogConfigTypes.jclinit)
    (let ([_nameValueNode JR.null][_name JR.null][_descriptionValueNode JR.null][_description JR.null][_availableLogConfigTypes JR.null][_size JR.null][_logConfigType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nameValueNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (LogConfigTypeData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (set! _name (DomNodeHelper.jm_getTextNodeValue_1 _nameValueNode))
        (set! _descriptionValueNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.get-field f_DESCRIPTION (LogConfigTypeData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (when (not (JR.null? _descriptionValueNode))
            (begin
            (set! _description (DomNodeHelper.jm_getTextNodeValue_1 _descriptionValueNode))))
        (set! _availableLogConfigTypes (LogConfigType.jstatic_availableLogConfigTypes))
        (set! _size (JR.send _availableLogConfigTypes jm_size_0))
        (set! _logConfigType JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _logConfigType (JR.send _availableLogConfigTypes jm_get_1 _index))
            (when (eq? (JR.send (JR.send _logConfigType jm_getName_0) jm_compareTo_1 _name) 0)
                (begin
                (jreturn _logConfigType))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.concat "No Such LogConfigType: " _name))))))

(define (LogConfigTypes.jinitializer)
    (let ()
      (let/ec jreturn
        (LogConfigTypes.jm_init_0))))



