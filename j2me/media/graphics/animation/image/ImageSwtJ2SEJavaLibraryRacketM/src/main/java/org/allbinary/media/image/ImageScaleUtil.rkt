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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageScaleUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageScaleUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_imageCopyUtil JR.null])
    (field [f_gameFeatureFactory JR.null])
    (field [f_features JR.null])
    (field [f_NO_COPY JR.null])
    (define/public (jm_createImage2_7 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached #t)))))
    (define/public (jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached _mutable)
    (let ([_width JR.null][_height JR.null][_scaleX JR.null][_scaleY JR.null][_scaledImage JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION (JR.get-field f_gameFeatureFactory this))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_COPY this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (jreturn _originalImage)))
        (set! _width (JR.send _originalImage jm_getWidth_0))
        (set! _height (JR.send _originalImage jm_getHeight_0))
        (set! _scaleX (JR.f32 (JR.fdiv _scaleNominatorX _scaleDenominatorX)))
        (set! _scaleY (JR.f32 (JR.fdiv _scaleNominatorY _scaleDenominatorY)))
        (set! _scaledImage (JR.send (JR.get-field f_imageCopyUtil this) jm_createImageWH_4 _originalImage (JR.castIntegral 'INT (JR.f32 (* _scaleX (JR.f32 _width)))) (JR.castIntegral 'INT (JR.f32 (* _scaleY (JR.f32 _height)))) _mutable))
        (jreturn _scaledImage))))
    (define/public (jm_scale2_8 _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn
        (JR.send this jm_scale_9 _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY #t))))
    (define/public (jm_scale_9 _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY _mutable)
    (let ([_width JR.null][_height JR.null][_scaledImage JR.null])
      (let/ec jreturn
        (set! _width (JR.send _originalImage jm_getWidth_0))
        (set! _height (JR.send _originalImage jm_getHeight_0))
        (set! _scaledImage (JR.send (JR.get-field f_imageCopyUtil this) jm_createImageWH_4 _originalImage (JR.castIntegral 'INT (JR.f32 (* _scaleX (JR.f32 _width)))) (JR.castIntegral 'INT (JR.f32 (* _scaleY (JR.f32 _height)))) _mutable))
        (vector-set! _originalImageArray 0 _scaledImage))))))
(define (ImageScaleUtil.jclassValue) ImageScaleUtil%)
(JR.registerType "ImageScaleUtil" ImageScaleUtil%)

(define ImageScaleUtil.jcell_instance 'jnone)
(define (ImageScaleUtil.jstatic_instance)
  (when (eq? ImageScaleUtil.jcell_instance 'jnone) (set! ImageScaleUtil.jcell_instance (ImageScaleUtil.jnew_0)))
  ImageScaleUtil.jcell_instance)
(define (ImageScaleUtil.jsetstatic_instance value) (set! ImageScaleUtil.jcell_instance value))

(define (ImageScaleUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_imageCopyUtil this (ImageCopyUtil.jm_getInstance_0))
    (set-field! f_gameFeatureFactory this (GameFeatureFactory.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
    (set-field! f_NO_COPY this "SWT should not copy images after initial loading as the alpha is not honored")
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



