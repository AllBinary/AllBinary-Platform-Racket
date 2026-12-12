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
(lazy-require ["../../../../org/eclipse/swt/SWT.rkt" (SWT.jstatic_ON SWT.jstatic_HIGH)])
(lazy-require ["../../../../org/eclipse/swt/graphics/GC.rkt" (GC.jnew_1)])
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageSwtRotationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageSwtRotationUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_imageUtil JR.null])
    (field [f_gameFeatureFactory JR.null])
    (field [f_features JR.null])
    (field [f_NO_COPY JR.null])
    (define/public (jm_getRotatedImage_2 _bufferedImage _totalAngle)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION (JR.get-field f_gameFeatureFactory this))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_COPY this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (jreturn _bufferedImage)))
        (jreturn _bufferedImage))))
    (define/public (jm_getRotatedImage2_4 _bufferedImage _newBufferedImage _gc _angle)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION (JR.get-field f_gameFeatureFactory this))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_COPY this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (jreturn _bufferedImage)))
        (jreturn _bufferedImage))))
    (define/public (jm_rotateImage_4 _originalSwtImage _newSwtImage _gc _totalAngle)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getRotatedImage2_4 _originalSwtImage _newSwtImage _gc _totalAngle)))))
    (define/public (jm_getRotatedImageSWT_4 _bufferedImage _newSwtImage _gc _totalAngle)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getRotatedImage2_4 _bufferedImage _newSwtImage _gc _totalAngle)))))
    (define/public (jm_getRotatedImages_3 _bufferedImage _numberOfFrames _totalAngle)
    (let ([_bufferedImageArray JR.null][_angle JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _bufferedImageArray (JR.newArray JR.null _numberOfFrames))
        (set! _angle 0)
        (set! _size (JR.length _bufferedImageArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _angle (JR.i32 (* (JR.idiv _totalAngle _size) _index)))
            (vector-set! _bufferedImageArray _index (JR.send this jm_getRotatedImage_2 _bufferedImage _angle)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _bufferedImageArray))))
    (define/public (jm_createSpriteImage_1 _bufferedImageArray)
    (let ([_columns JR.null][_rows JR.null][_size JR.null][_firstBufferedImage JR.null][_imageData JR.null][_bufferedImage JR.null][_gc JR.null][_columnIndex JR.null][_rowIndex JR.null][_nextBufferedImage JR.null][_index JR.null])
      (let/ec jreturn
        (set! _columns 9)
        (set! _rows 0)
        (set! _size (JR.length _bufferedImageArray))
        (when (< _size _columns)
            (begin
            (set! _columns _size)))
        (set! _rows (JR.idiv _size _columns))
        (when (not (= (remainder _size _columns) 0))
            (begin
            (set! _rows (JR.i32 (+ _rows 1)))))
        (set! _firstBufferedImage (vector-ref _bufferedImageArray 0))
        (set! _imageData (JR.send _firstBufferedImage jm_getImageData_0))
        (set! _bufferedImage (JR.send (JR.get-field f_imageUtil this) jm_create_2 (JR.i32 (* (JR.get-field f_width _imageData) _columns)) (JR.i32 (* (JR.get-field f_height _imageData) _rows))))
        (set! _gc (GC.jnew_1 _bufferedImage))
        (JR.send _gc jm_setAntialias_1 (SWT.jstatic_ON))
        (JR.send _gc jm_setInterpolation_1 (SWT.jstatic_HIGH))
        (set! _columnIndex 0)
        (set! _rowIndex 0)
        (set! _nextBufferedImage JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (and (not (= (JR.idiv _index 9) 0)) (= (remainder _index 9) 0))
                (begin
                (set! _rowIndex (JR.i32 (+ _rowIndex 1)))
                (set! _columnIndex 0)))
            (set! _nextBufferedImage (vector-ref _bufferedImageArray _index))
            (set! _imageData (JR.send _nextBufferedImage jm_getImageData_0))
            (JR.send _gc jm_drawImage_9 _bufferedImage 0 0 (JR.get-field f_width (JR.send _bufferedImage jm_getBounds_0)) (JR.get-field f_height (JR.send _bufferedImage jm_getBounds_0)) (JR.i32 (* (JR.get-field f_width _imageData) _columnIndex)) (JR.i32 (* (JR.get-field f_height _imageData) _rowIndex)) (JR.get-field f_width _imageData) (JR.get-field f_height _imageData))
            (set! _columnIndex (JR.i32 (+ _columnIndex 1))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _gc jm_dispose_0)
        (jreturn _bufferedImage))))))
(define (ImageSwtRotationUtil.jclassValue) ImageSwtRotationUtil%)
(JR.registerType "ImageSwtRotationUtil" ImageSwtRotationUtil%)

(define ImageSwtRotationUtil.jcell_instance 'jnone)
(define (ImageSwtRotationUtil.jstatic_instance)
  (when (eq? ImageSwtRotationUtil.jcell_instance 'jnone) (set! ImageSwtRotationUtil.jcell_instance (ImageSwtRotationUtil.jnew_0)))
  ImageSwtRotationUtil.jcell_instance)
(define (ImageSwtRotationUtil.jsetstatic_instance value) (set! ImageSwtRotationUtil.jcell_instance value))

(define (ImageSwtRotationUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
    (set-field! f_gameFeatureFactory this (GameFeatureFactory.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
    (set-field! f_NO_COPY this "SWT should not copy images after initial loading as the alpha is not honored")
    (let ()
      (let/ec jreturn (void))))
(define (ImageSwtRotationUtil.jnew_0)
  (define this (new ImageSwtRotationUtil% [jclass "ImageSwtRotationUtil"]))
  (ImageSwtRotationUtil.jinit_0 this)
  this)

(define (ImageSwtRotationUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageSwtRotationUtil.jstatic_instance)))))



