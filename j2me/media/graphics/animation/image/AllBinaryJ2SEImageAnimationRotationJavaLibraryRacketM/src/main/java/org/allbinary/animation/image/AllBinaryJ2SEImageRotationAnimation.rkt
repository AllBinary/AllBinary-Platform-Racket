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
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../org/allbinary/DisposalUtil.rkt" (DisposalUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageModifierUtil.rkt" (ImageModifierUtil.jm_getInstanceOrCreate_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageRotationUtil.rkt" (ImageRotationUtil.jm_getInstance_0)])
(lazy-require ["./ModifierBaseProcessor.rkt" (ModifierBaseProcessor.jm_getInstance_0)])
(lazy-require ["./ScaleProcessor.rkt" (ScaleProcessor.jm_getInstance_0)])
(lazy-require ["./SetColorProcessor.rkt" (SetColorProcessor.jm_getInstance_0)])
(lazy-require ["./ChangeColorProcessor.rkt" (ChangeColorProcessor.jm_getInstance_0)])
(lazy-require ["./AlphaProcessor.rkt" (AlphaProcessor.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageBaseRotationAnimation.rkt"))

(define AllBinaryJ2SEImageRotationAnimation%
  (class ImageBaseRotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation")
    (field [f_imageRotationUtil JR.null])
    (field [f_imageModifierUtil JR.null])
    (field [f_realOriginalImage JR.null])
    (field [f_originalImageArray JR.null])
    (field [f_twoImages JR.null])
    (field [f_imageToShow JR.null])
    (field [f_bufferedImageIndex 0])
    (field [f_lastScaleX 0.0])
    (field [f_lastScaleY 0.0])
    (field [f_scaleX 0.0])
    (field [f_scaleY 0.0])
    (field [f_maxScaleX 0.0])
    (field [f_maxScaleY 0.0])
    (field [f_alphaProcessor JR.null])
    (field [f_setColorProcessor JR.null])
    (field [f_changeColorProcessor JR.null])
    (field [f_scaleProcessor JR.null])
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (or (JR.null? (JR.send this jm_getBasicColorP_0)) (not (= (JR.valueCall (JR.send this jm_getBasicColorP_0) 'jm_intValue_0) (JR.valueCall _basicColor 'jm_intValue_0))))
            (begin
            (set! _changed #t)))
        (super jm_setBasicColorP_1 _basicColor)
        (when _changed
            (begin
            (JR.set-field! f_setColorProcessor this (SetColorProcessor.jm_getInstance_0))
            (JR.send this jm_updateImage_0))))))
    (define/override (jm_changeBasicColor_1 _basicColor)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (or (JR.null? (JR.send this jm_getChangeBasicColor_0)) (not (= (JR.valueCall (JR.send this jm_getChangeBasicColor_0) 'jm_intValue_0) (JR.valueCall _basicColor 'jm_intValue_0))))
            (begin
            (set! _changed #t)))
        (super jm_changeBasicColor_1 _basicColor)
        (when _changed
            (begin
            (JR.set-field! f_changeColorProcessor this (ChangeColorProcessor.jm_getInstance_0))
            (JR.send this jm_updateImage_0))))))
    (define/override (jm_setAlpha_1 _alpha)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (not (eq? (JR.get-field f_alphaP this) _alpha))
            (begin
            (set! _changed #t)))
        (super jm_setAlpha_1 _alpha)
        (when _changed
            (begin
            (JR.set-field! f_alphaProcessor this (AlphaProcessor.jm_getInstance_0))
            (JR.send this jm_updateImage_0))))))
    (define/override (jm_setScale_2 _scaleX _scaleY)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scaleX this _scaleX)
        (JR.set-field! f_scaleY this _scaleY)
        (when (or (not (= (JR.get-field f_scaleX this) (JR.get-field f_lastScaleX this))) (not (= (JR.get-field f_scaleY this) (JR.get-field f_lastScaleY this))))
            (begin
            (JR.send (JR.get-field f_scaleProcessor this) jm_update_8 (JR.get-field f_realOriginalImage this) (JR.get-field f_originalImageArray this) (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this) (JR.get-field f_scaleX this) (JR.get-field f_scaleY this) (JR.get-field f_maxScaleX this) (JR.get-field f_maxScaleY this))
            (JR.send this jm_updateImage_0)))
        (JR.set-field! f_lastScaleX this (JR.get-field f_scaleX this))
        (JR.set-field! f_lastScaleY this (JR.get-field f_scaleY this)))))
    (define/override (jm_setMaxScale_2 _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxScaleX this _maxScaleX)
        (JR.set-field! f_maxScaleY this _maxScaleY)
        (JR.send (JR.get-field f_scaleProcessor this) jm_update_8 (JR.get-field f_realOriginalImage this) (JR.get-field f_originalImageArray this) (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this) (JR.get-field f_scaleX this) (JR.get-field f_scaleY this) (JR.get-field f_maxScaleX this) (JR.get-field f_maxScaleY this))
        (JR.send this jm_updateImage_0))))
    (define/override (jm_nextRotation_0)
    (let ()
      (let/ec jreturn
        (super jm_nextRotation_0)
        (JR.send this jm_updateImage_0))))
    (define/override (jm_previousRotation_0)
    (let ()
      (let/ec jreturn
        (super jm_previousRotation_0)
        (JR.send this jm_updateImage_0))))
    (define/public (jm_updateImage_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_imageRotationUtil this) jm_rotateImage_3 (vector-ref (JR.get-field f_originalImageArray this) 0) (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)) (JR.i32 (+ (JR.send (JR.get-field f_angleInfo this) jm_getAngle_0) 90)))
        (JR.send (JR.get-field f_alphaProcessor this) jm_updateAlpha_5 (JR.get-field f_imageModifierUtil this) (NullImage.jstatic_NULL_IMAGE) (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)) 0 (JR.get-field f_alphaP this))
        (JR.send (JR.get-field f_setColorProcessor this) jm_updateColor_5 (JR.get-field f_imageModifierUtil this) (NullImage.jstatic_NULL_IMAGE) (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)) 0 (JR.get-field f_basicColor this))
        (JR.send (JR.get-field f_changeColorProcessor this) jm_updateColor_5 (JR.get-field f_imageModifierUtil this) (NullImage.jstatic_NULL_IMAGE) (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)) 0 (JR.get-field f_changeBasicColorP this))
        (JR.send this jm_swap_0))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (super jm_setFrame_1 _index)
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
        (JR.send _graphics jm_drawImage_4 (JR.get-field f_imageToShow this) _x _y (JR.get-field f_anchor this)))))
    (define/override (jm_close_0)
    (let ([_disposalUtil JR.null][_size2 JR.null][_index JR.null][_size JR.null])
      (let/ec jreturn
        (super jm_close_0)
        (set! _disposalUtil (DisposalUtil.jm_getInstance_0))
        (set! _size2 (JR.length (JR.get-field f_twoImages this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (JR.send _disposalUtil jm_disposeImage_1 (vector-ref (JR.get-field f_twoImages this) _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size (JR.length (JR.get-field f_originalImageArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _disposalUtil jm_disposeImage_1 (vector-ref (JR.get-field f_originalImageArray this) _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _disposalUtil jm_disposeImage_1 (JR.get-field f_realOriginalImage this))
        (JR.send _disposalUtil jm_disposeImage_1 (JR.get-field f_imageToShow this)))))
    (define/override (jm_finalize_0)
    (let ([_disposalUtil JR.null][_size2 JR.null][_index JR.null][_size JR.null])
      (let/ec jreturn
        (super jm_finalize_0)
        (set! _disposalUtil (DisposalUtil.jm_getInstance_0))
        (set! _size2 (JR.length (JR.get-field f_twoImages this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (JR.send _disposalUtil jm_disposeImage_1 (vector-ref (JR.get-field f_twoImages this) _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size (JR.length (JR.get-field f_originalImageArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _disposalUtil jm_disposeImage_1 (vector-ref (JR.get-field f_originalImageArray this) _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _disposalUtil jm_disposeImage_1 (JR.get-field f_realOriginalImage this))
        (JR.send _disposalUtil jm_disposeImage_1 (JR.get-field f_imageToShow this)))))))
(define (AllBinaryJ2SEImageRotationAnimation.jclassValue) AllBinaryJ2SEImageRotationAnimation%)
(JR.registerType "AllBinaryJ2SEImageRotationAnimation" AllBinaryJ2SEImageRotationAnimation%)

(JR.registerClass! AllBinaryJ2SEImageRotationAnimation% ImageBaseRotationAnimation% #f)

(define (AllBinaryJ2SEImageRotationAnimation.jinit_5 this _originalImage _image _angleInfo _totalAngle _animationBehavior)
  (ImageBaseRotationAnimation.jinit_4 this _image _angleInfo _totalAngle _animationBehavior)
    (set-field! f_imageRotationUtil this (ImageRotationUtil.jm_getInstance_0))
    (set-field! f_imageModifierUtil this (ImageModifierUtil.jm_getInstanceOrCreate_0))
    
    (set-field! f_originalImageArray this (JR.newArray JR.null 1))
    (set-field! f_twoImages this (JR.newArray JR.null 2))
    
    
    (set-field! f_lastScaleX this (JR.f32 1.0))
    (set-field! f_lastScaleY this (JR.f32 1.0))
    (set-field! f_scaleX this (JR.f32 1.0))
    (set-field! f_scaleY this (JR.f32 1.0))
    
    
    (set-field! f_alphaProcessor this (ModifierBaseProcessor.jm_getInstance_0))
    (set-field! f_setColorProcessor this (ModifierBaseProcessor.jm_getInstance_0))
    (set-field! f_changeColorProcessor this (ModifierBaseProcessor.jm_getInstance_0))
    (set-field! f_scaleProcessor this (ScaleProcessor.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_realOriginalImage this _originalImage)
        (vector-set! (JR.get-field f_originalImageArray this) 0 _originalImage)
        (JR.set-field! f_imageToShow this _image)
        (vector-set! (JR.get-field f_twoImages this) 0 _image)
        (vector-set! (JR.get-field f_twoImages this) 1 (JR.send (ImageCopyUtil.jm_getInstance_0) jm_createImageForRotation_1 _image)))))
(define (AllBinaryJ2SEImageRotationAnimation.jnew_5 _originalImage _image _angleInfo _totalAngle _animationBehavior)
  (JR.clinitChain ImageBaseRotationAnimation%)
  (define this (new AllBinaryJ2SEImageRotationAnimation% [jclass "AllBinaryJ2SEImageRotationAnimation"]))
  (AllBinaryJ2SEImageRotationAnimation.jinit_5 this _originalImage _image _angleInfo _totalAngle _animationBehavior)
  this)



