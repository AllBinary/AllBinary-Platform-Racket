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
  "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define MotionGestureEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
    (field [f_motionGesture JR.null])
    (field [f_id 0])
    (field [f_previousPoint JR.null])
    (field [f_currentPoint JR.null])
    (field [f_commonLabels JR.null])
    (define/public (jm_getMotionGesture_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionGesture this)))))
    (define/public (jm_setMotionGesture_1 _motionGesture)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionGesture this _motionGesture))))
    (define/public (jm_getPreviousPoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_previousPoint this)))))
    (define/public (jm_setPreviousPoint_1 _previousPoint)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_previousPoint this _previousPoint))))
    (define/public (jm_getCurrentPoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentPoint this)))))
    (define/public (jm_setCurrentPoint_1 _currentPoint)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentPoint this _currentPoint))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_stringUtil JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.get-field f_motionGesture this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CURRENT (JR.get-field f_commonLabels this)))
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.get-field f_currentPoint this)))
        (JR.send _stringBuffer jm_append_1 (MotionGestureEvent.jstatic_PREVIOUS))
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.get-field f_previousPoint this)))
        (JR.send _stringBuffer jm_append_1 (MotionGestureEvent.jstatic_HASHCODE))
        (JR.send _stringBuffer jm_appendint_1 (JR.send (TsUtil.jm_getInstance_0) jm_hashCode_1 this))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))))
(define (MotionGestureEvent.jclassValue) MotionGestureEvent%)
(JR.registerType "MotionGestureEvent" MotionGestureEvent%)

(JR.registerClass! MotionGestureEvent% AllBinaryEventObject% #f)

(define MotionGestureEvent.jcell_PREVIOUS 'jnone)
(define (MotionGestureEvent.jstatic_PREVIOUS)
  (JR.clinitChain AllBinaryEventObject%)
  (when (eq? MotionGestureEvent.jcell_PREVIOUS 'jnone) (set! MotionGestureEvent.jcell_PREVIOUS " Previous: "))
  MotionGestureEvent.jcell_PREVIOUS)
(define (MotionGestureEvent.jsetstatic_PREVIOUS value)
  (JR.clinitChain AllBinaryEventObject%) (set! MotionGestureEvent.jcell_PREVIOUS value))

(define MotionGestureEvent.jcell_HASHCODE 'jnone)
(define (MotionGestureEvent.jstatic_HASHCODE)
  (JR.clinitChain AllBinaryEventObject%)
  (when (eq? MotionGestureEvent.jcell_HASHCODE 'jnone) (set! MotionGestureEvent.jcell_HASHCODE " hashcode: "))
  MotionGestureEvent.jcell_HASHCODE)
(define (MotionGestureEvent.jsetstatic_HASHCODE value)
  (JR.clinitChain AllBinaryEventObject%) (set! MotionGestureEvent.jcell_HASHCODE value))

(define (MotionGestureEvent.jinit_3 this _source _id _motionGesture)
  (AllBinaryEventObject.jinit_1 this _source)
    (set-field! f_motionGesture this (JR.get-field f_NO_MOTION (TouchMotionGestureFactory.jm_getInstance_0)))
    
    (set-field! f_previousPoint this (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))
    (set-field! f_currentPoint this (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))
    (set-field! f_commonLabels this (CommonLabels.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_id this _id)
        (JR.send this jm_setMotionGesture_1 _motionGesture))))
(define (MotionGestureEvent.jnew_3 _source _id _motionGesture)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new MotionGestureEvent% [jclass "MotionGestureEvent"]))
  (MotionGestureEvent.jinit_3 this _source _id _motionGesture)
  this)



