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
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Point.rkt"
  "../../../../java/awt/Graphics2D.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImagesRatioUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImagesRatioUtil")
    (field [f_logUtil JR.null])
    (field [f_imageUtil JR.null])
    (define/public (jm_isEqual_2 _bufferedImageArray _totalImages)
    (let ([_end JR.null][_ratio JR.null][_index JR.null])
      (let/ec jreturn
        (set! _end _totalImages)
        (when (< (JR.length _bufferedImageArray) _totalImages)
            (begin
            (set! _end (JR.length _bufferedImageArray))))
        (set! _ratio (JR.fdiv (JR.toDouble (JR.send (vector-ref _bufferedImageArray 0) jm_getWidth_0)) (JR.toDouble (JR.send (vector-ref _bufferedImageArray 0) jm_getHeight_0))))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index _end)
                (let/ec jcontinue
            (when (not (= _ratio (JR.fdiv (JR.toDouble (JR.send (vector-ref _bufferedImageArray _index) jm_getWidth_0)) (JR.toDouble (JR.send (vector-ref _bufferedImageArray _index) jm_getHeight_0)))))
                (begin
                (jreturn #f))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_getAverage_2 _bufferedImageArray _totalImages)
    (let ([_ratio JR.null][_end JR.null][_index JR.null])
      (let/ec jreturn
        (set! _ratio 0.0)
        (set! _end _totalImages)
        (when (< (JR.length _bufferedImageArray) _totalImages)
            (begin
            (set! _end (JR.length _bufferedImageArray))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _end)
                (let/ec jcontinue
            (set! _ratio (+ _ratio (JR.fdiv (JR.toDouble (JR.send (vector-ref _bufferedImageArray _index) jm_getWidth_0)) (JR.toDouble (JR.send (vector-ref _bufferedImageArray _index) jm_getHeight_0))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.fdiv (JR.toDouble _ratio) (JR.toDouble _end))))))
    (define/public (jm_fudge_2 _bufferedImage _ratio)
    (let ([_imageRatio JR.null][_point JR.null][_newHeight JR.null][_newWidth JR.null][_commonLabels JR.null][_newBufferedImage JR.null][_g JR.null][_firstColumnBufferedImage JR.null][_lastColumnBufferedImage JR.null][_index JR.null][_firstRowBufferedImage JR.null][_lastRowBufferedImage JR.null])
      (let/ec jreturn
        (set! _imageRatio (JR.fdiv (JR.toDouble (JR.send _bufferedImage jm_getWidth_0)) (JR.toDouble (JR.send _bufferedImage jm_getHeight_0))))
        (set! _point (Point.jnew_0))
        (set! _newHeight (JR.send _bufferedImage jm_getHeight_0))
        (set! _newWidth (JR.send _bufferedImage jm_getWidth_0))
        (if (> _ratio _imageRatio)
            (begin
            (set! _newWidth (JR.castIntegral 'INT (* (JR.toDouble (JR.send _bufferedImage jm_getHeight_0)) _ratio)))
            (JR.set-field! f_x _point (JR.idiv (JR.i32 (- _newWidth (JR.send _bufferedImage jm_getWidth_0))) 2)))
            (begin
            (set! _newHeight (JR.castIntegral 'INT (JR.fdiv (JR.toDouble (JR.send _bufferedImage jm_getWidth_0)) _ratio)))
            (JR.set-field! f_y _point (JR.idiv (JR.i32 (- _newHeight (JR.send _bufferedImage jm_getHeight_0))) 2))))
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.get-field f_WIDTH_LABEL _commonLabels) (JR.str (JR.send _bufferedImage jm_getWidth_0))) " newWidth: ") (JR.str _newWidth)) (JR.get-field f_HEIGHT_LABEL _commonLabels)) (JR.str (JR.send _bufferedImage jm_getHeight_0))) " newHeight: ") (JR.str _newHeight)) " needed ratio: ") (JR.float (JR.fdiv (JR.toDouble _newWidth) (JR.toDouble _newHeight)))) this "fudge")
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_create_2 _newWidth _newHeight))
        (set! _g (JR.send _newBufferedImage jm_createGraphics_0))
        (when (> (JR.get-field f_x _point) 0)
            (begin
            (set! _firstColumnBufferedImage (JR.send _bufferedImage jm_getSubimage_4 0 0 1 (JR.send _bufferedImage jm_getHeight_0)))
            (set! _lastColumnBufferedImage (JR.send _bufferedImage jm_getSubimage_4 (JR.i32 (- (JR.send _bufferedImage jm_getWidth_0) 1)) 0 1 (JR.send _bufferedImage jm_getHeight_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Draw some columns to fill in gap" this "fudge")
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_x _point))
                    (let/ec jcontinue
                (JR.send _g jm_drawImage_4 _firstColumnBufferedImage _index 0 JR.null)
                (JR.send _g jm_drawImage_4 _lastColumnBufferedImage (JR.i32 (- _newWidth _index)) 0 JR.null))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (when (> (JR.get-field f_y _point) 0)
            (begin
            (set! _firstRowBufferedImage (JR.send _bufferedImage jm_getSubimage_4 0 0 (JR.send _bufferedImage jm_getWidth_0) 1))
            (set! _lastRowBufferedImage (JR.send _bufferedImage jm_getSubimage_4 0 (JR.i32 (- (JR.send _bufferedImage jm_getHeight_0) 1)) (JR.send _bufferedImage jm_getWidth_0) 1))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Draw some rows to fill in gap" this "fudge")
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_y _point))
                    (let/ec jcontinue
                (JR.send _g jm_drawImage_4 _firstRowBufferedImage 0 _index JR.null)
                (JR.send _g jm_drawImage_4 _lastRowBufferedImage 0 (JR.i32 (- _newHeight _index)) JR.null))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (JR.send _g jm_drawImage_6 _bufferedImage (JR.get-field f_x _point) (JR.get-field f_y _point) (JR.send _bufferedImage jm_getWidth_0) (JR.send _bufferedImage jm_getHeight_0) JR.null)
        (jreturn _newBufferedImage))))
    (define/public (jm_fudge_3 _bufferedImageArray _totalImages _ratio)
    (let ([_end JR.null][_fudgedBufferedImageArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _end _totalImages)
        (when (< (JR.length _bufferedImageArray) _totalImages)
            (begin
            (set! _end (JR.length _bufferedImageArray))))
        (set! _fudgedBufferedImageArray (JR.newArray JR.null _end))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _end)
                (let/ec jcontinue
            (vector-set! _fudgedBufferedImageArray _index (JR.send this jm_fudge_2 (vector-ref _bufferedImageArray _index) _ratio)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _fudgedBufferedImageArray))))))
(define (ImagesRatioUtil.jclassValue) ImagesRatioUtil%)
(JR.registerType "ImagesRatioUtil" ImagesRatioUtil%)

(define ImagesRatioUtil.jcell_instance 'jnone)
(define (ImagesRatioUtil.jstatic_instance)
  (when (eq? ImagesRatioUtil.jcell_instance 'jnone) (set! ImagesRatioUtil.jcell_instance (ImagesRatioUtil.jnew_0)))
  ImagesRatioUtil.jcell_instance)
(define (ImagesRatioUtil.jsetstatic_instance value) (set! ImagesRatioUtil.jcell_instance value))

(define (ImagesRatioUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImagesRatioUtil.jnew_0)
  (define this (new ImagesRatioUtil% [jclass "ImagesRatioUtil"]))
  (ImagesRatioUtil.jinit_0 this)
  this)

(define (ImagesRatioUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImagesRatioUtil.jstatic_instance)))))



