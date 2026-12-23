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
;; package org.allbinary.media.image.analysis

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/Color.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/color/ColorCacheFactory.rkt" (ColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageAnalysisResults.rkt" (ImageAnalysisResults.jnew_0)])
(provide (all-defined-out))

(define ImageAnalysis%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.analysis.ImageAnalysis")
    (field [f_logUtil JR.null])
    (define/public (jm_process_2 _bufferedImageArray _colorRangeInterface)
    (let ([_commonStrings JR.null][_imageAnalysisResultsArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) (JR.send _colorRangeInterface jm_toString_0)) this (JR.get-field f_PROCESS _commonStrings))
        (set! _imageAnalysisResultsArray (JR.newArray JR.null (JR.length _bufferedImageArray)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                (let/ec jcontinue
            (vector-set! _imageAnalysisResultsArray _index (ImageAnalysis.jm_process_2 (vector-ref _bufferedImageArray _index) _colorRangeInterface)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _imageAnalysisResultsArray))))))
(define (ImageAnalysis.jclassValue) ImageAnalysis%)
(JR.registerType "ImageAnalysis" ImageAnalysis%)

(define ImageAnalysis.jcell_instance 'jnone)
(define (ImageAnalysis.jstatic_instance)
  (when (eq? ImageAnalysis.jcell_instance 'jnone) (set! ImageAnalysis.jcell_instance (ImageAnalysis.jnew_0)))
  ImageAnalysis.jcell_instance)
(define (ImageAnalysis.jsetstatic_instance value) (set! ImageAnalysis.jcell_instance value))

(define (ImageAnalysis.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageAnalysis.jnew_0)
  (define this (new ImageAnalysis% [jclass "ImageAnalysis"]))
  (ImageAnalysis.jinit_0 this)
  this)

(define (ImageAnalysis.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageAnalysis.jstatic_instance)))))

(define (ImageAnalysis.jm_process_2 _bufferedImage _colorRangeInterface)
    (let ([_imageAnalysisResults JR.null][_redTotal JR.null][_greenTotal JR.null][_blueTotal JR.null][_keyInteger JR.null][_colorCacheable JR.null][_color JR.null][_indexX JR.null][_indexY JR.null][_totalPixels JR.null][_colorAverage JR.null])
      (let/ec jreturn
        (set! _imageAnalysisResults (ImageAnalysisResults.jnew_0))
        (set! _redTotal 0)
        (set! _greenTotal 0)
        (set! _blueTotal 0)
        (begin
            (set! _indexY 0)
            (let/ec jbreak (let jloop () (when (< _indexY (JR.send _bufferedImage jm_getHeight_0))
                (let/ec jcontinue
            (begin
                (set! _indexX 0)
                (let/ec jbreak (let jloop () (when (< _indexX (JR.send _bufferedImage jm_getWidth_0))
                    (let/ec jcontinue
                (set! _keyInteger (Integer.jm_valueOf_1 (JR.send _bufferedImage jm_getRGB_2 _indexX _indexY)))
                (set! _colorCacheable (JR.send (ColorCacheFactory.jm_getInstance_0) jm_get_1 _keyInteger))
                (set! _color (JR.send _colorCacheable jm_getColor_0))
                (ImageAnalysis.jm_processColorRangeResults_3 _imageAnalysisResults _colorRangeInterface _color)
                (ImageAnalysis.jm_processImageColorResults_3 (JR.send _imageAnalysisResults jm_getImageColorResults_0) _colorRangeInterface _color)
                (set! _redTotal (JR.i64 (+ _redTotal (JR.send _color jm_getRed_0))))
                (set! _greenTotal (JR.i64 (+ _greenTotal (JR.send _color jm_getGreen_0))))
                (set! _blueTotal (JR.i64 (+ _blueTotal (JR.send _color jm_getBlue_0)))))
                    (set! _indexX (JR.i32 (+ _indexX 1))) (jloop))))))
                (set! _indexY (JR.i32 (+ _indexY 1))) (jloop)))))
        (set! _totalPixels (JR.send (JR.send _imageAnalysisResults jm_getImageColorRangeResults_0) jm_getTotalPixelsChecked_0))
        (set! _colorAverage (JR.send (JR.send _imageAnalysisResults jm_getImageColorResults_0) jm_getColorAverage_0))
        (JR.send _colorAverage jm_setAvgRed_1 (JR.f32 (JR.fdiv (JR.f32 _redTotal) (JR.f32 _totalPixels))))
        (JR.send _colorAverage jm_setAvgGreen_1 (JR.f32 (JR.fdiv (JR.f32 _greenTotal) (JR.f32 _totalPixels))))
        (JR.send _colorAverage jm_setAvgBlue_1 (JR.f32 (JR.fdiv (JR.f32 _blueTotal) (JR.f32 _totalPixels))))
        (jreturn _imageAnalysisResults))))

(define (ImageAnalysis.jm_processColorRangeResults_3 _imageAnalysisResults _colorRangeInterface _color)
    (let ()
      (let/ec jreturn
        (if (JR.send _colorRangeInterface jm_isInRange_1 _color)
            (begin
            (JR.send (JR.send _imageAnalysisResults jm_getImageColorRangeResults_0) jm_addMatchingPixelsChecked_0))
            (begin
            (void)))
        (JR.send (JR.send _imageAnalysisResults jm_getImageColorRangeResults_0) jm_addTotalPixelsChecked_0))))

(define (ImageAnalysis.jm_processImageColorResults_3 _imageColorResults _colorRangeInterface _color)
    (let ()
      (let/ec jreturn
        (when (< (JR.send _color jm_getRed_0) (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMinRed_0))
            (begin
            (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_setMinRed_1 (JR.send _color jm_getRed_0))))
        (when (< (JR.send _color jm_getGreen_0) (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMinGreen_0))
            (begin
            (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_setMinGreen_1 (JR.send _color jm_getGreen_0))))
        (when (< (JR.send _color jm_getBlue_0) (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMinBlue_0))
            (begin
            (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_setMinBlue_1 (JR.send _color jm_getBlue_0))))
        (when (> (JR.send _color jm_getRed_0) (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMaxRed_0))
            (begin
            (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_setMaxRed_1 (JR.send _color jm_getRed_0))))
        (when (> (JR.send _color jm_getGreen_0) (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMaxGreen_0))
            (begin
            (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_setMaxGreen_1 (JR.send _color jm_getGreen_0))))
        (when (> (JR.send _color jm_getBlue_0) (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMaxBlue_0))
            (begin
            (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_setMaxBlue_1 (JR.send _color jm_getBlue_0)))))))



