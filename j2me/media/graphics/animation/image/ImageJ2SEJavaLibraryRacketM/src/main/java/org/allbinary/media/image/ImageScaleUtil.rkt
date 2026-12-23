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
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Graphics2D.rkt"
  "../../../../java/awt/geom/AffineTransform.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["./ImageJ2SEUtil.rkt" (ImageJ2SEUtil.jm_getInstance_0)])
(lazy-require ["./ImageCreationUtil.rkt" (ImageCreationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageScaleUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageScaleUtil")
    (field [f_imageUtil JR.null])
    (field [f_imageJ2SEUtil JR.null])
    (field [f_imageCreationUtil JR.null])
    (define/public (jm_createImage2_7 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached #t)))))
    (define/public (jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached _mutable)
    (let ([_width JR.null][_height JR.null][_scaleX JR.null][_scaleY JR.null][_image JR.null])
      (let/ec jreturn
        (set! _width (JR.send _originalImage jm_getWidth_0))
        (set! _height (JR.send _originalImage jm_getHeight_0))
        (set! _scaleX (JR.f32 (JR.fdiv _scaleNominatorX _scaleDenominatorX)))
        (set! _scaleY (JR.f32 (JR.fdiv _scaleNominatorY _scaleDenominatorY)))
        (set! _image JR.null)
        (if _cached
            (begin
            (set! _image (JR.send _imageCache jm_get_3 (JR.javaClass this) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 _width) _scaleX))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 _height) _scaleY))))))
            (begin
            (set! _image (JR.send _imageCache jm_get_3 "createImage" (JR.castIntegral 'INT (JR.f32 (* (JR.f32 _width) _scaleX))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 _height) _scaleY)))))))
        (JR.send this jm_scale_5 _originalImage _image _scaleX _scaleY #t)
        (jreturn _image))))
    (define/public (jm_scale2_8 _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn
        (when (or (> (JR.f32 (* _maxScaleX (JR.f32 (JR.send _originalImage jm_getWidth_0)))) (JR.f32 (JR.send (vector-ref _originalImageArray 0) jm_getWidth_0))) (> (JR.f32 (* _maxScaleY (JR.f32 (JR.send _originalImage jm_getHeight_0)))) (JR.f32 (JR.send (vector-ref _originalImageArray 0) jm_getHeight_0))))
            (begin
            (vector-set! _originalImageArray 0 (JR.send (JR.get-field f_imageCreationUtil this) jm_createImage_4 (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0) _maxScaleX _maxScaleY))))
        (JR.send this jm_scale_5 _originalImage (vector-ref _originalImageArray 0) _scaleX _scaleY #f))))
    (define/public (jm_scale_5 _originalImage _newMaxSizeImage _scaleX _scaleY _clear)
    (let ([_bufferedImage JR.null][_newBufferedImage JR.null][_at JR.null][_g JR.null])
      (let/ec jreturn
        (set! _bufferedImage (JR.send (JR.get-field f_imageUtil this) jm_getBufferedImage_1 _originalImage))
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_getBufferedImage_1 _newMaxSizeImage))
        (set! _at (AffineTransform.jm_getScaleInstance_2 _scaleX _scaleY))
        (set! _g (JR.send _newBufferedImage jm_createGraphics_0))
        (when _clear
            (begin
            (JR.send _g jm_setBackground_1 (JR.get-field f_TRANSPARENT_COLOR (JR.get-field f_imageJ2SEUtil this)))
            (JR.send _g jm_clearRect_4 0 0 (JR.send _newBufferedImage jm_getWidth_0) (JR.send _newBufferedImage jm_getHeight_0))))
        (JR.send _g jm_drawRenderedImage_2 _bufferedImage _at)
        (JR.send _g jm_dispose_0))))))
(define (ImageScaleUtil.jclassValue) ImageScaleUtil%)
(JR.registerType "ImageScaleUtil" ImageScaleUtil%)

(define ImageScaleUtil.jcell_instance 'jnone)
(define (ImageScaleUtil.jstatic_instance)
  (when (eq? ImageScaleUtil.jcell_instance 'jnone) (set! ImageScaleUtil.jcell_instance (ImageScaleUtil.jnew_0)))
  ImageScaleUtil.jcell_instance)
(define (ImageScaleUtil.jsetstatic_instance value) (set! ImageScaleUtil.jcell_instance value))

(define (ImageScaleUtil.jinit_0 this)
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
    (set-field! f_imageJ2SEUtil this (ImageJ2SEUtil.jm_getInstance_0))
    (set-field! f_imageCreationUtil this (ImageCreationUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageScaleUtil.jnew_0)
  (define this (new ImageScaleUtil% [jclass "ImageScaleUtil"]))
  (ImageScaleUtil.jinit_0 this)
  this)

(define (ImageScaleUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageScaleUtil.jstatic_instance)))))



