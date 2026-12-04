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
  "./ImageArrayBaseRotationAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ImageArrayBaseRotationAnimation.rkt"))

(define ImageArrayRotationAnimation%
  (class ImageArrayBaseRotationAnimation%
    (super-new)
    (field [f_expectedTotalFrames 0])
    (define/public (jm_initImageArray_3 _imageArray _angleInfo _totalAngle)
    (let ()
      (let/ec jreturn
        (set-field! f_expectedTotalFrames this (JR.idiv _totalAngle (JR.className (JR.className (get-field f_angleInfo this)))))
        (JR.className (get-field f_angleInfo this))
        (when (not (= (get-field f_expectedTotalFrames this) (send this jm_getSize_0)))
            (begin
            (raise (JR.newException "Exception" "Wrong Number of Frames")))))))
    (define/override (jm_setImageArray_1 _imageArray)
    (let ()
      (let/ec jreturn
        (super jm_setImageArray_1 _imageArray)
        (JR.className (get-field f_angleInfo this)))))))
(define (ImageArrayRotationAnimation.jclassValue) ImageArrayRotationAnimation%)

(JR.registerClass! ImageArrayRotationAnimation% ImageArrayBaseRotationAnimation% #f)

(define (ImageArrayRotationAnimation.jinit_4 this _imageArray _angleInfo _totalAngle _animationBehavior)
  (ImageArrayBaseRotationAnimation.jinit_3 this _imageArray _angleInfo _animationBehavior)
    
    (let ()
      (let/ec jreturn
        (void)
        (send this jm_initImageArray_3 _imageArray _angleInfo _totalAngle))))
(define (ImageArrayRotationAnimation.jnew_4 _imageArray _angleInfo _totalAngle _animationBehavior)
  (JR.clinitChain ImageArrayBaseRotationAnimation%)
  (define this (new ImageArrayRotationAnimation% [jclass "ImageArrayRotationAnimation"]))
  (ImageArrayRotationAnimation.jinit_4 this _imageArray _angleInfo _totalAngle _animationBehavior)
  this)

(define (ImageArrayRotationAnimation.jm_createAnimation_2 _anyType _animationBehavior)
  (JR.clinitChain ImageArrayBaseRotationAnimation%)
    (let ([_imageRotationAnimationInfo JR.null])
      (let/ec jreturn
        (set! _imageRotationAnimationInfo _anyType)
        (jreturn (ImageArrayRotationAnimation.jnew_4 (send _imageRotationAnimationInfo jm_getImageArray_0) (send _imageRotationAnimationInfo jm_getAngleInfoP_0) (send _imageRotationAnimationInfo jm_getTotalAngle_0) _animationBehavior)))))



