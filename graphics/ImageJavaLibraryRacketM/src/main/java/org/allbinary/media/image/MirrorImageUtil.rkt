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
  "../../../../java/awt/geom/AffineTransform.rkt"
  "../../../../java/awt/image/AffineTransformOp.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define MirrorImageUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.MirrorImageUtil")
    (field [f_logUtil JR.null])
    (field [f_imageUtil JR.null])
    (define/public (jm_getImage_3 _bufferedImage _verticle _horizontal)
    (let ([_newBufferedImage JR.null][_g JR.null][_tx JR.null][_op JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "getImage")
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_create_2 (JR.send _bufferedImage jm_getWidth_1 JR.null) (JR.send _bufferedImage jm_getHeight_1 JR.null)))
        (set! _g (JR.send _newBufferedImage jm_createGraphics_0))
        (when _verticle
            (begin
            (set! _tx (AffineTransform.jm_getScaleInstance_2 1 (JR.i32 (- 1))))
            (JR.send _tx jm_translate_2 0 (JR.i32 (- (JR.send _bufferedImage jm_getHeight_1 JR.null))))
            (set! _op (AffineTransformOp.jnew_2 _tx (AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR)))
            (set! _bufferedImage (JR.send _op jm_filter_2 _bufferedImage JR.null))))
        (when _horizontal
            (begin
            (set! _tx (AffineTransform.jm_getScaleInstance_2 (JR.i32 (- 1)) 1))
            (JR.send _tx jm_translate_2 (JR.i32 (- (JR.send _bufferedImage jm_getWidth_1 JR.null))) 0)
            (set! _op (AffineTransformOp.jnew_2 _tx (AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR)))
            (set! _bufferedImage (JR.send _op jm_filter_2 _bufferedImage JR.null))))
        (JR.send _g jm_drawImage_6 _bufferedImage 0 0 (JR.send _bufferedImage jm_getWidth_1 JR.null) (JR.send _bufferedImage jm_getHeight_1 JR.null) JR.null)
        (JR.send _g jm_dispose_0)
        (jreturn _newBufferedImage))))
    (define/public (jm_getImages_3 _bufferedImage _verticle _horizontal)
    (let ([_width JR.null][_height JR.null][_cellHeight JR.null][_cellWidth JR.null][_numberOfFramesPerOrientation JR.null][_numberOfFrames JR.null][_bufferedImageArray JR.null][_y JR.null][_x JR.null][_index JR.null])
      (let/ec jreturn
        (set! _width (JR.send _bufferedImage jm_getWidth_0))
        (set! _height (JR.send _bufferedImage jm_getHeight_0))
        (set! _cellHeight _height)
        (set! _cellWidth _height)
        (set! _numberOfFramesPerOrientation (JR.idiv _width _cellWidth))
        (set! _numberOfFrames _numberOfFramesPerOrientation)
        (when _verticle
            (begin
            (set! _numberOfFrames (JR.i32 (* _numberOfFrames 2)))))
        (when _horizontal
            (begin
            (set! _numberOfFrames (JR.i32 (* _numberOfFrames 2)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "numberOfFramesPerOrientation: " (JR.str _numberOfFramesPerOrientation)) " numberOfFrames: ") (JR.str _numberOfFrames)) this "getImages")
        (set! _bufferedImageArray (JR.newArray JR.null _numberOfFrames))
        (set! _y 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfFramesPerOrientation)
                (let/ec jcontinue
            (set! _x (JR.i32 (* _index _cellWidth)))
            (vector-set! _bufferedImageArray _index (JR.send _bufferedImage jm_getSubimage_4 _x _y _cellWidth _cellHeight)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfFramesPerOrientation)
                (let/ec jcontinue
            (vector-set! _bufferedImageArray (JR.i32 (+ _index _numberOfFramesPerOrientation)) (JR.send this jm_getImage_3 (vector-ref _bufferedImageArray _index) _verticle _horizontal)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _bufferedImageArray))))))
(define (MirrorImageUtil.jclassValue) MirrorImageUtil%)
(JR.registerType "MirrorImageUtil" MirrorImageUtil%)

(define MirrorImageUtil.jcell_instance 'jnone)
(define (MirrorImageUtil.jstatic_instance)
  (when (eq? MirrorImageUtil.jcell_instance 'jnone) (set! MirrorImageUtil.jcell_instance (MirrorImageUtil.jnew_0)))
  MirrorImageUtil.jcell_instance)
(define (MirrorImageUtil.jsetstatic_instance value) (set! MirrorImageUtil.jcell_instance value))

(define (MirrorImageUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (MirrorImageUtil.jnew_0)
  (define this (new MirrorImageUtil% [jclass "MirrorImageUtil"]))
  (MirrorImageUtil.jinit_0 this)
  this)

(define (MirrorImageUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MirrorImageUtil.jstatic_instance)))))



