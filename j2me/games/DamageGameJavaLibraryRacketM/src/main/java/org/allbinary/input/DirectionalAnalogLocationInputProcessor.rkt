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
;; package org.allbinary.input

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/android/input/motion/AnalogLocationInputProcessor.rkt"
  "../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt")
(lazy-require ["../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/input/event/GameKeyEvent.rkt" (GameKeyEvent.jstatic_NONE)])
(lazy-require ["../../../org/allbinary/game/input/event/GameKeyEventFactory.rkt" (GameKeyEventFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/android/input/motion/AnalogLocationInputProcessor.rkt"))
(provide (all-from-out "../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt"))

(define DirectionalAnalogLocationInputProcessor%
  (class AnalogLocationInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.DirectionalAnalogLocationInputProcessor")
    (field [f_logUtil JR.null])
    (field [f_inputProcessorArray JR.null])
    (field [f_gameKeyFactory JR.null])
    (field [f_leftGameKeyEvent JR.null])
    (field [f_rightGameKeyEvent JR.null])
    (field [f_upGameKeyEvent JR.null])
    (field [f_downGameKeyEvent JR.null])
    (field [f_leftTriggerGameKeyEvent JR.null])
    (field [f_rightTriggerGameKeyEvent JR.null])
    (define/override (jm_process_2 _allbinaryLayerManager _analogLocationInput)
    (let ([_customGPoint JR.null][_x JR.null][_y JR.null][_leftTrigger JR.null][_rightTrigger JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Unable to process analog input" this (JR.get-field f_PROCESS _commonStrings) _e)))])
            (set! _customGPoint JR.null)
            (set! _customGPoint (JR.send _analogLocationInput jm_getCustomGPoint_0))
            (set! _x (JR.send _customGPoint jm_getX_0))
            (set! _y (JR.send _customGPoint jm_getY_0))
            (set! _leftTrigger (JR.send _analogLocationInput jm_getLeftTrigger_0))
            (set! _rightTrigger (JR.send _analogLocationInput jm_getRightTrigger_0))
            (if (< _x 0)
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) (JR.send (JR.get-field f_leftGameKeyEvent this) jm_getKey_0)) jm_processAnalog_3 _allbinaryLayerManager (JR.get-field f_leftGameKeyEvent this) _x))
                (when (> _x 0)
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) (JR.send (JR.get-field f_rightGameKeyEvent this) jm_getKey_0)) jm_processAnalog_3 _allbinaryLayerManager (JR.get-field f_rightGameKeyEvent this) _x))))
            (if (< _y 0)
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) (JR.send (JR.get-field f_downGameKeyEvent this) jm_getKey_0)) jm_processAnalog_3 _allbinaryLayerManager (JR.get-field f_downGameKeyEvent this) _y))
                (when (> _y 0)
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) (JR.send (JR.get-field f_upGameKeyEvent this) jm_getKey_0)) jm_processAnalog_3 _allbinaryLayerManager (JR.get-field f_upGameKeyEvent this) _y))))
            (when (> _leftTrigger 0)
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) (JR.send (JR.get-field f_leftTriggerGameKeyEvent this) jm_getKey_0)) jm_processAnalog_3 _allbinaryLayerManager (JR.get-field f_leftTriggerGameKeyEvent this) _leftTrigger)))
            (when (> _rightTrigger 0)
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) (JR.send (JR.get-field f_rightTriggerGameKeyEvent this) jm_getKey_0)) jm_processAnalog_3 _allbinaryLayerManager (JR.get-field f_rightTriggerGameKeyEvent this) _rightTrigger)))))))
    (define/public (jm_getSourceId_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (DirectionalAnalogLocationInputProcessor.jclassValue) DirectionalAnalogLocationInputProcessor%)
(JR.registerType "DirectionalAnalogLocationInputProcessor" DirectionalAnalogLocationInputProcessor%)

(JR.registerClass! DirectionalAnalogLocationInputProcessor% AnalogLocationInputProcessor% #f)

(define (DirectionalAnalogLocationInputProcessor.jinit_1 this _inputProcessorArray)
  (AnalogLocationInputProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (set-field! f_gameKeyFactory this (GameKeyFactory.jm_getInstance_0))
    (set-field! f_leftGameKeyEvent this (GameKeyEvent.jstatic_NONE))
    (set-field! f_rightGameKeyEvent this (GameKeyEvent.jstatic_NONE))
    (set-field! f_upGameKeyEvent this (GameKeyEvent.jstatic_NONE))
    (set-field! f_downGameKeyEvent this (GameKeyEvent.jstatic_NONE))
    (set-field! f_leftTriggerGameKeyEvent this (GameKeyEvent.jstatic_NONE))
    (set-field! f_rightTriggerGameKeyEvent this (GameKeyEvent.jstatic_NONE))
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (JR.set-field! f_inputProcessorArray this _inputProcessorArray)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings) _e)))])
            (JR.set-field! f_leftGameKeyEvent this (JR.send (GameKeyEventFactory.jm_getInstance_0) jm_getInstanceForInput_2 this (JR.get-field f_LEFT (JR.get-field f_gameKeyFactory this))))
            (JR.set-field! f_rightGameKeyEvent this (JR.send (GameKeyEventFactory.jm_getInstance_0) jm_getInstanceForInput_2 this (JR.get-field f_RIGHT (JR.get-field f_gameKeyFactory this))))
            (JR.set-field! f_upGameKeyEvent this (JR.send (GameKeyEventFactory.jm_getInstance_0) jm_getInstanceForInput_2 this (JR.get-field f_UP (JR.get-field f_gameKeyFactory this))))
            (JR.set-field! f_downGameKeyEvent this (JR.send (GameKeyEventFactory.jm_getInstance_0) jm_getInstanceForInput_2 this (JR.get-field f_DOWN (JR.get-field f_gameKeyFactory this))))
            (JR.set-field! f_leftTriggerGameKeyEvent this (JR.send (GameKeyEventFactory.jm_getInstance_0) jm_getInstanceForInput_2 this (JR.get-field f_KEY_NUM0 (JR.get-field f_gameKeyFactory this))))
            (JR.set-field! f_rightTriggerGameKeyEvent this (JR.send (GameKeyEventFactory.jm_getInstance_0) jm_getInstanceForInput_2 this (JR.get-field f_KEY_NUM5 (JR.get-field f_gameKeyFactory this))))))))
(define (DirectionalAnalogLocationInputProcessor.jnew_1 _inputProcessorArray)
  (JR.clinitChain AnalogLocationInputProcessor%)
  (define this (new DirectionalAnalogLocationInputProcessor% [jclass "DirectionalAnalogLocationInputProcessor"]))
  (DirectionalAnalogLocationInputProcessor.jinit_1 this _inputProcessorArray)
  this)



