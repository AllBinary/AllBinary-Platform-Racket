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
;; package org.allbinary.animation.caption

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/IndexedAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationEventHandler.rkt" (AnimationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt" (AllBinaryEventObject.jnew_1)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/IndexedAnimation.rkt"))

(define CaptionIndexedAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.caption.CaptionIndexedAnimation")
    (field [f_animationInterface JR.null])
    (field [f_movieIndexedAnimationInterface JR.null])
    (field [f_captionDx 0])
    (field [f_captionDy 0])
    (field [f_dx 0])
    (field [f_dy 0])
    (field [f_time 0])
    (field [f_END_EVENT JR.null])
    (field [f_timeDelayHelper JR.null])
    (field [f_player JR.null])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_nextFrame_0)))
        (when (JR.send this jm_isLastFrame_0)
            (begin
            (JR.send (AnimationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_END_EVENT this)))))))
    (define/override (jm_isLastFrame_0)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_getFrame_0) (JR.i32 (- (JR.send this jm_getSize_0) 1)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_previousFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_previousFrame_0))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_setFrame_1 _index))))
    (define/override (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_getFrame_0)))))
    (define/override (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_getSize_0)))))
    (define/override (jm_setSequence_1 _sequence)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getSequence_0)
    (let ()
      (let/ec jreturn
        (jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics (JR.i32 (+ _x (JR.get-field f_captionDx this))) (JR.i32 (+ _y (JR.get-field f_captionDy this))))
        (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_paintXY_3 _graphics (JR.i32 (+ (JR.i32 (+ _x (JR.get-field f_captionDx this))) (JR.get-field f_dx this))) (JR.i32 (+ (JR.i32 (+ _y (JR.get-field f_captionDy this))) (JR.get-field f_dy this)))))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintThreedXYZ_4 _graphics (JR.i32 (+ _x (JR.get-field f_captionDx this))) (JR.i32 (+ _y (JR.get-field f_captionDy this))) _z)
        (JR.send (JR.get-field f_movieIndexedAnimationInterface this) jm_paintThreedXYZ_4 _graphics (JR.i32 (+ (JR.i32 (+ _x (JR.get-field f_captionDx this))) (JR.get-field f_dx this))) (JR.i32 (+ (JR.i32 (+ _y (JR.get-field f_captionDy this))) (JR.get-field f_dy this))) _z))))))
(define (CaptionIndexedAnimation.jclassValue) CaptionIndexedAnimation%)
(JR.registerType "CaptionIndexedAnimation" CaptionIndexedAnimation%)

(JR.registerClass! CaptionIndexedAnimation% IndexedAnimation% #f)

(define (CaptionIndexedAnimation.jinit_9 this _animationInterface _movieIndexedAnimationInterface _player _captionDx _captionDy _dx _dy _time _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    
    
    
    
    
    
    
    
    
    
    (let ([_timePerFrame JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_animationInterface this _animationInterface)
        (JR.set-field! f_movieIndexedAnimationInterface this _movieIndexedAnimationInterface)
        (JR.set-field! f_captionDx this _captionDx)
        (JR.set-field! f_captionDy this _captionDy)
        (JR.set-field! f_dx this _dx)
        (JR.set-field! f_dy this _dy)
        (JR.set-field! f_time this _time)
        (JR.set-field! f_END_EVENT this (AllBinaryEventObject.jnew_1 this))
        (set! _timePerFrame (JR.idiv (JR.get-field f_time this) (JR.send this jm_getSize_0)))
        (JR.set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 _timePerFrame))
        (JR.set-field! f_player this _player)
        (JR.send (JR.get-field f_player this) jm_start_0))))
(define (CaptionIndexedAnimation.jnew_9 _animationInterface _movieIndexedAnimationInterface _player _captionDx _captionDy _dx _dy _time _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new CaptionIndexedAnimation% [jclass "CaptionIndexedAnimation"]))
  (CaptionIndexedAnimation.jinit_9 this _animationInterface _movieIndexedAnimationInterface _player _captionDx _captionDy _dx _dy _time _animationBehavior)
  this)



