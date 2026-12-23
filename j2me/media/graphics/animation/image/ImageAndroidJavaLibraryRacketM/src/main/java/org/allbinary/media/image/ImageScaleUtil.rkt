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
  "../../../../java/lang/Float.rkt")
(lazy-require ["../../../../android/graphics/Matrix.rkt" (Matrix.jnew_0)])
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define ImageScaleUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageScaleUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_anchor 0])
    (field [f_imageBasicArrayList JR.null])
    (field [f_scaledImageBasicArrayList JR.null])
    (field [f_scaleXBasicArrayList JR.null])
    (field [f_scaleYBasicArrayList JR.null])
    (define/public (jm_createImage2_7 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached #t)))))
    (define/public (jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached _mutable)
    (let ([_scaleX JR.null][_scaleY JR.null])
      (let/ec jreturn
        (set! _scaleX (JR.f32 (JR.fdiv _scaleNominatorX _scaleDenominatorX)))
        (set! _scaleY (JR.f32 (JR.fdiv _scaleNominatorY _scaleDenominatorY)))
        (jreturn (JR.send this jm_createImage_5 _imageCache _originalImage _scaleX _scaleY _cached)))))
    (define/public (jm_createImage_5 _imageCache _originalImage _scaleX _scaleY _cached)
    (let ([_originalAndroidImage JR.null][_originalBitmap JR.null][_width JR.null][_height JR.null][_index JR.null][_alreadyAvailable JR.null][_scaleX2Float JR.null][_scaleX2 JR.null][_scaleY2Float JR.null][_scaleY2 JR.null][_scaledImage JR.null])
      (let/ec jreturn
        (set! _originalAndroidImage _originalImage)
        (set! _originalBitmap (JR.send _originalAndroidImage jm_getBitmap_0))
        (set! _width (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send _originalBitmap jm_getWidth_0)) _scaleX))))
        (set! _height (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send _originalBitmap jm_getHeight_0)) _scaleY))))
        (set! _index (JR.send (JR.get-field f_imageBasicArrayList this) jm_indexOf_1 _originalImage))
        (set! _alreadyAvailable #f)
        (when (>= _index 0)
            (begin
            (set! _scaleX2Float (JR.send (JR.get-field f_scaleXBasicArrayList this) jm_get_1 _index))
            (set! _scaleX2 (JR.toDouble _scaleX2Float))
            (set! _scaleY2Float (JR.send (JR.get-field f_scaleYBasicArrayList this) jm_get_1 _index))
            (set! _scaleY2 (JR.toDouble _scaleY2Float))
            (when (and (= _scaleX2 _scaleX) (= _scaleY2 _scaleY))
                (begin
                (set! _alreadyAvailable #t)))))
        (if _alreadyAvailable
            (begin
            (jreturn (JR.send (JR.get-field f_scaledImageBasicArrayList this) jm_get_1 _index)))
            (begin
            (set! _scaledImage (JR.send this jm_getScaledImage_7 _imageCache _originalImage _scaleX _scaleY _width _height _cached))
            (JR.send (JR.get-field f_imageBasicArrayList this) jm_add_1 _originalImage)
            (JR.send (JR.get-field f_scaledImageBasicArrayList this) jm_add_1 _scaledImage)
            (JR.send (JR.get-field f_scaleXBasicArrayList this) jm_add_1 _scaleX)
            (JR.send (JR.get-field f_scaleYBasicArrayList this) jm_add_1 _scaleY)
            (jreturn _scaledImage))))))
    (define/public (jm_getScaledImage_7 _imageCache _originalImage _scaleX _scaleY _width _height _cached)
    (let ([_image JR.null][_matrix JR.null])
      (let/ec jreturn
        (set! _image (NullImage.jstatic_NULL_IMAGE))
        (if _cached
            (begin
            (set! _image (JR.send _imageCache jm_get_3 (JR.javaClass this) _width _height)))
            (begin
            (set! _image (JR.send _imageCache jm_get_3 (JR.get-field f_CREATE_IMAGE (JR.get-field f_commonStrings this)) _width _height))))
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _matrix (Matrix.jnew_0))
            (JR.send this jm_scale_4 _image _matrix _scaleX _scaleY)
            (JR.send (JR.send _image jm_getGraphics_0) jm_drawImage_4 _originalImage 0 0 (JR.get-field f_anchor this))
            (jreturn _image))
            (begin
            (raise (JR.newException "Exception" "Not Mutable")))))))
    (define/public (jm_scale_4 _image _matrix _scaleX _scaleY)
    (let ([_canvas JR.null])
      (let/ec jreturn
        (JR.send _matrix jm_setScale_2 _scaleX _scaleY)
        (set! _canvas (JR.send _image jm_getCanvas_0))
        (JR.send _canvas jm_concat_1 _matrix))))))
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
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (set-field! f_imageBasicArrayList this (BasicArrayListD.jnew_0))
    (set-field! f_scaledImageBasicArrayList this (BasicArrayListD.jnew_0))
    (set-field! f_scaleXBasicArrayList this (BasicArrayListD.jnew_0))
    (set-field! f_scaleYBasicArrayList this (BasicArrayListD.jnew_0))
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



