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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/ModifierOpenGLESImageProcessor.rkt" (ModifierOpenGLESImageProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESImage.rkt" (OpenGLESImage.jstatic_TYPE)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["./ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["./SwtOpenGLESImageBridge.rkt" (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1)])
(provide (all-defined-out))

(define ImageModifierUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageModifierUtil")
    (field [f_logUtil JR.null])
    (field [f_imageCopyUtil JR.null])
    (field [f_features JR.null])
    (define/public (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ([_newBufferedImage JR.null][_swtImage JR.null][_r JR.null][_g JR.null][_b JR.null][_width JR.null][_height JR.null][_imageData JR.null][_rx JR.null][_gx JR.null][_bx JR.null][_index3 JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newBufferedImage JR.null)
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _swtImage _image)
            (set! _newBufferedImage (JR.send _swtImage jm_getImage_0)))
            (begin
            (set! _swtImage _image)
            (set! _newBufferedImage (JR.send _swtImage jm_getImage_0))))
        (set! _r (JR.get-field f_red _basicColor))
        (set! _g (JR.get-field f_green _basicColor))
        (set! _b (JR.get-field f_blue _basicColor))
        (set! _width (JR.send _image jm_getWidth_0))
        (set! _height (JR.send _image jm_getHeight_0))
        (set! _imageData (JR.send _newBufferedImage jm_getImageData_0))
        (when (eq? (JR.get-field f_depth _imageData) 24)
            (begin
            (set! _rx 0)
            (set! _gx 0)
            (set! _bx 0)
            (set! _index3 0)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _width)
                    (let/ec jcontinue
                (begin
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (< _index2 _height)
                        (let/ec jcontinue
                    (set! _index3 (JR.i32 (+ (JR.i32 (* _index2 (JR.get-field f_bytesPerLine _imageData))) (JR.i32 (* _index 4)))))
                    (set! _rx (JR.i32 (arithmetic-shift (bitwise-and (vector-ref (JR.get-field f_data _imageData) _index3) #xFF) (bitwise-and 16 31))))
                    (set! _gx (JR.i32 (arithmetic-shift (bitwise-and (vector-ref (JR.get-field f_data _imageData) (JR.i32 (+ _index3 1))) #xFF) (bitwise-and 8 31))))
                    (set! _bx (bitwise-and (vector-ref (JR.get-field f_data _imageData) (JR.i32 (+ _index3 2))) #xFF))
                    (when (or (or (not (= _rx 0)) (not (= _gx 0))) (not (= _bx 0)))
                        (begin
                        (vector-set! (JR.get-field f_data _imageData) _index3 (JR.castIntegral 'BYTE _r))
                        (vector-set! (JR.get-field f_data _imageData) (JR.i32 (+ _index3 1)) (JR.castIntegral 'BYTE _g))
                        (vector-set! (JR.get-field f_data _imageData) (JR.i32 (+ _index3 2)) (JR.castIntegral 'BYTE _b)))))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
    (define/public (jm_changeColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ([_openGLESImage JR.null][_newBufferedImage JR.null][_swtImage JR.null][_MAX JR.null][_r JR.null][_g JR.null][_b JR.null][_rx JR.null][_gx JR.null][_bx JR.null][_imageData JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))
            (begin
            (when (>= (JR.send _image jm_getType_0) (OpenGLESImage.jstatic_TYPE))
                (begin
                (set! _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _image))
                (JR.set-field! f_imageProcessor _openGLESImage (ModifierOpenGLESImageProcessor.jm_getInstance_0))
                (JR.set-field! f_redf (JR.get-field f_openGLESImageProperties _openGLESImage) (JR.send _basicColor jm_getRedComponent_0))
                (JR.set-field! f_greenf (JR.get-field f_openGLESImageProperties _openGLESImage) (JR.send _basicColor jm_getGreenComponent_0))
                (JR.set-field! f_bluef (JR.get-field f_openGLESImageProperties _openGLESImage) (JR.send _basicColor jm_getBlueComponent_0))
                (jreturn (void))))))
        (set! _newBufferedImage JR.null)
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _swtImage _image)
            (set! _newBufferedImage (JR.send _swtImage jm_getImage_0)))
            (begin
            (set! _swtImage _image)
            (set! _newBufferedImage (JR.send _swtImage jm_getImage_0))))
        (set! _MAX 255.0)
        (set! _r (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_red _basicColor)) _MAX)))
        (set! _g (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_green _basicColor)) _MAX)))
        (set! _b (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_blue _basicColor)) _MAX)))
        (set! _rx 0)
        (set! _gx 0)
        (set! _bx 0)
        (set! _imageData (JR.send _newBufferedImage jm_getImageData_0))
        (when (eq? (JR.get-field f_depth _imageData) 24)
            (begin
            (set! _size (JR.length (JR.get-field f_data _imageData)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _rx (JR.i32 (arithmetic-shift (bitwise-and (vector-ref (JR.get-field f_data _imageData) _index) #xFF) (bitwise-and 16 31))))
                (set! _gx (JR.i32 (arithmetic-shift (bitwise-and (vector-ref (JR.get-field f_data _imageData) (JR.i32 (+ _index 1))) #xFF) (bitwise-and 8 31))))
                (set! _bx (bitwise-and (vector-ref (JR.get-field f_data _imageData) (JR.i32 (+ _index 2))) #xFF))
                (set! _rx (JR.d2i (JR.f32 (* _rx _r))))
                (set! _gx (JR.d2i (JR.f32 (* _gx _g))))
                (set! _bx (JR.d2i (JR.f32 (* _bx _b))))
                (vector-set! (JR.get-field f_data _imageData) _index (JR.castIntegral 'BYTE _rx))
                (vector-set! (JR.get-field f_data _imageData) (JR.i32 (+ _index 1)) (JR.castIntegral 'BYTE _gx))
                (vector-set! (JR.get-field f_data _imageData) (JR.i32 (+ _index 2)) (JR.castIntegral 'BYTE _bx)))
                    (set! _index (JR.i32 (+ _index 4))) (jloop))))))))))
    (define/public (jm_setAlpha_4 _unusedOriginalImage _image _imageIndex _alphaInt)
    (let ([_openGLESImage JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))
            (begin
            (when (>= (JR.send _image jm_getType_0) (OpenGLESImage.jstatic_TYPE))
                (begin
                (set! _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _image))
                (JR.set-field! f_imageProcessor _openGLESImage (ModifierOpenGLESImageProcessor.jm_getInstance_0))
                (JR.set-field! f_alphaf (JR.get-field f_openGLESImageProperties _openGLESImage) (JR.f32 (JR.fdiv (JR.f32 _alphaInt) (JR.f32 255.0))))
                (jreturn (void))))))
        (JR.send this jm_setAlphaSWT_2 _image _alphaInt))))
    (define/public (jm_setAlphaSWT_2 _image _alphaInt)
    (let ([_alpha JR.null][_newBufferedImage JR.null][_swtImage JR.null])
      (let/ec jreturn
        (set! _alpha (JR.castIntegral 'BYTE _alphaInt))
        (set! _newBufferedImage JR.null)
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _swtImage _image)
            (set! _newBufferedImage (JR.send _swtImage jm_getImage_0)))
            (begin
            (set! _swtImage _image)
            (set! _newBufferedImage (JR.send _swtImage jm_getImage_0))))
        (JR.set-field! f_alpha (JR.send _newBufferedImage jm_getImageData_0) _alpha))))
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
                (set! _image (JR.send (JR.get-field f_imageCopyUtil this) jm_createImage_1 _originalImage))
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
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_imageCopyUtil this (ImageCopyUtil.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
  (void))
(define (ImageModifierUtil.jnew_0)
  (define this (new ImageModifierUtil% [jclass "ImageModifierUtil"]))
  (ImageModifierUtil.jinit_0 this)
  this)

(define (ImageModifierUtil.jm_getInstanceOrCreate_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageModifierUtil.jstatic_instance)))))



