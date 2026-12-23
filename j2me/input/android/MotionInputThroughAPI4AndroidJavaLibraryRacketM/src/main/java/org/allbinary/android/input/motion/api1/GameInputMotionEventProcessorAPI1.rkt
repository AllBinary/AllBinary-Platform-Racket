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
;; package org.allbinary.android.input.motion.api1

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor.rkt")
(lazy-require ["../../../../../../android/view/MotionEvent.rkt" (MotionEvent.jstatic_ACTION_DOWN MotionEvent.jstatic_ACTION_UP MotionEvent.jstatic_ACTION_CANCEL MotionEvent.jstatic_ACTION_MOVE)])
(lazy-require ["../../../../../../org/allbinary/input/motion/AllMotionRecognizer.rkt" (AllMotionRecognizer.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor.rkt"))

(define GameInputMotionEventProcessorAPI1%
  (class BaseGameInputMotionEventProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1")
    (field [f_logUtil JR.null])
    (field [f_motionRecognizer JR.null])
    (define/override (jm_process_1 _motionEvent)
    (let ([_x JR.null][_y JR.null][_action JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (set! _x (JR.castIntegral 'INT (JR.send _motionEvent jm_getX_0)))
            (set! _y (JR.castIntegral 'INT (JR.send _motionEvent jm_getY_0)))
            (set! _action (JR.send _motionEvent jm_getAction_0))
            (if (= _action (MotionEvent.jstatic_ACTION_DOWN))
                (begin
                (JR.send (JR.get-field f_motionRecognizer this) jm_processStartMotionEvent_4 _x _y (JR.send _motionEvent jm_getDeviceId_0) 0))
                (if (or (= _action (MotionEvent.jstatic_ACTION_UP)) (= _action (MotionEvent.jstatic_ACTION_CANCEL)))
                (begin
                (JR.send (JR.get-field f_motionRecognizer this) jm_processEndMotionEvent_4 _x _y (JR.send _motionEvent jm_getDeviceId_0) 0))
                (when (= _action (MotionEvent.jstatic_ACTION_MOVE))
                (begin
                (JR.send (JR.get-field f_motionRecognizer this) jm_processDraggedMotionEvent_4 _x _y (JR.send _motionEvent jm_getDeviceId_0) 0)))))))))))
(define (GameInputMotionEventProcessorAPI1.jclassValue) GameInputMotionEventProcessorAPI1%)
(JR.registerType "GameInputMotionEventProcessorAPI1" GameInputMotionEventProcessorAPI1%)

(JR.registerClass! GameInputMotionEventProcessorAPI1% BaseGameInputMotionEventProcessor% #f)

(define GameInputMotionEventProcessorAPI1.jcell_instance 'jnone)
(define (GameInputMotionEventProcessorAPI1.jstatic_instance)
  (JR.clinitChain BaseGameInputMotionEventProcessor%)
  (when (eq? GameInputMotionEventProcessorAPI1.jcell_instance 'jnone) (set! GameInputMotionEventProcessorAPI1.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GameInputMotionEventProcessorAPI1.jcell_instance)
(define (GameInputMotionEventProcessorAPI1.jsetstatic_instance value)
  (JR.clinitChain BaseGameInputMotionEventProcessor%) (set! GameInputMotionEventProcessorAPI1.jcell_instance value))

(define (GameInputMotionEventProcessorAPI1.jinit_0 this)
  (BaseGameInputMotionEventProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_motionRecognizer this (AllMotionRecognizer.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (GameInputMotionEventProcessorAPI1.jnew_0)
  (JR.clinitChain BaseGameInputMotionEventProcessor%)
  (define this (new GameInputMotionEventProcessorAPI1% [jclass "GameInputMotionEventProcessorAPI1"]))
  (GameInputMotionEventProcessorAPI1.jinit_0 this)
  this)

(define (GameInputMotionEventProcessorAPI1.jm_getInstance_0)
  (JR.clinitChain BaseGameInputMotionEventProcessor%)
    (let ()
      (let/ec jreturn
        (when (eq? (GameInputMotionEventProcessorAPI1.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GameInputMotionEventProcessorAPI1.jcell_instance (GameInputMotionEventProcessorAPI1.jnew_0))))
        (jreturn (GameInputMotionEventProcessorAPI1.jstatic_instance)))))



