#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Graphics2D.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define BufferedImageUtil2%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.BufferedImageUtil2")
    (field [f_imageUtil JR.null])
    (define/public (jm_createSpriteImage_1 _bufferedImageArray)
    (let ([_columns JR.null][_max JR.null][_rows JR.null][_bufferedImage JR.null][_g JR.null][_columnIndex JR.null][_rowIndex JR.null][_index JR.null])
      (let/ec jreturn
        (set! _columns (JR.length _bufferedImageArray))
        (set! _max _columns)
        (set! _rows 0)
        (when (< (JR.length _bufferedImageArray) _columns)
            (begin
            (set! _columns (JR.length _bufferedImageArray))))
        (set! _rows (JR.idiv (JR.length _bufferedImageArray) _columns))
        (when (not (= (JR.irem (JR.length _bufferedImageArray) _columns) 0))
            (begin
            (set! _rows (JR.i32 (+ _rows 1)))))
        (set! _bufferedImage (JR.send (JR.get-field f_imageUtil this) jm_create_2 (JR.i32 (* (JR.send (vector-ref _bufferedImageArray 0) jm_getWidth_1 JR.null) _columns)) (JR.i32 (* (JR.send (vector-ref _bufferedImageArray 0) jm_getHeight_1 JR.null) _rows))))
        (set! _g (JR.send _bufferedImage jm_createGraphics_0))
        (set! _columnIndex 0)
        (set! _rowIndex 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                (let/ec jcontinue
            (when (and (not (= (JR.idiv _index _max) 0)) (= (JR.irem _index _max) 0))
                (begin
                (set! _rowIndex (JR.i32 (+ _rowIndex 1)))
                (set! _columnIndex 0)))
            (JR.send _g jm_drawImage_6 (vector-ref _bufferedImageArray _index) (JR.i32 (* (JR.send (vector-ref _bufferedImageArray _index) jm_getWidth_1 JR.null) _columnIndex)) (JR.i32 (* (JR.send (vector-ref _bufferedImageArray _index) jm_getHeight_1 JR.null) _rowIndex)) (JR.send (vector-ref _bufferedImageArray _index) jm_getWidth_1 JR.null) (JR.send (vector-ref _bufferedImageArray _index) jm_getHeight_1 JR.null) JR.null)
            (set! _columnIndex (JR.i32 (+ _columnIndex 1))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _g jm_dispose_0)
        (jreturn _bufferedImage))))))
(define (BufferedImageUtil2.jclassValue) BufferedImageUtil2%)
(JR.registerType "BufferedImageUtil2" BufferedImageUtil2%)

(define BufferedImageUtil2.jcell_instance 'jnone)
(define (BufferedImageUtil2.jstatic_instance)
  (when (eq? BufferedImageUtil2.jcell_instance 'jnone) (set! BufferedImageUtil2.jcell_instance (BufferedImageUtil2.jnew_0)))
  BufferedImageUtil2.jcell_instance)
(define (BufferedImageUtil2.jsetstatic_instance value) (set! BufferedImageUtil2.jcell_instance value))

(define (BufferedImageUtil2.jinit_0 this)
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
  (void))
(define (BufferedImageUtil2.jnew_0)
  (define this (new BufferedImageUtil2% [jclass "BufferedImageUtil2"]))
  (BufferedImageUtil2.jinit_0 this)
  this)

(define (BufferedImageUtil2.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BufferedImageUtil2.jstatic_instance)))))



