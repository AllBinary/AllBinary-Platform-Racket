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
;; package org.allbinary.game.configuration.feature

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/configuration/event/GameFeatureEvent.rkt" (GameFeatureEvent.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/configuration/event/GameFeatureEventHandler.rkt" (GameFeatureEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/os/OperatingSystemFactory.rkt" (OperatingSystemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["./InputFeatureFactory.rkt" (InputFeatureFactory.jm_getInstance_0)])
(lazy-require ["./SensorFeatureFactory.rkt" (SensorFeatureFactory.jm_getInstance_0)])
(lazy-require ["./TouchFeatureFactory.rkt" (TouchFeatureFactory.jm_getInstance_0)])
(lazy-require ["./MainFeatureFactory.rkt" (MainFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define Features%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.feature.Features")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_list JR.null])
    (field [f_defaultList JR.null])
    (define/public (jm_addDefault_1 _gameFeature)
    (let ()
      (let/ec jreturn
        (JR.send this jm_add_1 _gameFeature)
        (when (not (JR.send (JR.get-field f_defaultList this) jm_contains_1 _gameFeature))
            (begin
            (JR.send (JR.get-field f_defaultList this) jm_add_1 _gameFeature))))))
    (define/public (jm_add_1 _gameFeature)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_list this) jm_contains_1 _gameFeature))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START_LABEL (CommonLabels.jm_getInstance_0))) jm_append_1 (JR.send _gameFeature jm_toString_0)) jm_toString_0) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_list this) jm_add_1 _gameFeature)
            (JR.send (GameFeatureEventHandler.jm_getInstance_0) jm_fireEvent_1 (GameFeatureEvent.jnew_2 _gameFeature (JR.send _gameFeature jm_toString_0))))))))
    (define/public (jm_removeDefault_1 _gameFeature)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START_LABEL (CommonLabels.jm_getInstance_0))) jm_append_1 (JR.send _gameFeature jm_toString_0)) jm_toString_0) this "removeDefault")
        (JR.send this jm_remove_1 _gameFeature)
        (JR.send (JR.get-field f_defaultList this) jm_remove_1 _gameFeature))))
    (define/public (jm_remove_1 _gameFeature)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_list this) jm_contains_1 _gameFeature)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_REMOVE (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_list this) jm_remove_1 _gameFeature)
            (JR.send (GameFeatureEventHandler.jm_getInstance_0) jm_fireEvent_1 (GameFeatureEvent.jnew_2 _gameFeature (JR.send _gameFeature jm_toString_0))))))))
    (define/public (jm_init_0)
    (let ([_gameFeatureFactory JR.null][_inputFeatureFactory JR.null][_sensorFeatureFactory JR.null][_touchFeatureFactory JR.null][_operatingSystemInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)))])
            (set! _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
            (set! _inputFeatureFactory (InputFeatureFactory.jm_getInstance_0))
            (set! _sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
            (set! _touchFeatureFactory (TouchFeatureFactory.jm_getInstance_0))
            (JR.send this jm_addDefault_1 (JR.get-field f_ARTIFICIAL_INTELLEGENCE_PROCESSOR _gameFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR _gameFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_GAME_INPUT_LAYER_PROCESSOR _gameFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_TICKABLE_LAYER_PROCESSOR _gameFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_MULTI_KEY_PRESS _inputFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_REMOVE_DUPLICATE_KEY_PRESSES _inputFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_SCREEN_SHAKE _gameFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION _gameFeatureFactory))
            (set! _operatingSystemInterface (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0))
            (if (JR.send _operatingSystemInterface jm_isOverScan_0)
                (begin
                (JR.send this jm_addDefault_1 (JR.get-field f_NO_ORIENTATION _sensorFeatureFactory))
                (JR.send this jm_addDefault_1 (JR.get-field f_HIDE_SCREEN_BUTTONS _touchFeatureFactory)))
                (begin
                (JR.send this jm_addDefault_1 (JR.get-field f_ORIENTATION_SENSORS _sensorFeatureFactory))
                (JR.send this jm_addDefault_1 (JR.get-field f_AUTO_HIDE_SHOW_SCREEN_BUTTONS _touchFeatureFactory))))
            (JR.send this jm_addDefault_1 (JR.get-field f_TOUCH_ENABLED _touchFeatureFactory))
            (JR.send this jm_addDefault_1 (JR.get-field f_FULL_SCREEN (MainFeatureFactory.jm_getInstance_0)))
            (JR.send this jm_addDefault_1 (JR.get-field f_LOAD_ONDEMAND (MainFeatureFactory.jm_getInstance_0)))))))
    (define/public (jm_isDefault_1 _gameFeature)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_defaultList this) jm_contains_1 _gameFeature)))))
    (define/public (jm_isFeature_1 _gameFeature)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_list this) jm_contains_1 _gameFeature)))))
    (define/public (jm_toggle_1 _gameFeature)
    (let ()
      (let/ec jreturn
        (if (JR.send this jm_isFeature_1 _gameFeature)
            (begin
            (JR.send this jm_remove_1 _gameFeature))
            (begin
            (JR.send this jm_add_1 _gameFeature))))))))
(define (Features.jclassValue) Features%)
(JR.registerType "Features" Features%)

(define Features.jcell_SINGLETON 'jnone)
(define (Features.jstatic_SINGLETON)
  (when (eq? Features.jcell_SINGLETON 'jnone) (set! Features.jcell_SINGLETON (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  Features.jcell_SINGLETON)
(define (Features.jsetstatic_SINGLETON value) (set! Features.jcell_SINGLETON value))

(define (Features.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_list this (BasicArrayListD.jnew_0))
        (JR.set-field! f_defaultList this (BasicArrayListD.jnew_0))
        (JR.send this jm_init_0))))
(define (Features.jnew_0)
  (define this (new Features% [jclass "Features"]))
  (Features.jinit_0 this)
  this)

(define (Features.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (Features.jstatic_SINGLETON) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! Features.jcell_SINGLETON (Features.jnew_0))))
        (jreturn (Features.jstatic_SINGLETON)))))



