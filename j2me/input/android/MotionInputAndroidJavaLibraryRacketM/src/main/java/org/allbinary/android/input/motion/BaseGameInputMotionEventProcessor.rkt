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
(lazy-require ["../../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.rkt" (BasicMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.rkt" (GameMotionGestureListener.jnew_1)])
(lazy-require ["../../../../../org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.rkt" (MotionGestureReceiveInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./MotionEventProcessor.rkt"))

(define BaseGameInputMotionEventProcessor%
  (class MotionEventProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor")
    (field [f_commonStrings JR.null])
    (field [f_gameMotionGestureListener JR.null])
    (define/override (jm_process_1 _motionEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addListener_0)
    (let ([_motionGesturesHandler JR.null])
      (let/ec jreturn
        (set! _motionGesturesHandler (BasicMotionGesturesHandler.jm_getInstance_0))
        (JR.send _motionGesturesHandler jm_addListenerInterface_1 (JR.get-field f_gameMotionGestureListener this)))))))
(define (BaseGameInputMotionEventProcessor.jclassValue) BaseGameInputMotionEventProcessor%)
(JR.registerType "BaseGameInputMotionEventProcessor" BaseGameInputMotionEventProcessor%)

(JR.registerClass! BaseGameInputMotionEventProcessor% MotionEventProcessor% #f)

(define (BaseGameInputMotionEventProcessor.jinit_0 this)
  (MotionEventProcessor.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameMotionGestureListener this (GameMotionGestureListener.jnew_1 (MotionGestureReceiveInterfaceFactory.jm_getInstance_0)))
        (JR.send this jm_addListener_0))))
(define (BaseGameInputMotionEventProcessor.jnew_0)
  (JR.clinitChain MotionEventProcessor%)
  (define this (new BaseGameInputMotionEventProcessor% [jclass "BaseGameInputMotionEventProcessor"]))
  (BaseGameInputMotionEventProcessor.jinit_0 this)
  this)



