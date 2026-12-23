#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/InputStream.rkt"
  "../../../org/allbinary/platform/graphics/PlatformBitmapBaseFactory.rkt")
(lazy-require ["../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createImage_2)])
(lazy-require ["../../../org/allbinary/image/ImageFactory.rkt" (ImageFactory.jm_getInstance_0)])
(lazy-require ["./OpenGLBitmapConfig.rkt" (OpenGLBitmapConfig.jnew_1)])
(lazy-require ["./OpenGLBitmap.rkt" (OpenGLBitmap.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/platform/graphics/PlatformBitmapBaseFactory.rkt"))

(define OpenGLBitmapFactory%
  (class PlatformBitmapBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.OpenGLBitmapFactory")
    (field [f_ARGB_8888 JR.null])
    (define/public (jm_createBitmap_3 _width _height _config)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLBitmap.jnew_1 (Image.jm_createImage_2 _width _height))))))
    (define/public (jm_decodeStream_1 _inputStream)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLBitmap.jnew_1 (JR.send (ImageFactory.jm_getInstance_0) jm_createImageFromInputStream_1 _inputStream))))))
    (define/override (jm_createBitmap_1 _image)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLBitmap.jnew_1 _image)))))))
(define (OpenGLBitmapFactory.jclassValue) OpenGLBitmapFactory%)
(JR.registerType "OpenGLBitmapFactory" OpenGLBitmapFactory%)

(JR.registerClass! OpenGLBitmapFactory% PlatformBitmapBaseFactory% #f)

(define OpenGLBitmapFactory.jcell_instance 'jnone)
(define (OpenGLBitmapFactory.jstatic_instance)
  (JR.clinitChain PlatformBitmapBaseFactory%)
  (when (eq? OpenGLBitmapFactory.jcell_instance 'jnone) (set! OpenGLBitmapFactory.jcell_instance (OpenGLBitmapFactory.jnew_0)))
  OpenGLBitmapFactory.jcell_instance)
(define (OpenGLBitmapFactory.jsetstatic_instance value)
  (JR.clinitChain PlatformBitmapBaseFactory%) (set! OpenGLBitmapFactory.jcell_instance value))

(define (OpenGLBitmapFactory.jinit_0 this)
  (PlatformBitmapBaseFactory.jinit_0 this)
    (set-field! f_ARGB_8888 this (OpenGLBitmapConfig.jnew_1 JR.null))
  (void))
(define (OpenGLBitmapFactory.jnew_0)
  (JR.clinitChain PlatformBitmapBaseFactory%)
  (define this (new OpenGLBitmapFactory% [jclass "OpenGLBitmapFactory"]))
  (OpenGLBitmapFactory.jinit_0 this)
  this)

(define (OpenGLBitmapFactory.jm_getInstance_0)
  (JR.clinitChain PlatformBitmapBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLBitmapFactory.jstatic_instance)))))



