#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2023 AllBinary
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
(lazy-require ["../../../../org/allbinary/image/GameFeatureImageCacheFactory.rkt" (GameFeatureImageCacheFactory.jm_getInstance_0)])
(lazy-require ["./ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageJ2MEScaleUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageJ2MEScaleUtil")
    (define/public (jm_scaleArray_3 _images _width _height)
    (let ([_image JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _images))
                (let/ec jcontinue
            (set! _image (vector-ref _images _index))
            (vector-set! _images _index (JR.send (ImageScaleUtil.jm_getInstance_0) jm_createImage2_7 (GameFeatureImageCacheFactory.jm_getInstance_0) _image (JR.f32 (/ (JR.f32 _width) 2.0)) (JR.f32 (JR.send _image jm_getWidth_0)) (JR.f32 _height) (JR.f32 (JR.send _image jm_getHeight_0)) #f)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _images))))
    (define/public (jm_scale_3 _image _width _height)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (ImageScaleUtil.jm_getInstance_0) jm_createImage2_7 (GameFeatureImageCacheFactory.jm_getInstance_0) _image (JR.f32 _width) (JR.f32 (JR.send _image jm_getWidth_0)) (JR.f32 _height) (JR.f32 (JR.send _image jm_getHeight_0)) #f)))))))
(define (ImageJ2MEScaleUtil.jclassValue) ImageJ2MEScaleUtil%)
(JR.registerType "ImageJ2MEScaleUtil" ImageJ2MEScaleUtil%)

(define ImageJ2MEScaleUtil.jcell_instance 'jnone)
(define (ImageJ2MEScaleUtil.jstatic_instance)
  (when (eq? ImageJ2MEScaleUtil.jcell_instance 'jnone) (set! ImageJ2MEScaleUtil.jcell_instance (ImageJ2MEScaleUtil.jnew_0)))
  ImageJ2MEScaleUtil.jcell_instance)
(define (ImageJ2MEScaleUtil.jsetstatic_instance value) (set! ImageJ2MEScaleUtil.jcell_instance value))

(define (ImageJ2MEScaleUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ImageJ2MEScaleUtil.jnew_0)
  (define this (new ImageJ2MEScaleUtil% [jclass "ImageJ2MEScaleUtil"]))
  (ImageJ2MEScaleUtil.jinit_0 this)
  this)

(define (ImageJ2MEScaleUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageJ2MEScaleUtil.jstatic_instance)))))



