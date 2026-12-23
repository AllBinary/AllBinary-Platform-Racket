#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/platform/graphics/PlatformBitmapBase.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/platform/graphics/PlatformBitmapBase.rkt"))

(define OpenGLBitmap%
  (class PlatformBitmapBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.OpenGLBitmap")
    (field [f_bitmap JR.null])
    (define/public (jm_getPixels_7 _pixels _offset _stride _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_bitmap this) jm_getPixels_7 _pixels _offset _stride _x _y _width _height))))
    (define/public (jm_setPixels_7 _pixels _offset _stride _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_bitmap this) jm_setPixels_7 _pixels _offset _stride _x _y _width _height))))
    (define/override (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_bitmap this) jm_getWidth_0)))))
    (define/override (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_bitmap this) jm_getHeight_0)))))
    (define/public (jm_recycle_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_bitmap this) jm_recycle_0))))))
(define (OpenGLBitmap.jclassValue) OpenGLBitmap%)
(JR.registerType "OpenGLBitmap" OpenGLBitmap%)

(JR.registerClass! OpenGLBitmap% PlatformBitmapBase% #f)

(define (OpenGLBitmap.jinit_1 this _bitmap)
  (PlatformBitmapBase.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_bitmap this _bitmap))))
(define (OpenGLBitmap.jnew_1 _bitmap)
  (JR.clinitChain PlatformBitmapBase%)
  (define this (new OpenGLBitmap% [jclass "OpenGLBitmap"]))
  (OpenGLBitmap.jinit_1 this _bitmap)
  this)



