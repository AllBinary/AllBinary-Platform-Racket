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
;; package org.allbinary.input.motion.gesture.observer

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObjectFactoryInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["./MotionGestureEvent.rkt" (MotionGestureEvent.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObjectFactoryInterface.rkt"))

(define MotionEventFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gesture.observer.MotionEventFactory")
    (field [f_source JR.null])
    (field [f_id 0])
    (define/public (jm_getInstance_0)
    (let ([_inputFactory JR.null][_input JR.null])
      (let/ec jreturn
        (set! _inputFactory (InputFactory.jm_getInstance_0))
        (set! _input (JR.send _inputFactory jm_getInstanceById_1 (let ([jvalue (MotionEventFactory.jstatic_index)]) (set! MotionEventFactory.jcell_index (JR.i32 (+ (MotionEventFactory.jstatic_index) 1))) jvalue)))
        (if (eq? _input (JR.get-field f_NO_INPUT _inputFactory))
            (begin
            (jreturn (MotionGestureEvent.jnew_3 (JR.get-field f_source this) (JR.get-field f_id this) (JR.get-field f_NO_MOTION (TouchMotionGestureFactory.jm_getInstance_0)))))
            (begin
            (jreturn (MotionGestureEvent.jnew_3 (JR.get-field f_source this) (JR.get-field f_id this) _input)))))))))
(define (MotionEventFactory.jclassValue) MotionEventFactory%)
(JR.registerType "MotionEventFactory" MotionEventFactory%)

(define MotionEventFactory.jcell_index 'jnone)
(define (MotionEventFactory.jstatic_index)
  (when (eq? MotionEventFactory.jcell_index 'jnone) (set! MotionEventFactory.jcell_index 0))
  MotionEventFactory.jcell_index)
(define (MotionEventFactory.jsetstatic_index value) (set! MotionEventFactory.jcell_index value))

(define (MotionEventFactory.jinit_2 this _source _id)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_source this _source)
        (JR.set-field! f_id this _id)
        (set! MotionEventFactory.jcell_index (JR.send (JR.get-field f_LAST_MOTION (TouchMotionGestureFactory.jm_getInstance_0)) jm_getId_0)))))
(define (MotionEventFactory.jnew_2 _source _id)
  (define this (new MotionEventFactory% [jclass "MotionEventFactory"]))
  (MotionEventFactory.jinit_2 this _source _id)
  this)



