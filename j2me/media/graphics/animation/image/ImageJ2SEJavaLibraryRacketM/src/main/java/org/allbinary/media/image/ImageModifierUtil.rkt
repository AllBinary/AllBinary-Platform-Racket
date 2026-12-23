#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/awt/image/ColorModel.rkt"
  "../../../../java/awt/image/WritableRaster.rkt")
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["./ImageCreationUtil.rkt" (ImageCreationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageModifierUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageModifierUtil")
    (field [f_imageUtil JR.null])
    (field [f_colorArray JR.null])
    (define/public (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ([_newBufferedImage JR.null][_r JR.null][_g JR.null][_b JR.null][_width JR.null][_height JR.null][_colorModel JR.null][_dataElements JR.null][_ax JR.null][_rx JR.null][_gx JR.null][_bx JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_getBufferedImage_1 _image))
        (set! _r (JR.get-field f_red _basicColor))
        (set! _g (JR.get-field f_green _basicColor))
        (set! _b (JR.get-field f_blue _basicColor))
        (set! _width (JR.send _image jm_getWidth_0))
        (set! _height (JR.send _image jm_getHeight_0))
        (set! _colorModel JR.null)
        (set! _dataElements JR.null)
        (set! _ax 0)
        (set! _rx 0)
        (set! _gx 0)
        (set! _bx 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _width)
                (let/ec jcontinue
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 _height)
                    (let/ec jcontinue
                (set! _colorModel (JR.send _newBufferedImage jm_getColorModel_0))
                (set! _dataElements (JR.send (JR.send _newBufferedImage jm_getRaster_0) jm_getDataElements_3 _index _index2 JR.null))
                (set! _ax (JR.send _colorModel jm_getAlpha_1 _dataElements))
                (set! _rx (JR.send _colorModel jm_getRed_1 _dataElements))
                (set! _gx (JR.send _colorModel jm_getGreen_1 _dataElements))
                (set! _bx (JR.send _colorModel jm_getBlue_1 _dataElements))
                (when (or (or (not (= _rx 0)) (not (= _gx 0))) (not (= _bx 0)))
                    (begin
                    (JR.send _newBufferedImage jm_setRGB_3 _index _index2 (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _ax (bitwise-and 24 31))) (JR.i32 (arithmetic-shift _r (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift _g (bitwise-and 8 31)))) _b)))))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_changeColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ([_newBufferedImage JR.null][_MAX JR.null][_r JR.null][_g JR.null][_b JR.null][_width JR.null][_height JR.null][_colorModel JR.null][_dataElements JR.null][_ax JR.null][_rx JR.null][_gx JR.null][_bx JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_getBufferedImage_1 _image))
        (set! _MAX 255.0)
        (set! _r (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_red _basicColor)) _MAX)))
        (set! _g (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_green _basicColor)) _MAX)))
        (set! _b (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_blue _basicColor)) _MAX)))
        (set! _width (JR.send _image jm_getWidth_0))
        (set! _height (JR.send _image jm_getHeight_0))
        (set! _colorModel JR.null)
        (set! _dataElements JR.null)
        (set! _ax 0)
        (set! _rx 0)
        (set! _gx 0)
        (set! _bx 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _width)
                (let/ec jcontinue
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 _height)
                    (let/ec jcontinue
                (set! _colorModel (JR.send _newBufferedImage jm_getColorModel_0))
                (set! _dataElements (JR.send (JR.send _newBufferedImage jm_getRaster_0) jm_getDataElements_3 _index _index2 JR.null))
                (set! _ax (JR.send _colorModel jm_getAlpha_1 _dataElements))
                (set! _rx (JR.send _colorModel jm_getRed_1 _dataElements))
                (set! _gx (JR.send _colorModel jm_getGreen_1 _dataElements))
                (set! _bx (JR.send _colorModel jm_getBlue_1 _dataElements))
                (set! _rx (JR.d2i (JR.f32 (* _rx _r))))
                (set! _gx (JR.d2i (JR.f32 (* _gx _g))))
                (set! _bx (JR.d2i (JR.f32 (* _bx _b))))
                (JR.send _newBufferedImage jm_setRGB_3 _index _index2 (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _ax (bitwise-and 24 31))) (JR.i32 (arithmetic-shift _rx (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift _gx (bitwise-and 8 31)))) _bx)))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_setAlpha_4 _unusedOriginalImage _image _imageIndex _alphaInt)
    (let ([_alpha JR.null][_newBufferedImage JR.null][_width JR.null][_height JR.null][_raster JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _alpha (JR.castIntegral 'BYTE _alphaInt))
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_getBufferedImage_1 _image))
        (set! _width (JR.send _image jm_getWidth_0))
        (set! _height (JR.send _image jm_getHeight_0))
        (set! _raster (JR.send _newBufferedImage jm_getAlphaRaster_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _width)
                (let/ec jcontinue
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 _height)
                    (let/ec jcontinue
                (JR.send _raster jm_getPixel_3 _index _index2 (JR.get-field f_colorArray this))
                (vector-set! (JR.get-field f_colorArray this) 0 (bitwise-and _alpha (vector-ref (JR.get-field f_colorArray this) 0)))
                (JR.send _raster jm_setPixel_3 _index _index2 (JR.get-field f_colorArray this)))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getImageArray_1 _originalImageArray)
    (let ([_newImageArray JR.null][_size JR.null][_originalImage JR.null][_image JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION _commonStrings) this "getImageArray" _e)
            (jreturn _originalImageArray)))])
            (set! _newImageArray (JR.newArray JR.null (JR.length _originalImageArray)))
            (set! _size (JR.length _newImageArray))
            (set! _originalImage JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _originalImage (vector-ref _originalImageArray _index))
                (set! _image (JR.send (ImageCreationUtil.jm_getInstance_0) jm_createImageWH_2 (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0)))
                (JR.send (JR.send _image jm_getGraphics_0) jm_drawImage_4 _originalImage 0 0 (Anchor.jstatic_TOP_LEFT))
                (vector-set! _newImageArray _index _image))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _newImageArray)))))
    (define/public (jm_handleImage_3 _imageArray _index _image)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))))
(define (ImageModifierUtil.jclassValue) ImageModifierUtil%)
(JR.registerType "ImageModifierUtil" ImageModifierUtil%)

(define ImageModifierUtil.jcell_instance 'jnone)
(define (ImageModifierUtil.jstatic_instance)
  (when (eq? ImageModifierUtil.jcell_instance 'jnone) (set! ImageModifierUtil.jcell_instance (ImageModifierUtil.jnew_0)))
  ImageModifierUtil.jcell_instance)
(define (ImageModifierUtil.jsetstatic_instance value) (set! ImageModifierUtil.jcell_instance value))

(define (ImageModifierUtil.jinit_0 this)
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
    (set-field! f_colorArray this (JR.newTypedArray #\I 0 1))
  (void))
(define (ImageModifierUtil.jnew_0)
  (define this (new ImageModifierUtil% [jclass "ImageModifierUtil"]))
  (ImageModifierUtil.jinit_0 this)
  this)

(define (ImageModifierUtil.jm_getInstanceOrCreate_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageModifierUtil.jstatic_instance)))))



