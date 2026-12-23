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
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/InputStream.rkt"
  "../../../../org/allbinary/image/ImageCache.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../org/allbinary/device/NullGL10.rkt" (NullGL10.jstatic_NULL_GL10)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/renderer/AllBinaryRendererBase3.rkt" (AllBinaryRendererBase3.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/PreResourceImageUtil.rkt" (PreResourceImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/SynchObject.rkt" (SynchObject.jnew_0)])
(lazy-require ["./OpenGLESImage.rkt" (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/image/ImageCache.rkt"))

;ImageCacheOpenGLESJavaLibrary
(define OpenGLImageCache%
  (class ImageCache%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLImageCache")
    (field [f_imageCache JR.null])
    (field [f_preResourceImageUtil JR.null])
    (field [f_gl JR.null])
    (field [f_list JR.null])
    (field [f_renderer JR.null])
    (define/override (jm_addListener_1 _renderer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_renderer this _renderer))))
    (define/public (jm_update_1 _gl)
    (let ([_openGLESImage JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_gl this _gl)
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_list this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _openGLESImage (vector-ref (JR.get-field f_objectArray (JR.get-field f_list this)) _index))
                (when (not (eq? _openGLESImage (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)))
                    (begin
                    (JR.send _openGLESImage jm_set_1 _gl))))
                    (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
    (define/override (jm_createImage_3 _caller _width _height)
    (let ([_textureSize JR.null][_image2 JR.null][_image JR.null])
      (let/ec jreturn
        (set! _textureSize _width)
        (when (> _height _width)
            (begin
            (set! _textureSize _height)))
        (let/ec jbreak (let jloop () (when (not (= (remainder _textureSize 4) 0))
                (let/ec jcontinue
            (set! _textureSize (JR.i32 (+ _textureSize 1)))) (jloop))))
        (set! _width _textureSize)
        (set! _height _textureSize)
        (set! _image2 (JR.send (JR.get-field f_imageCache this) jm_get_3 _caller _width _height))
        (set! _image (JR.send (JR.get-field f_preResourceImageUtil this) jm_encapsulate_1 _image2))
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (when (not (eq? _image (NullImage.jstatic_NULL_IMAGE)))
                (begin
                (JR.send (JR.get-field f_list this) jm_add_1 _image)))))
        (jreturn _image))))
    (define/override (jm_createImageFromInputStream_2 _key _inputStream)
    (let ([_cachedImage JR.null][_image JR.null])
      (let/ec jreturn
        (set! _cachedImage (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 _key))
        (set! _image (JR.send (JR.get-field f_preResourceImageUtil this) jm_encapsulate_1 _cachedImage))
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (when (not (eq? _image (NullImage.jstatic_NULL_IMAGE)))
                (begin
                (JR.send (JR.get-field f_list this) jm_add_1 _image)))))
        (jreturn _image))))
    (define/public (jm_getGlP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gl this)))))
    (define/override (jm_init_1 _image)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)))])
            (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
                (when (JR.send (JR.get-field f_list this) jm_contains_1 _image)
                    (begin
                    (raise (JR.newException "RuntimeException"))))
                (JR.send (JR.get-field f_list this) jm_add_1 _image)))
            (JR.send (JR.get-field f_renderer this) jm_add_1 _image)))))))
(define (OpenGLImageCache.jclassValue) OpenGLImageCache%)
(JR.registerType "OpenGLImageCache" OpenGLImageCache%)

(JR.registerClass! OpenGLImageCache% ImageCache% #f)

(define (OpenGLImageCache.jinit_0 this)
  (ImageCache.jinit_0 this)
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_preResourceImageUtil this (PreResourceImageUtil.jm_getInstance_0))
    (set-field! f_gl this (NullGL10.jstatic_NULL_GL10))
    (set-field! f_lock this (SynchObject.jnew_0))
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (set-field! f_renderer this (AllBinaryRendererBase3.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (OpenGLImageCache.jnew_0)
  (JR.clinitChain ImageCache%)
  (define this (new OpenGLImageCache% [jclass "OpenGLImageCache"]))
  (OpenGLImageCache.jinit_0 this)
  this)



