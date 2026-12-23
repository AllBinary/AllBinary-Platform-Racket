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
;; package org.allbinary.android.input.motion

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./MotionEventProcessor.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/motion/action/SingleKeyPressGameKeyFromMotionGestureEventListener.rkt" (SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0)])
(lazy-require ["../../../../../org/allbinary/input/motion/trackball/action/DownTrackballInputToGameKeyEventAction.rkt" (DownTrackballInputToGameKeyEventAction.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/input/motion/trackball/action/LeftTrackballInputToGameKeyEventAction.rkt" (LeftTrackballInputToGameKeyEventAction.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/input/motion/trackball/action/RightTrackballInputToGameKeyEventAction.rkt" (RightTrackballInputToGameKeyEventAction.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/input/motion/trackball/action/UpTrackballInputToGameKeyEventAction.rkt" (UpTrackballInputToGameKeyEventAction.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./MotionEventProcessor.rkt"))

(define TrackballGameInputMotionEventProcessor%
  (class MotionEventProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.TrackballGameInputMotionEventProcessor")
    (field [f_logUtil JR.null])
    (field [f_listener JR.null])
    (field [f_commonStrings JR.null])
    (define/override (jm_process_1 _motionEvent)
    (let ([_x JR.null][_y JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (set! _x (JR.send _motionEvent jm_getX_0))
            (set! _y (JR.send _motionEvent jm_getY_0))
            (if (< _x 0.0)
                (begin
                (JR.send (JR.get-field f_listener this) jm_onCompleteMotionGestureInputEvent_1 (LeftTrackballInputToGameKeyEventAction.jm_getInstance_0)))
                (when (> _x 0.0)
                (begin
                (JR.send (JR.get-field f_listener this) jm_onCompleteMotionGestureInputEvent_1 (RightTrackballInputToGameKeyEventAction.jm_getInstance_0)))))
            (if (< _y 0.0)
                (begin
                (JR.send (JR.get-field f_listener this) jm_onCompleteMotionGestureInputEvent_1 (UpTrackballInputToGameKeyEventAction.jm_getInstance_0)))
                (when (> _y 0.0)
                (begin
                (JR.send (JR.get-field f_listener this) jm_onCompleteMotionGestureInputEvent_1 (DownTrackballInputToGameKeyEventAction.jm_getInstance_0)))))))))))
(define (TrackballGameInputMotionEventProcessor.jclassValue) TrackballGameInputMotionEventProcessor%)
(JR.registerType "TrackballGameInputMotionEventProcessor" TrackballGameInputMotionEventProcessor%)

(JR.registerClass! TrackballGameInputMotionEventProcessor% MotionEventProcessor% #f)

(define TrackballGameInputMotionEventProcessor.jcell_PROCESSOR 'jnone)
(define (TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR)
  (JR.clinitChain MotionEventProcessor%)
  (when (eq? TrackballGameInputMotionEventProcessor.jcell_PROCESSOR 'jnone) (set! TrackballGameInputMotionEventProcessor.jcell_PROCESSOR (TrackballGameInputMotionEventProcessor.jnew_0)))
  TrackballGameInputMotionEventProcessor.jcell_PROCESSOR)
(define (TrackballGameInputMotionEventProcessor.jsetstatic_PROCESSOR value)
  (JR.clinitChain MotionEventProcessor%) (set! TrackballGameInputMotionEventProcessor.jcell_PROCESSOR value))

(define (TrackballGameInputMotionEventProcessor.jinit_0 this)
  (MotionEventProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_listener this (SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TrackballGameInputMotionEventProcessor.jnew_0)
  (JR.clinitChain MotionEventProcessor%)
  (define this (new TrackballGameInputMotionEventProcessor% [jclass "TrackballGameInputMotionEventProcessor"]))
  (TrackballGameInputMotionEventProcessor.jinit_0 this)
  this)

(define (TrackballGameInputMotionEventProcessor.jm_getInstance_0)
  (JR.clinitChain MotionEventProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR)))))



