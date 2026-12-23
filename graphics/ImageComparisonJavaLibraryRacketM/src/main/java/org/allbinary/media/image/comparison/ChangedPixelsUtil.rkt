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
;; package org.allbinary.media.image.comparison

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/media/image/cache/BufferedImageInfoFactory.rkt" (BufferedImageInfoFactory.jm_getInstance_3)])
(lazy-require ["../../../../../org/allbinary/media/image/cache/BufferedImagePoolSingleton.rkt" (BufferedImagePoolSingleton.jm_getInstance_0)])
(provide (all-defined-out))

(define ChangedPixelsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ChangedPixelsUtil")))
(define (ChangedPixelsUtil.jclassValue) ChangedPixelsUtil%)
(JR.registerType "ChangedPixelsUtil" ChangedPixelsUtil%)

(define ChangedPixelsUtil.jcell_START_X 'jnone)
(define (ChangedPixelsUtil.jstatic_START_X)
  (when (eq? ChangedPixelsUtil.jcell_START_X 'jnone) (set! ChangedPixelsUtil.jcell_START_X 0))
  ChangedPixelsUtil.jcell_START_X)
(define (ChangedPixelsUtil.jsetstatic_START_X value) (set! ChangedPixelsUtil.jcell_START_X value))

(define ChangedPixelsUtil.jcell_START_Y 'jnone)
(define (ChangedPixelsUtil.jstatic_START_Y)
  (when (eq? ChangedPixelsUtil.jcell_START_Y 'jnone) (set! ChangedPixelsUtil.jcell_START_Y 0))
  ChangedPixelsUtil.jcell_START_Y)
(define (ChangedPixelsUtil.jsetstatic_START_Y value) (set! ChangedPixelsUtil.jcell_START_Y value))

(define ChangedPixelsUtil.jcell_OFFSET 'jnone)
(define (ChangedPixelsUtil.jstatic_OFFSET)
  (when (eq? ChangedPixelsUtil.jcell_OFFSET 'jnone) (set! ChangedPixelsUtil.jcell_OFFSET 0))
  ChangedPixelsUtil.jcell_OFFSET)
(define (ChangedPixelsUtil.jsetstatic_OFFSET value) (set! ChangedPixelsUtil.jcell_OFFSET value))

(define ChangedPixelsUtil.jcell_SCAN_SIZE 'jnone)
(define (ChangedPixelsUtil.jstatic_SCAN_SIZE)
  (when (eq? ChangedPixelsUtil.jcell_SCAN_SIZE 'jnone) (set! ChangedPixelsUtil.jcell_SCAN_SIZE 0))
  ChangedPixelsUtil.jcell_SCAN_SIZE)
(define (ChangedPixelsUtil.jsetstatic_SCAN_SIZE value) (set! ChangedPixelsUtil.jcell_SCAN_SIZE value))

(define ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY 'jnone)
(define (ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY)
  (when (eq? ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY 'jnone) (set! ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY (JR.newTypedArray #\I 0 (JR.i32 (* 1800 1600)))))
  ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY)
(define (ChangedPixelsUtil.jsetstatic_CLEAR_INT_ARRAY value) (set! ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY value))

(define (ChangedPixelsUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ChangedPixelsUtil.jnew_0)
  (define this (new ChangedPixelsUtil% [jclass "ChangedPixelsUtil"]))
  (ChangedPixelsUtil.jinit_0 this)
  this)

(define (ChangedPixelsUtil.jm_generateBufferedImageChacheables_1 _imageComparisonInfo)
    (let ([_bufferedImageCacheables JR.null][_originalBufferedImage JR.null][_bufferedImageInfo JR.null][_poolInterface JR.null][_bufferedImageCacheable JR.null][_index JR.null][_vector JR.null][_size JR.null][_pixelDelta JR.null])
      (let/ec jreturn
        (set! _bufferedImageCacheables JR.null)
        (set! _originalBufferedImage (vector-ref (JR.send _imageComparisonInfo jm_getBufferedImages_0) 0))
        (set! _bufferedImageCacheables (JR.newArray JR.null 2))
        (set! _bufferedImageInfo (BufferedImageInfoFactory.jm_getInstance_3 (JR.get-field f_imageWidth _imageComparisonInfo) (JR.get-field f_imageHeight _imageComparisonInfo) (JR.send _originalBufferedImage jm_getType_0)))
        (set! _poolInterface (BufferedImagePoolSingleton.jm_getInstance_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageCacheables))
                (let/ec jcontinue
            (set! _bufferedImageCacheable (JR.send _poolInterface jm_remove_1 _bufferedImageInfo))
            (vector-set! _bufferedImageCacheables _index _bufferedImageCacheable)
            (JR.send (JR.send (vector-ref _bufferedImageCacheables _index) jm_getBufferedImage_0) jm_setRGB_7 (ChangedPixelsUtil.jstatic_START_X) (ChangedPixelsUtil.jstatic_START_Y) (JR.send _bufferedImageInfo jm_getWidth_0) (JR.send _bufferedImageInfo jm_getHeight_0) (ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY) (ChangedPixelsUtil.jstatic_OFFSET) (ChangedPixelsUtil.jstatic_SCAN_SIZE)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _vector (JR.send _imageComparisonInfo jm_getNonMatchingPixelVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _pixelDelta (JR.send _vector jm_get_1 _index))
            (when (JR.null? (JR.send _pixelDelta jm_getColorDelta_0))
                (begin
                (JR.print "ColorDelta")
                (System.jm_exit_1 0)))
            (JR.send (JR.send (vector-ref _bufferedImageCacheables 0) jm_getBufferedImage_0) jm_setRGB_3 (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getX_0) (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getY_0) (JR.send (JR.send _pixelDelta jm_getColorDelta_0) jm_getRgb1_0))
            (JR.send (JR.send (vector-ref _bufferedImageCacheables 1) jm_getBufferedImage_0) jm_setRGB_3 (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getX_0) (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getY_0) (JR.send (JR.send _pixelDelta jm_getColorDelta_0) jm_getRgb2_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _bufferedImageCacheables))))



