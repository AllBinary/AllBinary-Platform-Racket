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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimationInterface.rkt"
  "./ImageArrayAnimation.rkt")
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./ImageArrayAnimation.rkt"))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimationInterface.rkt"))

(define ImageArraySpecialAnimation%
  (class ImageArrayAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ImageArraySpecialAnimation")
    (field [f_timeDelayHelper JR.null])
    (field [f_loopCount 0])
    (field [f_loopCountTotal 0])
    (define/public (jm_getLoopCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_loopCount this)))))
    (define/public (jm_setLastFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_circularIndexUtil this) jm_setIndex_1 (JR.i32 (- (JR.send (JR.get-field f_circularIndexUtil this) jm_getSize_0) 1))))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setFrame_1 (JR.i32 (- (JR.send this jm_getSize_0) 1)))
        (JR.set-field! f_loopCount this 0))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (when (> (JR.send this jm_getFrame_0) 0)
            (begin
            (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0)))
                (begin
                (JR.send this jm_previousFrame_0)
                (when (= (JR.send this jm_getFrame_0) 0)
                    (begin
                    (JR.set-field! f_loopCount this (JR.i32 (+ (JR.get-field f_loopCount this) 1))))))))))))
    (define/public (jm_isComplete_0)
    (let ()
      (let/ec jreturn
        (if (or (< (JR.get-field f_loopCount this) (JR.get-field f_loopCountTotal this)) (not (= (JR.send this jm_getFrame_0) 0)))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (set! _x (JR.i32 (- (JR.send (DisplayInfoSingleton.jm_getInstance_0) jm_getLastHalfWidth_0) (arithmetic-shift (JR.send (JR.send this jm_getImage_1 (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_getWidth_0) (- (bitwise-and 1 31))))))
        (set! _y 5)
        (super jm_paintXY_3 _graphics _x _y))))))
(define (ImageArraySpecialAnimation.jclassValue) ImageArraySpecialAnimation%)
(JR.registerType "ImageArraySpecialAnimation" ImageArraySpecialAnimation%)

(JR.registerClass! ImageArraySpecialAnimation% ImageArrayAnimation% #f)

(define (ImageArraySpecialAnimation.jinit_2 this _imageArray _animationBehavior)
  (ImageArrayAnimation.jinit_2 this _imageArray _animationBehavior)
    (JR.set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 270))
    (JR.set-field! f_loopCount this 0)
    (JR.set-field! f_loopCountTotal this 1)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_reset_0))))
(define (ImageArraySpecialAnimation.jnew_2 _imageArray _animationBehavior)
  (JR.clinitChain ImageArrayAnimation%)
  (define this (new ImageArraySpecialAnimation% [jclass "ImageArraySpecialAnimation"]))
  (ImageArraySpecialAnimation.jinit_2 this _imageArray _animationBehavior)
  this)



