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
  "../../../../java/awt/Graphics2D.rkt"
  "../../../../java/awt/Image.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["./ImageJ2SEUtil.rkt" (ImageJ2SEUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageJ2SERotationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageJ2SERotationUtil")
    (field [f_imageUtil JR.null])
    (field [f_imageJ2SEUtil JR.null])
    (field [f_TWO_PIE 0.0])
    (define/public (jm_getRotatedImage_2 _bufferedImage _totalAngle)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getRotatedImageRadians_2 _bufferedImage (/ (* (JR.get-field f_TWO_PIE this) (JR.toDouble _totalAngle)) 360.0))))))
    (define/public (jm_getRotatedImageRadians_2 _bufferedImage _radians)
    (let ([_newBufferedImage JR.null])
      (let/ec jreturn
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_create_2 (JR.send _bufferedImage jm_getWidth_1 JR.null) (JR.send _bufferedImage jm_getHeight_1 JR.null)))
        (jreturn (JR.send this jm_drawRotatedImageRadians_4 _bufferedImage _newBufferedImage (JR.send _newBufferedImage jm_createGraphics_0) _radians)))))
    (define/public (jm_drawRotatedImageRadians_4 _bufferedImage _newBufferedImage _g _radians)
    (let ()
      (let/ec jreturn
        (JR.send _g jm_rotate_3 _radians (JR.idiv (JR.send _newBufferedImage jm_getWidth_1 JR.null) 2) (JR.idiv (JR.send _newBufferedImage jm_getHeight_1 JR.null) 2))
        (JR.send _g jm_drawImage_6 _bufferedImage 0 0 (JR.send _bufferedImage jm_getWidth_1 JR.null) (JR.send _bufferedImage jm_getHeight_1 JR.null) JR.null)
        (JR.send _g jm_dispose_0)
        (jreturn _newBufferedImage))))
    (define/public (jm_rotateImage_3 _bufferedImage _newBufferedImage _totalAngle)
    (let ([_g JR.null])
      (let/ec jreturn
        (set! _g (JR.send _newBufferedImage jm_createGraphics_0))
        (JR.send _g jm_setBackground_1 (JR.get-field f_TRANSPARENT_COLOR (JR.get-field f_imageJ2SEUtil this)))
        (JR.send _g jm_clearRect_4 0 0 (JR.send _newBufferedImage jm_getWidth_0) (JR.send _newBufferedImage jm_getHeight_0))
        (jreturn (JR.send this jm_drawRotatedImageRadians_4 _bufferedImage _newBufferedImage _g (/ (* (JR.get-field f_TWO_PIE this) (JR.toDouble _totalAngle)) 360.0))))))
    (define/public (jm_createRotatedImage_3 _bufferedImage _newBufferedImage _totalAngle)
    (let ([_g JR.null])
      (let/ec jreturn
        (set! _g (JR.send _newBufferedImage jm_createGraphics_0))
        (jreturn (JR.send this jm_drawRotatedImageRadians_4 _bufferedImage _newBufferedImage _g (/ (* (JR.get-field f_TWO_PIE this) (JR.toDouble _totalAngle)) 360.0))))))
    (define/public (jm_getRotatedImages_3 _bufferedImage _numberOfFrames _totalAngle)
    (let ([_bufferedImageArray JR.null][_arc JR.null][_size JR.null][_radians JR.null][_index JR.null])
      (let/ec jreturn
        (set! _bufferedImageArray (JR.newArray JR.null _numberOfFrames))
        (set! _arc (/ (* (JR.get-field f_TWO_PIE this) (JR.toDouble _totalAngle)) 360.0))
        (set! _size (JR.length _bufferedImageArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _radians (* (JR.fdiv _arc (JR.toDouble _size)) (JR.toDouble _index)))
            (vector-set! _bufferedImageArray _index (JR.send this jm_getRotatedImageRadians_2 _bufferedImage _radians)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _bufferedImageArray))))
    (define/public (jm_createSpriteImage_1 _bufferedImageArray)
    (let ([_columns JR.null][_rows JR.null][_size JR.null][_firstBufferedImage JR.null][_bufferedImage JR.null][_g JR.null][_columnIndex JR.null][_rowIndex JR.null][_nextBufferedImage JR.null][_index JR.null])
      (let/ec jreturn
        (set! _columns 9)
        (set! _rows 0)
        (set! _size (JR.length _bufferedImageArray))
        (when (< _size _columns)
            (begin
            (set! _columns _size)))
        (set! _rows (JR.idiv _size _columns))
        (when (not (= (JR.irem _size _columns) 0))
            (begin
            (set! _rows (JR.i32 (+ _rows 1)))))
        (set! _firstBufferedImage (vector-ref _bufferedImageArray 0))
        (set! _bufferedImage (JR.send (JR.get-field f_imageUtil this) jm_create_2 (JR.i32 (* (JR.send _firstBufferedImage jm_getWidth_1 JR.null) _columns)) (JR.i32 (* (JR.send _firstBufferedImage jm_getHeight_1 JR.null) _rows))))
        (set! _g (JR.send _bufferedImage jm_createGraphics_0))
        (set! _columnIndex 0)
        (set! _rowIndex 0)
        (set! _nextBufferedImage JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (and (not (= (JR.idiv _index 9) 0)) (= (remainder _index 9) 0))
                (begin
                (set! _rowIndex (JR.i32 (+ _rowIndex 1)))
                (set! _columnIndex 0)))
            (set! _nextBufferedImage (vector-ref _bufferedImageArray _index))
            (JR.send _g jm_drawImage_6 _nextBufferedImage (JR.i32 (* (JR.send _nextBufferedImage jm_getWidth_1 JR.null) _columnIndex)) (JR.i32 (* (JR.send _nextBufferedImage jm_getHeight_1 JR.null) _rowIndex)) (JR.send _nextBufferedImage jm_getWidth_1 JR.null) (JR.send _nextBufferedImage jm_getHeight_1 JR.null) JR.null)
            (set! _columnIndex (JR.i32 (+ _columnIndex 1))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _g jm_dispose_0)
        (jreturn _bufferedImage))))))
(define (ImageJ2SERotationUtil.jclassValue) ImageJ2SERotationUtil%)
(JR.registerType "ImageJ2SERotationUtil" ImageJ2SERotationUtil%)

(define ImageJ2SERotationUtil.jcell_instance 'jnone)
(define (ImageJ2SERotationUtil.jstatic_instance)
  (when (eq? ImageJ2SERotationUtil.jcell_instance 'jnone) (set! ImageJ2SERotationUtil.jcell_instance (ImageJ2SERotationUtil.jnew_0)))
  ImageJ2SERotationUtil.jcell_instance)
(define (ImageJ2SERotationUtil.jsetstatic_instance value) (set! ImageJ2SERotationUtil.jcell_instance value))

(define (ImageJ2SERotationUtil.jinit_0 this)
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
    (set-field! f_imageJ2SEUtil this (ImageJ2SEUtil.jm_getInstance_0))
    (set-field! f_TWO_PIE this (* 2.0 (Math.jstatic_PI)))
    (let ()
      (let/ec jreturn (void))))
(define (ImageJ2SERotationUtil.jnew_0)
  (define this (new ImageJ2SERotationUtil% [jclass "ImageJ2SERotationUtil"]))
  (ImageJ2SERotationUtil.jinit_0 this)
  this)

(define (ImageJ2SERotationUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageJ2SERotationUtil.jstatic_instance)))))



