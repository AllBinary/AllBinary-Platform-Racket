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
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageModifierUtil.rkt" (ImageModifierUtil.jm_getInstanceOrCreate_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageRotationUtil.rkt" (ImageRotationUtil.jm_getInstance_0)])
(lazy-require ["../../../../playn/core/PlayN.rkt" (PlayN.jm_getInstance_0)])
(lazy-require ["./AlphaBaseProcessor.rkt" (AlphaBaseProcessor.jm_getInstance_0)])
(lazy-require ["./AlphaProcessor.rkt" (AlphaProcessor.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageBaseRotationAnimation.rkt"))

(define AllBinaryHTMLImageRotationAnimation%
  (class ImageBaseRotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation")
    (field [f_imageRotationUtil JR.null])
    (field [f_imageModifierUtil JR.null])
    (field [f_originalImage JR.null])
    (field [f_twoImages JR.null])
    (field [f_canvasSurfaceArray JR.null])
    (field [f_imageToShow JR.null])
    (field [f_bufferedImageIndex 0])
    (field [f_alphaProcessor JR.null])
    (define/public (jm_getCanvasSurface_1 _image)
    (let ([_htmlImage JR.null][_canvasImage JR.null][_playN JR.null][_htmlGraphics JR.null][_canvas JR.null])
      (let/ec jreturn
        (set! _htmlImage _image)
        (set! _canvasImage (JR.send _htmlImage jm_getImage_0))
        (set! _playN (PlayN.jm_getInstance_0))
        (set! _htmlGraphics (JR.send _playN jm_graphics_0))
        (set! _canvas (JR.send _htmlGraphics jm_get_1 _canvasImage))
        (JR.send _canvas jm_translate_2 (JR.idiv (JR.send (JR.get-field f_originalImage this) jm_getWidth_0) 2) (JR.idiv (JR.send (JR.get-field f_originalImage this) jm_getHeight_0) 2))
        (jreturn _canvas))))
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
    (let ([_canvasSurface JR.null])
      (let/ec jreturn
        (set! _canvasSurface (vector-ref (JR.get-field f_canvasSurfaceArray this) (JR.get-field f_bufferedImageIndex this)))
        (JR.send _canvasSurface jm_save_0)
        (JR.send (JR.get-field f_imageRotationUtil this) jm_rotateImageCanvasSurfaceClear_4 (JR.get-field f_originalImage this) (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)) _canvasSurface (JR.i32 (+ (JR.send (JR.get-field f_angleInfo this) jm_getAngle_0) 90)))
        (JR.send (JR.get-field f_alphaProcessor this) jm_setAlpha_4 (JR.get-field f_imageModifierUtil this) (JR.get-field f_originalImage this) (vector-ref (JR.get-field f_twoImages this) (JR.get-field f_bufferedImageIndex this)) (JR.get-field f_alphaP this))
        (JR.send (JR.get-field f_imageRotationUtil this) jm_drawImage_3 (JR.get-field f_originalImage this) (JR.get-field f_imageToShow this) _canvasSurface)
        (JR.send _canvasSurface jm_restore_0)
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
        (JR.send _graphics jm_drawImage_4 (JR.get-field f_imageToShow this) _x _y (JR.get-field f_anchor this)))))))
(define (AllBinaryHTMLImageRotationAnimation.jclassValue) AllBinaryHTMLImageRotationAnimation%)
(JR.registerType "AllBinaryHTMLImageRotationAnimation" AllBinaryHTMLImageRotationAnimation%)

(JR.registerClass! AllBinaryHTMLImageRotationAnimation% ImageBaseRotationAnimation% #f)

(define (AllBinaryHTMLImageRotationAnimation.jinit_5 this _originalImage _image _angleInfo _totalAngle _animationBehavior)
  (ImageBaseRotationAnimation.jinit_4 this _image _angleInfo _totalAngle _animationBehavior)
    (set-field! f_imageRotationUtil this (ImageRotationUtil.jm_getInstance_0))
    (set-field! f_imageModifierUtil this (ImageModifierUtil.jm_getInstanceOrCreate_0))
    
    (set-field! f_twoImages this (JR.newArray JR.null 2))
    (set-field! f_canvasSurfaceArray this (JR.newArray JR.null 2))
    
    
    (set-field! f_alphaProcessor this (AlphaBaseProcessor.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_originalImage this _originalImage)
        (JR.set-field! f_imageToShow this _image)
        (vector-set! (JR.get-field f_twoImages this) 0 _image)
        (vector-set! (JR.get-field f_twoImages this) 1 (JR.send (ImageCopyUtil.jm_getInstance_0) jm_createImage_1 _image))
        (vector-set! (JR.get-field f_canvasSurfaceArray this) 0 (JR.send this jm_getCanvasSurface_1 (vector-ref (JR.get-field f_twoImages this) 0)))
        (vector-set! (JR.get-field f_canvasSurfaceArray this) 1 (JR.send this jm_getCanvasSurface_1 (vector-ref (JR.get-field f_twoImages this) 1))))))
(define (AllBinaryHTMLImageRotationAnimation.jnew_5 _originalImage _image _angleInfo _totalAngle _animationBehavior)
  (JR.clinitChain ImageBaseRotationAnimation%)
  (define this (new AllBinaryHTMLImageRotationAnimation% [jclass "AllBinaryHTMLImageRotationAnimation"]))
  (AllBinaryHTMLImageRotationAnimation.jinit_5 this _originalImage _image _angleInfo _totalAngle _animationBehavior)
  this)



