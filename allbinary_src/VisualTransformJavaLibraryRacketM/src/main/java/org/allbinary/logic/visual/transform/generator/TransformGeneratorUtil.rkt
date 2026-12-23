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
;; package org.allbinary.logic.visual.transform.generator

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/InputOutputTypeData.rkt" (InputOutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/TransformFactory.rkt" (TransformFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/generator/StoreFileGenerator.rkt" (StoreFileGenerator.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TransformGeneratorUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_generate_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (JR.namedInstance? jp2 "TransformInfoInterface") (JR.namedInstance? jp3 "TransformInfoInterface"))
         ((lambda (_abeClientInformation _transformInfoInterface _ownerTransformInfoInterface)
    (let ([_componentInterface JR.null][_result JR.null][_httpTransformInfoInterface JR.null][_inputOutputTypeData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate a view" this "generate()" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Generating View: " (JR.send _transformInfoInterface jm_getName_0)) this "generate()")))
            (set! _componentInterface (JR.send (TransformFactory.jm_getInstance_0) jm_getInstance_3 _abeClientInformation (JR.send _transformInfoInterface jm_getName_0) _ownerTransformInfoInterface))
            (set! _result (JR.send _componentInterface jm_view_0))
            (set! _httpTransformInfoInterface (JR.send _componentInterface jm_getTransformInfoInterface_0))
            (set! _inputOutputTypeData (InputOutputTypeData.jm_getInstance_0))
            (if (>= (JR.indexOf _result "<HTML>") 0)
                (begin
                (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_NAME _inputOutputTypeData) (JR.get-field f_DEFAULT _inputOutputTypeData)))
                (begin
                (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_NAME _inputOutputTypeData) (JR.get-field f_DEFAULT_FRAGMENT _inputOutputTypeData))))
            (JR.send (StoreFileGenerator.jnew_1 (JR.send _componentInterface jm_getTransformInfoInterface_0)) jm_process_1 _result))))) jp1 jp2 jp3)]
        [else
         ((lambda (_abeClientInformation _transformInfoDomNode _ownerTransformInfoInterface)
    (let ()
      (let/ec jreturn
        (JR.send this jm_generate_3 _abeClientInformation (JR.send _transformInfoDomNode jm_getTransformInfoInterface_0) _ownerTransformInfoInterface)))) jp1 jp2 jp3)]))))
(define (TransformGeneratorUtil.jclassValue) TransformGeneratorUtil%)
(JR.registerType "TransformGeneratorUtil" TransformGeneratorUtil%)

(define TransformGeneratorUtil.jcell_instance 'jnone)
(define (TransformGeneratorUtil.jstatic_instance)
  (when (eq? TransformGeneratorUtil.jcell_instance 'jnone) (set! TransformGeneratorUtil.jcell_instance (TransformGeneratorUtil.jnew_0)))
  TransformGeneratorUtil.jcell_instance)
(define (TransformGeneratorUtil.jsetstatic_instance value) (set! TransformGeneratorUtil.jcell_instance value))

(define (TransformGeneratorUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformGeneratorUtil.jnew_0)
  (define this (new TransformGeneratorUtil% [jclass "TransformGeneratorUtil"]))
  (TransformGeneratorUtil.jinit_0 this)
  this)

(define (TransformGeneratorUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformGeneratorUtil.jstatic_instance)))))



