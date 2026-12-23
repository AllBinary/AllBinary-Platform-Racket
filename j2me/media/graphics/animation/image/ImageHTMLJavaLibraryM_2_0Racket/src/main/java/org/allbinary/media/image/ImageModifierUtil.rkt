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
  "../../../../playn/core/Callback.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createImageWH_2)])
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/microemu/device/ResourceCallbackStrings.rkt" (ResourceCallbackStrings.jm_getInstance_0)])
(lazy-require ["../../../../playn/html/HTMLPlaynUtil.rkt" (HTMLPlaynUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageModifierUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageModifierUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_resourceCallbackStrings JR.null])
    (field [f_playnUtil JR.null])
    (field [f_alphaArray JR.null])
    (define/public (jm_setColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_changeColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setAlpha_4 _originalImage _image _imageIndex _alpha)
    (let ([_alphaF JR.null][_alphaFloat JR.null])
      (let/ec jreturn
        (set! _alphaF (JR.f32 _alpha))
        (set! _alphaFloat (JR.f32 (/ _alphaF 255.0)))
        (JR.send this jm_setAlphaF_4 _originalImage _image _imageIndex _alphaFloat))))
    (define/public (jm_setAlphaF_4 _originalImage _image _imageIndex _alpha)
    (let ()
      (let/ec jreturn
        (when (vector-ref (JR.get-field f_alphaArray this) _imageIndex)
            (begin
            (vector-set! (JR.get-field f_alphaArray this) _imageIndex #f)
            (JR.send this jm_setAlpha2_4 _originalImage _image _imageIndex _alpha))))))
    (define/public (jm_setAlpha2_4 _originalImage _image _imageIndex _alpha)
    (let ([_htmlImage JR.null][_canvasImage JR.null][_originalPlaynImage JR.null][_canvas JR.null])
      (let/ec jreturn
        (set! _htmlImage _image)
        (set! _canvasImage (JR.send _htmlImage jm_getImage_0))
        (set! _originalPlaynImage (JR.send _originalImage jm_getImage_0))
        (set! _canvas (JR.send (JR.get-field f_playnUtil this) jm_getCanvas_1 _canvasImage))
        (JR.send _canvas jm_clear_0)
        (JR.send _canvas jm_setAlpha_1 _alpha)
        (JR.send _canvas jm_draw_3 _originalPlaynImage 0 0))))
    (define/public (jm_setAlpha3_2 _image _alpha)
    (let ([_alphaF JR.null][_alphaFloat JR.null][_htmlImage JR.null][_canvasImage JR.null][_canvas JR.null])
      (let/ec jreturn
        (set! _alphaF _alpha)
        (set! _alphaFloat (JR.f32 (/ _alphaF 255.0)))
        (set! _htmlImage _image)
        (set! _canvasImage (JR.send _htmlImage jm_getImage_0))
        (set! _canvas (JR.send (JR.get-field f_playnUtil this) jm_getCanvas_1 _canvasImage))
        (JR.send _canvas jm_setAlpha_1 _alphaFloat))))
    (define/public (jm_getImageArray_1 _originalImageArray)
    (let ([_size JR.null][_imageArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _originalImageArray))
        (JR.set-field! f_alphaArray this (JR.newTypedArray #\Z #f _size))
        (set! _imageArray (JR.newArray JR.null _size))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! _imageArray _index (vector-ref _originalImageArray _index))
            (JR.send this jm_handleImage_3 _imageArray _index (vector-ref _originalImageArray _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _imageArray))))
    (define/public (jm_handleImage_3 _imageArray _index _image)
    (let ([_image3 JR.null][_callback JR.null])
      (let/ec jreturn
        (set! _image3 (JR.send _image jm_getImage_0))
        (if (not (JR.null? _image3))
            (begin
            (if (or (or (JR.send _image3 jm_isReady_0) (<= (JR.i32 (+ (JR.send _image3 jm_width_0) (JR.send _image3 jm_height_0))) 0)) (eq? (JR.send _image jm_getName_0) (JR.get-field f_FROM_DATA (JR.get-field f_resourceCallbackStrings this))))
                (begin
                (JR.send this jm_copy_4 _imageArray _index _image _image3))
                (begin
                (set! _callback (ImageModifierUtil_ImageCopyCallback.jnew_6 this this _imageArray _index _image _image3))
                (JR.send _image3 jm_addCallback_1 _callback))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.i32 (+ (JR.get-field f_NULL (JR.get-field f_resourceCallbackStrings this)) (JR.send _image jm_isMutable_0))) this (JR.get-field f_HANDLE_IMAGE (JR.get-field f_resourceCallbackStrings this))))))))
    (define/public (jm_copy_4 _imageArray _index _image _image3)
    (let ([_image2 JR.null][_graphics JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) (JR.str (JR.get-field f_DONE (JR.get-field f_resourceCallbackStrings this)))) this (JR.get-field f_HANDLE_IMAGE (JR.get-field f_resourceCallbackStrings this)))))])
            (set! _image2 (Image.jm_createImageWH_2 (JR.castIntegral 'INT (JR.send _image3 jm_width_0)) (JR.castIntegral 'INT (JR.send _image3 jm_height_0))))
            (set! _graphics (JR.send _image2 jm_getGraphics_0))
            (JR.send _graphics jm_drawImage_4 _image 0 0 (Anchor.jstatic_TOP_LEFT))
            (vector-set! _imageArray _index _image2)))))
    (define/public (jm_reset_0)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_alphaArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_alphaArray this) _index #t))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (ImageModifierUtil.jclassValue) ImageModifierUtil%)
(JR.registerType "ImageModifierUtil" ImageModifierUtil%)

(define (ImageModifierUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_resourceCallbackStrings this (ResourceCallbackStrings.jm_getInstance_0))
    (set-field! f_playnUtil this (HTMLPlaynUtil.jm_getInstance_0))
    
  (void))
(define (ImageModifierUtil.jnew_0)
  (define this (new ImageModifierUtil% [jclass "ImageModifierUtil"]))
  (ImageModifierUtil.jinit_0 this)
  this)

(define (ImageModifierUtil.jm_getInstanceOrCreate_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageModifierUtil.jnew_0)))))

(define ImageModifierUtil_ImageCopyCallback%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageModifierUtil_ImageCopyCallback")
    (field [f_jouter JR.null])
    (field [f_imageModifierUtil JR.null])
    (field [f_imageArray JR.null])
    (field [f_index 0])
    (field [f_image JR.null])
    (field [f_image3 JR.null])
    (define/public (jm_onSuccess_1 _resource)
    (let ([_logUtil JR.null][_resourceCallbackStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _resourceCallbackStrings (JR.get-field f_resourceCallbackStrings (JR.get-field f_imageModifierUtil this)))
            (JR.send _logUtil jm_putF_3 (JR.concat (JR.str (JR.get-field f_DONE _resourceCallbackStrings)) (JR.send (JR.get-field f_image this) jm_getName_0)) this (JR.get-field f_HANDLE_IMAGE _resourceCallbackStrings))
            (JR.send (JR.get-field f_imageModifierUtil this) jm_copy_4 (JR.get-field f_imageArray this) (JR.get-field f_index this) (JR.get-field f_image this) (JR.get-field f_image3 this)))))
    (define/public (jm_onFailure_1 _e)
    (let ([_logUtil JR.null][_resourceCallbackStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _resourceCallbackStrings (JR.get-field f_resourceCallbackStrings (JR.get-field f_imageModifierUtil this)))
            (JR.send _logUtil jm_put_4 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings (JR.get-field f_imageModifierUtil this)))) jm_append_1 (JR.get-field f_ERROR _resourceCallbackStrings)) jm_append_1 (JR.send (JR.get-field f_image this) jm_getName_0)) jm_toString_0) this (JR.get-field f_HANDLE_IMAGE _resourceCallbackStrings) _e))))))
(define (ImageModifierUtil_ImageCopyCallback.jclassValue) ImageModifierUtil_ImageCopyCallback%)
(JR.registerType "ImageModifierUtil_ImageCopyCallback" ImageModifierUtil_ImageCopyCallback%)

(define (ImageModifierUtil_ImageCopyCallback.jinit_6 this _jouter _imageModifierUtil _imageArray _index _image _image3)
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_imageModifierUtil this _imageModifierUtil)
            (JR.set-field! f_imageArray this _imageArray)
            (JR.set-field! f_index this _index)
            (JR.set-field! f_image this _image)
            (JR.set-field! f_image3 this _image3))))
(define (ImageModifierUtil_ImageCopyCallback.jnew_6 _jouter _imageModifierUtil _imageArray _index _image _image3)
  (define this (new ImageModifierUtil_ImageCopyCallback% [jclass "ImageModifierUtil_ImageCopyCallback"]))
  (ImageModifierUtil_ImageCopyCallback.jinit_6 this _jouter _imageModifierUtil _imageArray _index _image _image3)
  this)




