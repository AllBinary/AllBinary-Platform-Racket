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
  "./ImageBaseRotationAnimation.rkt")
(lazy-require ["../../../../android/graphics/Matrix.rkt" (Matrix.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/image/AndroidImageUtil.rkt" (AndroidImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageModifierUtil.rkt" (ImageModifierUtil.jm_getInstanceOrCreate_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageBaseRotationAnimation.rkt"))

(define AllBinaryNoFlickerAndroidImageRotationAnimation%
  (class ImageBaseRotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation")
    (field [f_imageModifierUtil JR.null])
    (field [f_androidImageUtil JR.null])
    (field [f_matrix JR.null])
    (field [f_halfWidth 0])
    (field [f_halfHeight 0])
    (field [f_increment 0])
    (field [f_originalImage JR.null])
    (field [f_twoImages JR.null])
    (field [f_imageToShow JR.null])
    (field [f_bufferedImageIndex 0])
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (or (JR.null? (JR.send this jm_getBasicColorP_0)) (not (= (JR.valueCall (JR.send this jm_getBasicColorP_0) 'jm_intValue_0) (JR.valueCall _basicColor 'jm_intValue_0))))
            (begin
            (JR.send (JR.get-field f_imageModifierUtil this) jm_setColor_4 (JR.get-field f_originalImage this) (JR.get-field f_imageToShow this) 0 _basicColor)
            (set! _changed #t)))
        (super jm_setBasicColorP_1 _basicColor)
        (when _changed
            (begin
            (JR.send (JR.get-field f_matrix this) jm_setRotate_3 (JR.f32 0.0) (JR.f32 (JR.get-field f_halfWidth this)) (JR.f32 (JR.get-field f_halfHeight this)))
            (JR.send this jm_updateImage_0))))))
    (define/override (jm_changeBasicColor_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setBasicColorP_1 _basicColor))))
    (define/override (jm_setAlpha_1 _alpha)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (not (eq? (JR.get-field f_alphaP this) _alpha))
            (begin
            (set! _changed #t)))
        (super jm_setAlpha_1 _alpha)
        (JR.send (JR.get-field f_imageModifierUtil this) jm_setAlpha_4 (JR.get-field f_originalImage this) (JR.get-field f_imageToShow this) 0 (JR.get-field f_alphaP this))
        (when _changed
            (begin
            (JR.send (JR.get-field f_matrix this) jm_setRotate_3 (JR.f32 0.0) (JR.f32 (JR.get-field f_halfWidth this)) (JR.f32 (JR.get-field f_halfHeight this)))
            (JR.send this jm_updateImage_0))))))
    (define/override (jm_nextRotation_0)
    (let ()
      (let/ec jreturn
        (super jm_nextRotation_0)
        (JR.send (JR.get-field f_matrix this) jm_setRotate_3 (JR.f32 (JR.get-field f_increment this)) (JR.f32 (JR.get-field f_halfWidth this)) (JR.f32 (JR.get-field f_halfHeight this)))
        (JR.send this jm_updateImage_0))))
    (define/override (jm_previousRotation_0)
    (let ()
      (let/ec jreturn
        (super jm_previousRotation_0)
        (JR.send (JR.get-field f_matrix this) jm_setRotate_3 (JR.f32 (JR.i32 (- (JR.get-field f_increment this)))) (JR.f32 (JR.get-field f_halfWidth this)) (JR.f32 (JR.get-field f_halfHeight this)))
        (JR.send this jm_updateImage_0))))
    (define/public (jm_updateImage_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_androidImageUtil this) jm_rotate_4 (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)) (JR.get-field f_originalImage this) (JR.get-field f_matrix this) (JR.get-field f_paint (JR.get-field f_imageModifierUtil this)))
        (JR.send this jm_swap_0))))
    (define/override (jm_setFrame_1 _index)
    (let ([_currentFrame JR.null][_newFrame JR.null])
      (let/ec jreturn
        (set! _currentFrame (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0))
        (JR.send (JR.get-field f_circularIndexUtil this) jm_setIndex_1 _index)
        (set! _newFrame (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0))
        (JR.send (JR.get-field f_angleInfo this) jm_adjustAngle_1 _newFrame)
        (JR.send (JR.get-field f_matrix this) jm_setRotate_3 (JR.f32 (* (JR.f32 (JR.i32 (- _newFrame _currentFrame))) (JR.f32 (JR.get-field f_increment this)))) (JR.f32 (JR.get-field f_halfWidth this)) (JR.f32 (JR.get-field f_halfHeight this)))
        (JR.send this jm_updateImage_0))))
    (define/public (jm_swap_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageToShow this (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)))
        (if (= (JR.get-field f_bufferedImageIndex this) 0)
            (begin
            (JR.set-field! f_bufferedImageIndex this 1))
            (begin
            (JR.set-field! f_bufferedImageIndex this 0))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawImage_4 (JR.get-field f_imageToShow this) _x _y (JR.get-field f_anchor this)))))))
(define (AllBinaryNoFlickerAndroidImageRotationAnimation.jclassValue) AllBinaryNoFlickerAndroidImageRotationAnimation%)
(JR.registerType "AllBinaryNoFlickerAndroidImageRotationAnimation" AllBinaryNoFlickerAndroidImageRotationAnimation%)

(JR.registerClass! AllBinaryNoFlickerAndroidImageRotationAnimation% ImageBaseRotationAnimation% #f)

(define (AllBinaryNoFlickerAndroidImageRotationAnimation.jinit_5 this _originalImage _image _angleInfo _totalAngle _animationBehavior)
  (ImageBaseRotationAnimation.jinit_4 this _image _angleInfo _totalAngle _animationBehavior)
    (set-field! f_imageModifierUtil this (ImageModifierUtil.jm_getInstanceOrCreate_0))
    (set-field! f_androidImageUtil this (AndroidImageUtil.jm_getInstance_0))
    (set-field! f_matrix this (Matrix.jnew_0))
    
    
    
    
    (set-field! f_twoImages this (JR.newArray JR.null 2))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_originalImage this _originalImage)
        (JR.set-field! f_halfWidth this (arithmetic-shift (JR.send _image jm_getWidth_0) (- (bitwise-and 1 31))))
        (JR.set-field! f_halfHeight this (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 1 31))))
        (JR.set-field! f_increment this (JR.castIntegral 'SHORT (JR.send (JR.send (JR.get-field f_angleInfo this) jm_getAngleIncrementInfo_0) jm_getAngleIncrement_0)))
        (JR.set-field! f_imageToShow this _image)
        (vector-set! (JR.get-field f_twoImages this) 0 _image)
        (vector-set! (JR.get-field f_twoImages this) 1 (JR.send (ImageCopyUtil.jm_getInstance_0) jm_createImage_1 _image)))))
(define (AllBinaryNoFlickerAndroidImageRotationAnimation.jnew_5 _originalImage _image _angleInfo _totalAngle _animationBehavior)
  (JR.clinitChain ImageBaseRotationAnimation%)
  (define this (new AllBinaryNoFlickerAndroidImageRotationAnimation% [jclass "AllBinaryNoFlickerAndroidImageRotationAnimation"]))
  (AllBinaryNoFlickerAndroidImageRotationAnimation.jinit_5 this _originalImage _image _angleInfo _totalAngle _animationBehavior)
  this)



