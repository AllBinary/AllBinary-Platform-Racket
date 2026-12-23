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
;; package views.business.context.modules.storefront.customizer

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/generator/TransformGeneratorUtil.rkt" (TransformGeneratorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CustomizerUtil.rkt" (CustomizerUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define StoreCustomizerComponentUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_generate_2 _abeClientInformation _transformInfoInterface)
    (let ([_customizerUtil JR.null][_allCustomizedViews JR.null][_size JR.null][_nextTransformInfoInterface JR.null][_allViewsToBeModified JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Generating Modified Views For: " (JR.send _transformInfoInterface jm_getName_0)) this "generateModifiedViews()")))
        (set! _customizerUtil (CustomizerUtil.jm_getInstance_0))
        (set! _allCustomizedViews (JR.send _customizerUtil jm_getTransformInfoObjectConfigGroupComponentNodes_1 _transformInfoInterface))
        (set! _size (JR.send _allCustomizedViews jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextTransformInfoInterface (JR.send _allCustomizedViews jm_get_1 _index))
            (set! _allViewsToBeModified (JR.send _customizerUtil jm_getTransformInfoObjectConfigComponentNodesToCustomize_2 _transformInfoInterface _nextTransformInfoInterface))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View or component that was modified by a Customizer: " (JR.send _nextTransformInfoInterface jm_getName_0)) this "generateModifiedViews()")))
            (JR.send this jm_generate_3 _abeClientInformation _transformInfoInterface _allViewsToBeModified))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_generate_3 _abeClientInformation _transformInfoInterface _allViewsToBeModifiedVector)
    (let ([_customizerUtil JR.null][_size JR.null][_nextTransformInfoInterface JR.null][_specifiedTransformInfoInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _customizerUtil (CustomizerUtil.jm_getInstance_0))
        (set! _size (JR.send _allViewsToBeModifiedVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextTransformInfoInterface (JR.send _allViewsToBeModifiedVector jm_get_1 _index))
            (set! _specifiedTransformInfoInterface (JR.send _customizerUtil jm_getTransformInfoInterfaceToCustomize_2 _transformInfoInterface _nextTransformInfoInterface))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Retrieved: " (JR.send _specifiedTransformInfoInterface jm_getName_0)) this "generateModifiedViews()")))
            (JR.send (TransformGeneratorUtil.jm_getInstance_0) jm_generate_3 _abeClientInformation _nextTransformInfoInterface _specifiedTransformInfoInterface))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (StoreCustomizerComponentUtil.jclassValue) StoreCustomizerComponentUtil%)
(JR.registerType "StoreCustomizerComponentUtil" StoreCustomizerComponentUtil%)

(define StoreCustomizerComponentUtil.jcell_instance 'jnone)
(define (StoreCustomizerComponentUtil.jstatic_instance)
  (when (eq? StoreCustomizerComponentUtil.jcell_instance 'jnone) (set! StoreCustomizerComponentUtil.jcell_instance (StoreCustomizerComponentUtil.jnew_0)))
  StoreCustomizerComponentUtil.jcell_instance)
(define (StoreCustomizerComponentUtil.jsetstatic_instance value) (set! StoreCustomizerComponentUtil.jcell_instance value))

(define (StoreCustomizerComponentUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (StoreCustomizerComponentUtil.jnew_0)
  (define this (new StoreCustomizerComponentUtil% [jclass "StoreCustomizerComponentUtil"]))
  (StoreCustomizerComponentUtil.jinit_0 this)
  this)

(define (StoreCustomizerComponentUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreCustomizerComponentUtil.jstatic_instance)))))



