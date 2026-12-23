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
;; package org.allbinary.data.tables.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoEntity.rkt" (TransformInfoEntity.jnew_3)])
(provide (all-defined-out))

(define TransformInfoEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.transform.info.TransformInfoEntityFactory")))
(define (TransformInfoEntityFactory.jclassValue) TransformInfoEntityFactory%)
(JR.registerType "TransformInfoEntityFactory" TransformInfoEntityFactory%)

(define (TransformInfoEntityFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoEntityFactory.jnew_0)
  (define this (new TransformInfoEntityFactory% [jclass "TransformInfoEntityFactory"]))
  (TransformInfoEntityFactory.jinit_0 this)
  this)

(define (TransformInfoEntityFactory.jm_getInstance_3 _transformInfoObjectConfigGeneratorFactoryInterface _transformInfoObjectConfigAndManipulatorFactoryInterface _transformInfoFactoryInterface)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "TransformInfoEntityFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (TransformInfoEntity.jnew_3 _transformInfoObjectConfigGeneratorFactoryInterface _transformInfoObjectConfigAndManipulatorFactoryInterface _transformInfoFactoryInterface))))))



