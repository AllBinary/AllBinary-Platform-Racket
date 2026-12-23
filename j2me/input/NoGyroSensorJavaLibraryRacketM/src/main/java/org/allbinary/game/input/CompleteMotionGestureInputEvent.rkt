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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"
  "./CompleteMotionGestureInputInterface.rkt")
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))
(provide (all-from-out "./CompleteMotionGestureInputInterface.rkt"))

(define CompleteMotionGestureInputEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.CompleteMotionGestureInputEvent")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_motionGestureInput JR.null])
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setMotionGestureInput_1 _motionGestureInput)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionGestureInput this _motionGestureInput))))
    (define/public (jm_getMotionGestureInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionGestureInput this)))))))
(define (CompleteMotionGestureInputEvent.jclassValue) CompleteMotionGestureInputEvent%)
(JR.registerType "CompleteMotionGestureInputEvent" CompleteMotionGestureInputEvent%)

(JR.registerClass! CompleteMotionGestureInputEvent% AllBinaryEventObject% #f)

(define (CompleteMotionGestureInputEvent.jinit_2 this _name _motionGestureInput)
  (AllBinaryEventObject.jinit_1 this _motionGestureInput)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_name this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_motionGestureInput this (JR.get-field f_NO_MOTION (TouchMotionGestureFactory.jm_getInstance_0)))
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (void)
        (JR.send this jm_setName_1 _name)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "InputToGameKeyEventAction" _e)))])
            (JR.send this jm_setMotionGestureInput_1 _motionGestureInput)))))
(define (CompleteMotionGestureInputEvent.jnew_2 _name _motionGestureInput)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new CompleteMotionGestureInputEvent% [jclass "CompleteMotionGestureInputEvent"]))
  (CompleteMotionGestureInputEvent.jinit_2 this _name _motionGestureInput)
  this)



