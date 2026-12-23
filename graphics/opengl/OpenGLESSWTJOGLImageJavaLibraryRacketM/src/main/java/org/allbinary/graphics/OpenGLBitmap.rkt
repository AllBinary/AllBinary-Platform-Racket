#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/platform/graphics/PlatformBitmapBase.rkt")
(lazy-require ["../../../org/allbinary/DisposalUtil.rkt" (DisposalUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/platform/graphics/PlatformBitmapBase.rkt"))

(define OpenGLBitmap%
  (class PlatformBitmapBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.OpenGLBitmap")
    (field [f_image JR.null])
    (define/override (jm_getImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_image this)))))
    (define/public (jm_getDepth_0)
    (let ([_immutableImage JR.null][_mutableImage JR.null])
      (let/ec jreturn
        (if (JR.send (JR.get-field f_image this) jm_isMutable_0)
            (begin
            (set! _mutableImage (JR.get-field f_image this))
            (jreturn (JR.send _mutableImage jm_getDepth_0)))
            (begin
            (set! _immutableImage (JR.get-field f_image this))
            (jreturn (JR.send _immutableImage jm_getDepth_0)))))))
    (define/public (jm_getPixels_7 _pixels _offset _stride _x _y _width _height)
    (let ([_immutableImage JR.null][_mutableImage JR.null])
      (let/ec jreturn
        (if (JR.send (JR.get-field f_image this) jm_isMutable_0)
            (begin
            (set! _mutableImage (JR.get-field f_image this))
            (JR.send _mutableImage jm_getRGB_7 _pixels _offset _stride _x _y _width _height))
            (begin
            (set! _immutableImage (JR.get-field f_image this))
            (JR.send _immutableImage jm_getRGB_7 _pixels _offset _stride _x _y _width _height))))))
    (define/public (jm_setPixels_7 _pixels _offset _stride _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_image this) jm_setRGB2_7 _pixels _offset _height _x _y _width _height))))
    (define/override (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_image this) jm_getWidth_0)))))
    (define/override (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_image this) jm_getHeight_0)))))
    (define/public (jm_recycle_0)
    (let ()
      (let/ec jreturn
        (JR.send (DisposalUtil.jm_getInstance_0) jm_disposeImage_1 (JR.get-field f_image this)))))))
(define (OpenGLBitmap.jclassValue) OpenGLBitmap%)
(JR.registerType "OpenGLBitmap" OpenGLBitmap%)

(JR.registerClass! OpenGLBitmap% PlatformBitmapBase% #f)

(define (OpenGLBitmap.jinit_1 this _bitmap)
  (PlatformBitmapBase.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_image this _bitmap))))
(define (OpenGLBitmap.jnew_1 _bitmap)
  (JR.clinitChain PlatformBitmapBase%)
  (define this (new OpenGLBitmap% [jclass "OpenGLBitmap"]))
  (OpenGLBitmap.jinit_1 this _bitmap)
  this)



