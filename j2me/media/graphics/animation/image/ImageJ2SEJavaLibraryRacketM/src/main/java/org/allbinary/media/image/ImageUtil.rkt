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
  "../../../../java/awt/GraphicsConfiguration.rkt"
  "../../../../java/awt/GraphicsDevice.rkt"
  "../../../../java/awt/GraphicsEnvironment.rkt"
  "../../../../java/awt/Transparency.rkt"
  "../../../../java/awt/geom/AffineTransform.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageUtil")
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_IIOIMAGE_POOL_NAME JR.null])
    (field [f_CREATE_BUFFERED_IMAGE JR.null])
    (define/public (jm_getDefaultConfiguration_0)
    (let ([_ge JR.null][_gd JR.null])
      (let/ec jreturn
        (set! _ge (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
        (set! _gd (JR.send _ge jm_getDefaultScreenDevice_0))
        (jreturn (JR.send _gd jm_getDefaultConfiguration_0)))))
    (define/public (jm_create_2 _width _height)
    (let ([_graphicsConfiguration JR.null])
      (let/ec jreturn
        (set! _graphicsConfiguration (JR.send this jm_getDefaultConfiguration_0))
        (jreturn (JR.send _graphicsConfiguration jm_createCompatibleImage_3 _width _height (Transparency.jstatic_TRANSLUCENT))))))
    (define/public (jm_createBufferedImageForResize_3 _bufferedImageArray _percent _scale)
    (let ([_size JR.null][_scaledBufferedImageArray JR.null][_bufferedImage JR.null][_newWidth JR.null][_newHeight JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _bufferedImageArray))
        (set! _scaledBufferedImageArray (JR.newArray JR.null _size))
        (set! _bufferedImage JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _bufferedImage (vector-ref _bufferedImageArray _index))
            (set! _newWidth (JR.castIntegral 'INT (JR.idiv (JR.i32 (* (JR.send _bufferedImage jm_getWidth_0) _percent)) 100)))
            (set! _newHeight (JR.castIntegral 'INT (JR.idiv (JR.i32 (* (JR.send _bufferedImage jm_getHeight_0) _percent)) 100)))
            (vector-set! _scaledBufferedImageArray _index (JR.send this jm_createBufferedImage_4 _bufferedImage _newWidth _newHeight _scale)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _scaledBufferedImageArray))))
    (define/public (jm_createBufferedImage2_3 _bufferedImageArray _percent _scale)
    (let ([_size JR.null][_scaledBufferedImageArray JR.null][_bufferedImage JR.null][_newWidth JR.null][_newHeight JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _bufferedImageArray))
        (set! _scaledBufferedImageArray (JR.newArray JR.null _size))
        (set! _bufferedImage JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _bufferedImage (vector-ref _bufferedImageArray _index))
            (set! _newWidth (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send _bufferedImage jm_getWidth_0)) _percent))))
            (set! _newHeight (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send _bufferedImage jm_getHeight_0)) _percent))))
            (vector-set! _scaledBufferedImageArray _index (JR.send this jm_createBufferedImage_4 _bufferedImage _newWidth _newHeight _scale)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _scaledBufferedImageArray))))
    (define/public (jm_createBufferedImage3_4 _bufferedImageArray _width _height _scale)
    (let ([_size JR.null][_scaledBufferedImageArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _bufferedImageArray))
        (set! _scaledBufferedImageArray (JR.newArray JR.null _size))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! _scaledBufferedImageArray _index (JR.send this jm_createBufferedImage_4 (vector-ref _bufferedImageArray _index) _width _height _scale)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _scaledBufferedImageArray))))
    (define/public (jm_createBufferedImageForSave_3 _bufferedImage _newWidth _newHeight)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createBufferedImage_4 _bufferedImage _newWidth _newHeight #t)))))
    (define/public (jm_createBufferedImage_4 _bufferedImage _newWidth _newHeight _scale)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createBufferedImageAllowTranslate_5 _bufferedImage _newWidth _newHeight _scale #f)))))
    (define/public (jm_createBufferedImageAllowTranslate_5 _bufferedImage _newWidth _newHeight _scale _allowTranslate)
    (let ([_width JR.null][_height JR.null][_d_newWidth JR.null][_d_newHeight JR.null][_widthRatio JR.null][_heightRatio JR.null][_ratioX JR.null][_ratioY JR.null][_affineTransform JR.null][_dx JR.null][_dy JR.null][_newBufferedImage JR.null][_graphics JR.null])
      (let/ec jreturn
        (set! _width (JR.toDouble (JR.send _bufferedImage jm_getWidth_0)))
        (set! _height (JR.toDouble (JR.send _bufferedImage jm_getHeight_0)))
        (set! _d_newWidth (JR.toDouble _newWidth))
        (set! _d_newHeight (JR.toDouble _newHeight))
        (set! _widthRatio (JR.fdiv _d_newWidth _width))
        (set! _heightRatio (JR.fdiv _d_newHeight _height))
        (set! _ratioX 1.0)
        (set! _ratioY 1.0)
        (when _scale
            (begin
            (set! _ratioX _widthRatio)
            (set! _ratioY _heightRatio)))
        (set! _affineTransform (AffineTransform.jm_getScaleInstance_2 _ratioX _ratioY))
        (when (and (not _scale) _allowTranslate)
            (begin
            (set! _dx (/ (- (JR.toDouble _newWidth) _width) 2.0))
            (set! _dy (/ (- (JR.toDouble _newHeight) _height) 2.0))
            (JR.send _affineTransform jm_translate_2 _dx _dy)))
        (set! _newBufferedImage (BufferedImage.jnew_3 _newWidth _newHeight (BufferedImage.jstatic_TYPE_INT_ARGB_PRE)))
        (set! _graphics (JR.send _newBufferedImage jm_createGraphics_0))
        (JR.send _graphics jm_drawRenderedImage_2 _bufferedImage _affineTransform)
        (jreturn _newBufferedImage))))
    (define/public (jm_createBufferedImageWithLargerCanvas_3 _bufferedImage _newWidth _newHeight)
    (let ([_width JR.null][_height JR.null][_d_newWidth JR.null][_d_newHeight JR.null][_widthRatio JR.null][_heightRatio JR.null][_dx2 JR.null][_dy2 JR.null][_dx JR.null][_dy JR.null][_dx4 JR.null][_dy4 JR.null][_newBufferedImage JR.null][_graphics JR.null])
      (let/ec jreturn
        (set! _width (JR.toDouble (JR.send _bufferedImage jm_getWidth_0)))
        (set! _height (JR.toDouble (JR.send _bufferedImage jm_getHeight_0)))
        (set! _d_newWidth (JR.toDouble _newWidth))
        (set! _d_newHeight (JR.toDouble _newHeight))
        (set! _widthRatio (JR.fdiv _d_newWidth _width))
        (set! _heightRatio (JR.fdiv _d_newHeight _height))
        (set! _dx2 (JR.castIntegral 'INT (- (JR.toDouble _newWidth) _width)))
        (set! _dy2 (JR.castIntegral 'INT (- (JR.toDouble _newHeight) _height)))
        (set! _dx (JR.idiv (JR.castIntegral 'INT _dx2) 2))
        (set! _dy (JR.idiv (JR.castIntegral 'INT _dy2) 2))
        (set! _dx4 (JR.idiv (JR.castIntegral 'INT _dx2) 4))
        (set! _dy4 (JR.idiv (JR.castIntegral 'INT _dy2) 4))
        (set! _newBufferedImage (BufferedImage.jnew_3 _newWidth _newHeight (BufferedImage.jstatic_TYPE_INT_ARGB_PRE)))
        (set! _graphics (JR.send _newBufferedImage jm_createGraphics_0))
        (JR.send _graphics jm_drawImage_4 _bufferedImage _dx4 _dy4 JR.null)
        (jreturn _newBufferedImage))))
    (define/public (jm_convertToBufferedImage_1 _toolkitImage)
    (let ([_bufferedImage JR.null][_g2d JR.null])
      (let/ec jreturn
        (when (JR.null? _toolkitImage)
            (begin
            (jreturn JR.null)))
        (set! _bufferedImage (BufferedImage.jnew_3 (JR.send _toolkitImage jm_getWidth_1 JR.null) (JR.send _toolkitImage jm_getHeight_1 JR.null) (BufferedImage.jstatic_TYPE_INT_ARGB)))
        (set! _g2d (JR.send _bufferedImage jm_createGraphics_0))
        (JR.send _g2d jm_drawImage_4 _toolkitImage 0 0 JR.null)
        (JR.send _g2d jm_dispose_0)
        (jreturn _bufferedImage))))
    (define/public (jm_getBufferedImage_1 _image)
    (let ([_bufferedImage JR.null][_j2seImage JR.null])
      (let/ec jreturn
        (set! _bufferedImage JR.null)
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _j2seImage _image)
            (set! _bufferedImage (JR.send _j2seImage jm_getImage_0)))
            (begin
            (set! _j2seImage _image)
            (set! _bufferedImage (JR.send _j2seImage jm_getImage_0))))
        (jreturn _bufferedImage))))
    (define/public (jm_toString_1 _bufferedImage)
    (let ([_commonLabels JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 " BufferedImage -")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels))
        (JR.send _stringBuffer jm_appendint_1 (JR.send _bufferedImage jm_getWidth_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels))
        (JR.send _stringBuffer jm_appendint_1 (JR.send _bufferedImage jm_getHeight_0))
        (JR.send _stringBuffer jm_append_1 " Type: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send _bufferedImage jm_getType_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (ImageUtil.jclassValue) ImageUtil%)
(JR.registerType "ImageUtil" ImageUtil%)

(define ImageUtil.jcell_instance 'jnone)
(define (ImageUtil.jstatic_instance)
  (when (eq? ImageUtil.jcell_instance 'jnone) (set! ImageUtil.jcell_instance (ImageUtil.jnew_0)))
  ImageUtil.jcell_instance)
(define (ImageUtil.jsetstatic_instance value) (set! ImageUtil.jcell_instance value))

(define (ImageUtil.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_IIOIMAGE_POOL_NAME this "IIOIMAGE_POOL_NAME")
    (set-field! f_CREATE_BUFFERED_IMAGE this "createBufferedImage")
    (let ()
      (let/ec jreturn (void))))
(define (ImageUtil.jnew_0)
  (define this (new ImageUtil% [jclass "ImageUtil"]))
  (ImageUtil.jinit_0 this)
  this)

(define (ImageUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageUtil.jstatic_instance)))))



