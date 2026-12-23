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
(lazy-require ["../../../../android/graphics/Canvas.rkt" (Canvas.jnew_0)])
(lazy-require ["../../../../android/graphics/Color.rkt" (Color.jstatic_TRANSPARENT)])
(provide (all-defined-out))

(define AndroidImageUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.AndroidImageUtil")
    (define/public (jm_paintBitmap_3 _bitmap _originalBitmap _paint)
    (let ([_canvas JR.null])
      (let/ec jreturn
        (JR.send _bitmap jm_eraseColor_1 (Color.jstatic_TRANSPARENT))
        (set! _canvas (Canvas.jnew_0))
        (JR.send _canvas jm_setBitmap_1 _bitmap)
        (JR.send _canvas jm_drawBitmap_4 _originalBitmap (JR.f32 0.0) (JR.f32 0.0) _paint))))
    (define/public (jm_paint_3 _image _originalImage _paint)
    (let ([_androidImage JR.null][_canvas JR.null][_originalAndroidImage JR.null])
      (let/ec jreturn
        (set! _androidImage _image)
        (JR.send (JR.send _androidImage jm_getBitmap_0) jm_eraseColor_1 (Color.jstatic_TRANSPARENT))
        (set! _canvas (JR.send _androidImage jm_getCanvas_0))
        (set! _originalAndroidImage _originalImage)
        (JR.send _canvas jm_drawBitmap_4 (JR.send _originalAndroidImage jm_getBitmap_0) (JR.f32 0.0) (JR.f32 0.0) _paint))))
    (define/public (jm_rotate_4 _image _originalImage _matrix _paint)
    (let ([_androidImage JR.null][_canvas JR.null][_originalAndroidImage JR.null])
      (let/ec jreturn
        (set! _androidImage _image)
        (JR.send (JR.send _androidImage jm_getBitmap_0) jm_eraseColor_1 (Color.jstatic_TRANSPARENT))
        (set! _canvas (JR.send _androidImage jm_getCanvas_0))
        (JR.send _canvas jm_concat_1 _matrix)
        (set! _originalAndroidImage _originalImage)
        (JR.send _canvas jm_drawBitmap_4 (JR.send _originalAndroidImage jm_getBitmap_0) (JR.f32 0.0) (JR.f32 0.0) _paint))))))
(define (AndroidImageUtil.jclassValue) AndroidImageUtil%)
(JR.registerType "AndroidImageUtil" AndroidImageUtil%)

(define AndroidImageUtil.jcell_instance 'jnone)
(define (AndroidImageUtil.jstatic_instance)
  (when (eq? AndroidImageUtil.jcell_instance 'jnone) (set! AndroidImageUtil.jcell_instance (AndroidImageUtil.jnew_0)))
  AndroidImageUtil.jcell_instance)
(define (AndroidImageUtil.jsetstatic_instance value) (set! AndroidImageUtil.jcell_instance value))

(define (AndroidImageUtil.jinit_0 this)
  (void))
(define (AndroidImageUtil.jnew_0)
  (define this (new AndroidImageUtil% [jclass "AndroidImageUtil"]))
  (AndroidImageUtil.jinit_0 this)
  this)

(define (AndroidImageUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AndroidImageUtil.jstatic_instance)))))



