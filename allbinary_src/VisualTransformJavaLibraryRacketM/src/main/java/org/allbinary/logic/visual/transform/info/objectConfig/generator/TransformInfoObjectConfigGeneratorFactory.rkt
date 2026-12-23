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
;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "./TransformInfoObjectConfigGeneratorFactoryInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/InputOutputTypeData.rkt" (InputOutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StoreFileGenerator.rkt" (StoreFileGenerator.jnew_1)])
(lazy-require ["./BasicGenerator.rkt" (BasicGenerator.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfigGeneratorFactoryInterface.rkt"))

(define TransformInfoObjectConfigGeneratorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 _transformInfoInterface)
    (let ([_type JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _type (JR.send (JR.send _transformInfoInterface jm_getObjectConfigInterface_0) jm_getOutputTypeName_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Generating Instance for type: " _type) this (JR.get-field f_GET_INSTANCE _commonStrings))))
        (if (or (or (JR.null? _type) (= (JR.compareTo _type (JR.get-field f_RESPONSE (InputOutputTypeData.jm_getInstance_0))) 0)) (JR.send _transformInfoInterface jm_isChild_0))
            (begin
            (jreturn (BasicGenerator.jnew_0)))
            (if (= (JR.compareTo _type (JR.get-field f_FILE (InputOutputTypeData.jm_getInstance_0))) 0)
            (begin
            (jreturn (StoreFileGenerator.jnew_1 _transformInfoInterface)))
            (begin
            (raise (JR.newException "Exception" "No Such TransformInfoObjectConfigGenerator Type"))))))))))
(define (TransformInfoObjectConfigGeneratorFactory.jclassValue) TransformInfoObjectConfigGeneratorFactory%)
(JR.registerType "TransformInfoObjectConfigGeneratorFactory" TransformInfoObjectConfigGeneratorFactory%)

(define TransformInfoObjectConfigGeneratorFactory.jcell_instance 'jnone)
(define (TransformInfoObjectConfigGeneratorFactory.jstatic_instance)
  (when (eq? TransformInfoObjectConfigGeneratorFactory.jcell_instance 'jnone) (set! TransformInfoObjectConfigGeneratorFactory.jcell_instance (TransformInfoObjectConfigGeneratorFactory.jnew_0)))
  TransformInfoObjectConfigGeneratorFactory.jcell_instance)
(define (TransformInfoObjectConfigGeneratorFactory.jsetstatic_instance value) (set! TransformInfoObjectConfigGeneratorFactory.jcell_instance value))

(define (TransformInfoObjectConfigGeneratorFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoObjectConfigGeneratorFactory.jnew_0)
  (define this (new TransformInfoObjectConfigGeneratorFactory% [jclass "TransformInfoObjectConfigGeneratorFactory"]))
  (TransformInfoObjectConfigGeneratorFactory.jinit_0 this)
  this)

(define (TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoObjectConfigGeneratorFactory.jstatic_instance)))))



