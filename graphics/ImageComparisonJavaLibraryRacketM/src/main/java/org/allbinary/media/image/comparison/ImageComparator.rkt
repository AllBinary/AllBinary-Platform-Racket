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
  "../../../../../java/awt/Color.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/lang/Integer.rkt"
  "../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/ColorCacheFactory.rkt" (ColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/image/comparison/pixel/PixelDeltaFactory.rkt" (PixelDeltaFactory.jm_getInstance_4)])
(lazy-require ["./ImageComparisonResult.rkt" (ImageComparisonResult.jnew_6)])
(provide (all-defined-out))

(define ImageComparator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ImageComparator")
    (field [f_imageComparatorConstraintsInterface JR.null])
    (define/public (jm_process_2 _imageComparisonInfo _point)
    (let ([_isCollsionWithAvoidRectangles JR.null][_rgb1 JR.null][_rgb2 JR.null][_automaticCacheInterface JR.null][_colorInteger JR.null][_colorCacheable JR.null][_color JR.null][_colorInteger2 JR.null][_colorCacheable2 JR.null][_color2 JR.null])
      (let/ec jreturn
        (set! _isCollsionWithAvoidRectangles (JR.send (JR.get-field f_imageComparatorConstraintsInterface this) jm_isCollisionWithAvoidRectangles_1 _point))
        (if (not _isCollsionWithAvoidRectangles)
            (begin
            (set! _rgb1 (JR.send (vector-ref (JR.send _imageComparisonInfo jm_getBufferedImages_0) 0) jm_getRGB_2 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0)))
            (set! _rgb2 (JR.send (vector-ref (JR.send _imageComparisonInfo jm_getBufferedImages_0) 1) jm_getRGB_2 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0)))
            (set! _automaticCacheInterface (ColorCacheFactory.jm_getInstance_0))
            (set! _colorInteger (Integer.jm_valueOf_1 _rgb1))
            (set! _colorCacheable (JR.send _automaticCacheInterface jm_get_1 _colorInteger))
            (set! _color (JR.send _colorCacheable jm_getColor_0))
            (set! _colorInteger2 (Integer.jm_valueOf_1 _rgb2))
            (set! _colorCacheable2 (JR.send _automaticCacheInterface jm_get_1 _colorInteger))
            (set! _color2 (JR.send _colorCacheable jm_getColor_0))
            (when (or (JR.send (JR.get-field f_imageComparatorConstraintsInterface this) jm_isColorAllowed_3 0 _point _color) (JR.send (JR.get-field f_imageComparatorConstraintsInterface this) jm_isColorAllowed_3 1 _point _color2))
                (begin
                (if (<= (JR.i32 (abs (JR.i32 (- _rgb1 _rgb2)))) (JR.send _imageComparisonInfo jm_getTolerance_0))
                    (begin
                    (JR.update! (JR.get-field f_pixelsThatMatch _imageComparisonInfo) jold (JR.i32 (+ jold 1))))
                    (begin
                    (JR.send _imageComparisonInfo jm_add_1 (PixelDeltaFactory.jm_getInstance_4 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0) _rgb1 _rgb2)))))))
            (begin
            (JR.update! (JR.get-field f_pixelsIgnored _imageComparisonInfo) jold (JR.i32 (+ jold 1))))))))
    (define/public (jm_compare_5 _bufferedImage1 _bufferedImage2 _frameOne _frameTwo _tolerance)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_compare_6 _bufferedImage1 _bufferedImage2 _frameOne _frameTwo _tolerance (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_compare_6 _bufferedImage1 _bufferedImage2 _frameOne _frameTwo _tolerance _name)
    (let ([_imageComparisonInfo JR.null][_indexX JR.null][_indexY JR.null])
      (let/ec jreturn
        (when (or (JR.null? _bufferedImage1) (JR.null? _bufferedImage2))
            (begin
            (raise (JR.newException "Exception" "Input images must not be null."))))
        (set! _imageComparisonInfo (ImageComparisonResult.jnew_6 _name _bufferedImage1 _bufferedImage2 _frameOne _frameTwo _tolerance))
        (begin
            (set! _indexY 0)
            (let/ec jbreak (let jloop () (when (< _indexY (JR.get-field f_imageHeight _imageComparisonInfo))
                (let/ec jcontinue
            (begin
                (set! _indexX 0)
                (let/ec jbreak (let jloop () (when (< _indexX (JR.get-field f_imageWidth _imageComparisonInfo))
                    (let/ec jcontinue
                (JR.send this jm_process_2 _imageComparisonInfo (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 _indexX _indexY))
                (when (> (JR.send (JR.send _imageComparisonInfo jm_getNonMatchingPixelVector_0) jm_size_0) (JR.send (JR.get-field f_imageComparatorConstraintsInterface this) jm_getMaxNonMatchingPixelDeltas_0))
                    (begin
                    (jbreak (void)))))
                    (set! _indexX (JR.i32 (+ _indexX 1))) (jloop))))))
                (set! _indexY (JR.i32 (+ _indexY 1))) (jloop)))))
        (jreturn _imageComparisonInfo))))))
(define (ImageComparator.jclassValue) ImageComparator%)
(JR.registerType "ImageComparator" ImageComparator%)

(define (ImageComparator.jinit_1 this _imageComparatorConstraintsInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageComparatorConstraintsInterface this _imageComparatorConstraintsInterface))))
(define (ImageComparator.jnew_1 _imageComparatorConstraintsInterface)
  (define this (new ImageComparator% [jclass "ImageComparator"]))
  (ImageComparator.jinit_1 this _imageComparatorConstraintsInterface)
  this)



