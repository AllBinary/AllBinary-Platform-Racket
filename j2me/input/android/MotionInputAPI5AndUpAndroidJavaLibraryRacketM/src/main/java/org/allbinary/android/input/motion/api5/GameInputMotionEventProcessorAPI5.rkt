#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2009 AllBinary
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
;; package org.allbinary.android.input.motion.api5

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor.rkt")
(lazy-require ["../../../../../../android/view/MotionEvent.rkt" (MotionEvent.jstatic_ACTION_DOWN MotionEvent.jstatic_ACTION_UP MotionEvent.jstatic_ACTION_CANCEL MotionEvent.jstatic_ACTION_MOVE)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/AllMotionRecognizer.rkt" (AllMotionRecognizer.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./GameInputMotionInfoAPI5.rkt" (GameInputMotionInfoAPI5.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor.rkt"))

(define GameInputMotionEventProcessorAPI5%
  (class BaseGameInputMotionEventProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5")
    (field [f_logUtil JR.null])
    (field [f_displayInfo JR.null])
    (field [f_motionRecognizerArray JR.null])
    (field [f_TOTAL_MINUS_ONE 0])
    (define/public (jm_isValid_1 _pointerId)
    (let ([_message JR.null])
      (let/ec jreturn
        (if (> _pointerId (JR.get-field f_TOTAL_MINUS_ONE this))
            (begin
            (set! _message "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ")
            (ForcedLogUtil.jm_log_2 (JR.concat _message (JR.str _pointerId)) this)
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/override (jm_process_1 _motionEvent)
    (let ([_action JR.null][_total JR.null][_message JR.null][_totalMinusOne JR.null][_pointerId JR.null][_scalableListener JR.null][_x JR.null][_y JR.null][_pointerIndex JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (set! _action (JR.send _motionEvent jm_getAction_0))
            (set! _total (JR.length (JR.get-field f_motionRecognizerArray this)))
            (if (> _total (JR.send _motionEvent jm_getPointerCount_0))
                (begin
                (set! _total (JR.send _motionEvent jm_getPointerCount_0)))
                (begin
                (set! _message "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ")
                (ForcedLogUtil.jm_log_2 (JR.concat _message (JR.str (JR.send _motionEvent jm_getPointerCount_0))) this)))
            (set! _totalMinusOne (JR.i32 (- _total 1)))
            (if (= _action (MotionEvent.jstatic_ACTION_DOWN))
                (begin
                (begin
                    (set! _pointerIndex _totalMinusOne)
                    (let/ec jbreak (let jloop () (when (>= _pointerIndex 0)
                        (let/ec jcontinue
                    (set! _pointerId (JR.send _motionEvent jm_getPointerId_1 _pointerIndex))
                    (when (JR.send this jm_isValid_1 _pointerId)
                        (begin
                        (set! _scalableListener (JR.send (JR.get-field f_displayInfo this) jm_getScalableListener_0))
                        (set! _x (JR.castIntegral 'INT (JR.fdiv (JR.i32 (- (JR.send _motionEvent jm_getX_1 _pointerIndex) (JR.send (JR.get-field f_displayInfo this) jm_getLeft_0))) (JR.send _scalableListener jm_getRatio_1 (JR.send (JR.get-field f_displayInfo this) jm_getRatio_0)))))
                        (set! _y (JR.castIntegral 'INT (JR.fdiv (JR.i32 (- (JR.send _motionEvent jm_getY_1 _pointerIndex) (JR.send (JR.get-field f_displayInfo this) jm_getTop_0))) (JR.send _scalableListener jm_getRatio_1 (JR.send (JR.get-field f_displayInfo this) jm_getRatio_0)))))
                        (JR.send (vector-ref (JR.get-field f_motionRecognizerArray this) _pointerId) jm_processStartMotionEvent_4 _x _y (JR.send _motionEvent jm_getDeviceId_0) 0))))
                        (set! _pointerIndex (JR.i32 (- _pointerIndex 1))) (jloop))))))
                (if (or (= _action (MotionEvent.jstatic_ACTION_UP)) (= _action (MotionEvent.jstatic_ACTION_CANCEL)))
                (begin
                (begin
                    (set! _pointerIndex _totalMinusOne)
                    (let/ec jbreak (let jloop () (when (>= _pointerIndex 0)
                        (let/ec jcontinue
                    (set! _pointerId (JR.send _motionEvent jm_getPointerId_1 _pointerIndex))
                    (when (JR.send this jm_isValid_1 _pointerId)
                        (begin
                        (set! _scalableListener (JR.send (JR.get-field f_displayInfo this) jm_getScalableListener_0))
                        (set! _x (JR.castIntegral 'INT (JR.fdiv (JR.i32 (- (JR.send _motionEvent jm_getX_1 _pointerIndex) (JR.send (JR.get-field f_displayInfo this) jm_getLeft_0))) (JR.send _scalableListener jm_getRatio_1 (JR.send (JR.get-field f_displayInfo this) jm_getRatio_0)))))
                        (set! _y (JR.castIntegral 'INT (JR.fdiv (JR.i32 (- (JR.send _motionEvent jm_getY_1 _pointerIndex) (JR.send (JR.get-field f_displayInfo this) jm_getTop_0))) (JR.send _scalableListener jm_getRatio_1 (JR.send (JR.get-field f_displayInfo this) jm_getRatio_0)))))
                        (JR.send (vector-ref (JR.get-field f_motionRecognizerArray this) _pointerId) jm_processEndMotionEvent_4 _x _y (JR.send _motionEvent jm_getDeviceId_0) 0))))
                        (set! _pointerIndex (JR.i32 (- _pointerIndex 1))) (jloop))))))
                (when (= _action (MotionEvent.jstatic_ACTION_MOVE))
                (begin
                (begin
                    (set! _pointerIndex _totalMinusOne)
                    (let/ec jbreak (let jloop () (when (>= _pointerIndex 0)
                        (let/ec jcontinue
                    (set! _pointerId (JR.send _motionEvent jm_getPointerId_1 _pointerIndex))
                    (when (JR.send this jm_isValid_1 _pointerId)
                        (begin
                        (set! _scalableListener (JR.send (JR.get-field f_displayInfo this) jm_getScalableListener_0))
                        (set! _x (JR.castIntegral 'INT (JR.fdiv (JR.i32 (- (JR.send _motionEvent jm_getX_1 _pointerIndex) (JR.send (JR.get-field f_displayInfo this) jm_getLeft_0))) (JR.send _scalableListener jm_getRatio_1 (JR.send (JR.get-field f_displayInfo this) jm_getRatio_0)))))
                        (set! _y (JR.castIntegral 'INT (JR.fdiv (JR.i32 (- (JR.send _motionEvent jm_getY_1 _pointerIndex) (JR.send (JR.get-field f_displayInfo this) jm_getTop_0))) (JR.send _scalableListener jm_getRatio_1 (JR.send (JR.get-field f_displayInfo this) jm_getRatio_0)))))
                        (JR.send (vector-ref (JR.get-field f_motionRecognizerArray this) _pointerId) jm_processDraggedMotionEvent_4 _x _y (JR.send _motionEvent jm_getDeviceId_0) 0))))
                        (set! _pointerIndex (JR.i32 (- _pointerIndex 1))) (jloop)))))))))))))))
(define (GameInputMotionEventProcessorAPI5.jclassValue) GameInputMotionEventProcessorAPI5%)
(JR.registerType "GameInputMotionEventProcessorAPI5" GameInputMotionEventProcessorAPI5%)

(JR.registerClass! GameInputMotionEventProcessorAPI5% BaseGameInputMotionEventProcessor% #f)

(define GameInputMotionEventProcessorAPI5.jcell_instance 'jnone)
(define (GameInputMotionEventProcessorAPI5.jstatic_instance)
  (JR.clinitChain BaseGameInputMotionEventProcessor%)
  (when (eq? GameInputMotionEventProcessorAPI5.jcell_instance 'jnone) (set! GameInputMotionEventProcessorAPI5.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GameInputMotionEventProcessorAPI5.jcell_instance)
(define (GameInputMotionEventProcessorAPI5.jsetstatic_instance value)
  (JR.clinitChain BaseGameInputMotionEventProcessor%) (set! GameInputMotionEventProcessorAPI5.jcell_instance value))

(define (GameInputMotionEventProcessorAPI5.jinit_0 this)
  (BaseGameInputMotionEventProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_displayInfo this (DisplayInfoSingleton.jm_getInstance_0))
    
    
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.get-field f_MAX_POINTERS (GameInputMotionInfoAPI5.jm_getInstance_0)))
        (JR.set-field! f_motionRecognizerArray this (JR.newArray JR.null _size))
        (JR.set-field! f_TOTAL_MINUS_ONE this _size)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_motionRecognizerArray this) _index (AllMotionRecognizer.jnew_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GameInputMotionEventProcessorAPI5.jnew_0)
  (JR.clinitChain BaseGameInputMotionEventProcessor%)
  (define this (new GameInputMotionEventProcessorAPI5% [jclass "GameInputMotionEventProcessorAPI5"]))
  (GameInputMotionEventProcessorAPI5.jinit_0 this)
  this)

(define (GameInputMotionEventProcessorAPI5.jm_getInstance_0)
  (JR.clinitChain BaseGameInputMotionEventProcessor%)
    (let ()
      (let/ec jreturn
        (when (eq? (GameInputMotionEventProcessorAPI5.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GameInputMotionEventProcessorAPI5.jcell_instance (GameInputMotionEventProcessorAPI5.jnew_0))))
        (jreturn (GameInputMotionEventProcessorAPI5.jstatic_instance)))))



