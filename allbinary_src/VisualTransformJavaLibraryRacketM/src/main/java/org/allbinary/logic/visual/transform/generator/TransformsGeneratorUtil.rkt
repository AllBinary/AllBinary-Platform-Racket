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
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformGeneratorUtil.rkt" (TransformGeneratorUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define TransformsGeneratorUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_generateComponentsFromObjectConfig_3 _abeClientInformation _transformInfoInterface _group)
    (let ([_transformInfoObjectConfigInterface JR.null][_result JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Started Group: " _group) this "generateComponentsFromObjectConfig(2)")))
        (set! _transformInfoObjectConfigInterface (JR.send _transformInfoInterface jm_getObjectConfigInterface_0))
        (set! _result (JR.send this jm_generateComponentsFromObjectConfig_4 _abeClientInformation _transformInfoObjectConfigInterface _transformInfoInterface _group))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "End Group: " _group) this "generateComponentsFromObjectConfig(2)")))
        (jreturn _result))))
    (define/public (jm_generateComponentsFromObjectConfig_4 _abeClientInformation _transformInfoObjectConfigInterface _transformInfoInterface _group)
    (let ([_transformInfoObjectConfigComponentVector JR.null][_stringBuffer JR.null][_size JR.null][_transformInfoObjectConfigComponent JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Started Group: " _group) this "generateComponentsFromObjectConfig()")))
        (set! _transformInfoObjectConfigComponentVector (JR.send _transformInfoObjectConfigInterface jm_getTransformsGroup_1 _group))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Processing ")
            (JR.send _stringBuffer jm_appendint_1 (JR.send _transformInfoObjectConfigComponentVector jm_size_0))
            (JR.send _stringBuffer jm_append_1 " Components Group: ")
            (JR.send _stringBuffer jm_append_1 _group)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "generateComponentsFromObjectConfig()")))
        (when (< (JR.send _transformInfoObjectConfigComponentVector jm_size_0) 1)
            (begin
            (raise (JR.newException "Exception" "No Pages Generated For Template."))))
        (set! _size (JR.send _transformInfoObjectConfigComponentVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _transformInfoObjectConfigComponent (JR.send _transformInfoObjectConfigComponentVector jm_get_1 _index))
            (JR.send (TransformGeneratorUtil.jm_getInstance_0) jm_generate_3 _abeClientInformation _transformInfoObjectConfigComponent _transformInfoInterface))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Done Group: " _group) this "generateComponentsFromObjectConfig()")))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "<!-- Generated all template views successfully for View: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _transformInfoInterface jm_getName_0))
        (JR.send _stringBuffer jm_append_1 "-->")
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (TransformsGeneratorUtil.jclassValue) TransformsGeneratorUtil%)
(JR.registerType "TransformsGeneratorUtil" TransformsGeneratorUtil%)

(define TransformsGeneratorUtil.jcell_instance 'jnone)
(define (TransformsGeneratorUtil.jstatic_instance)
  (when (eq? TransformsGeneratorUtil.jcell_instance 'jnone) (set! TransformsGeneratorUtil.jcell_instance (TransformsGeneratorUtil.jnew_0)))
  TransformsGeneratorUtil.jcell_instance)
(define (TransformsGeneratorUtil.jsetstatic_instance value) (set! TransformsGeneratorUtil.jcell_instance value))

(define (TransformsGeneratorUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformsGeneratorUtil.jnew_0)
  (define this (new TransformsGeneratorUtil% [jclass "TransformsGeneratorUtil"]))
  (TransformsGeneratorUtil.jinit_0 this)
  this)

(define (TransformsGeneratorUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformsGeneratorUtil.jstatic_instance)))))



