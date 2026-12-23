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
  "../../../../java/awt/GraphicsEnvironment.rkt"
  "../../../../java/awt/GraphicsDevice.rkt"
  "../../../../java/awt/GraphicsConfiguration.rkt"
  "../../../../java/awt/Graphics2D.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageUnifierUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageUnifierUtil")
    (field [f_logUtil JR.null])
    (field [f_imageUtil JR.null])
    (define/public (jm_getDefaultConfiguration_0)
    (let ([_ge JR.null][_gd JR.null])
      (let/ec jreturn
        (set! _ge (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
        (set! _gd (JR.send _ge jm_getDefaultScreenDevice_0))
        (jreturn (JR.send _gd jm_getDefaultConfiguration_0)))))
    (define/public (jm_getImage_2 _bufferedImageArray _imageUnifierProperties)
    (let ([_newBufferedImage JR.null][_commonLabels JR.null][_g JR.null][_columnIndex JR.null][_rowIndex JR.null][_x JR.null][_y JR.null][_totalColumnsMinusOne JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newBufferedImage (JR.send (JR.get-field f_imageUtil this) jm_create_2 (JR.send _imageUnifierProperties jm_getWidth_0) (JR.send _imageUnifierProperties jm_getHeight_0)))
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat "Setting Image - " (JR.get-field f_WIDTH_LABEL _commonLabels)) (JR.str (JR.send _newBufferedImage jm_getWidth_0))) (JR.get-field f_HEIGHT_LABEL _commonLabels)) (JR.str (JR.send _newBufferedImage jm_getHeight_0))) this "getImage")
        (set! _g (JR.send _newBufferedImage jm_createGraphics_0))
        (set! _columnIndex 0)
        (set! _rowIndex 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                (let/ec jcontinue
            (set! _x (JR.i32 (* (JR.valueCall (JR.send (JR.send _imageUnifierProperties jm_getImageUnifierCell_0) jm_getWidth_0) 'jm_intValue_0) (let ([jvalue _columnIndex]) (set! _columnIndex (JR.i32 (+ _columnIndex 1))) jvalue))))
            (set! _y (JR.i32 (* (JR.valueCall (JR.send (JR.send _imageUnifierProperties jm_getImageUnifierCell_0) jm_getHeight_0) 'jm_intValue_0) _rowIndex)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "Adding Image: " (JR.str _index)) " x: ") (JR.str _x)) " y: ") (JR.str _y)) this "getImage")
            (JR.send _g jm_drawImage_6 (vector-ref _bufferedImageArray _index) _x _y (JR.valueCall (JR.send (JR.send _imageUnifierProperties jm_getImageUnifierCell_0) jm_getWidth_0) 'jm_intValue_0) (JR.valueCall (JR.send (JR.send _imageUnifierProperties jm_getImageUnifierCell_0) jm_getHeight_0) 'jm_intValue_0) JR.null)
            (set! _totalColumnsMinusOne (JR.i32 (- (JR.valueCall (JR.send _imageUnifierProperties jm_getColumns_0) 'jm_intValue_0) 1)))
            (when (> _columnIndex _totalColumnsMinusOne)
                (begin
                (set! _rowIndex (JR.i32 (+ _rowIndex 1)))
                (set! _columnIndex 0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _g jm_dispose_0)
        (jreturn _newBufferedImage))))))
(define (ImageUnifierUtil.jclassValue) ImageUnifierUtil%)
(JR.registerType "ImageUnifierUtil" ImageUnifierUtil%)

(define ImageUnifierUtil.jcell_instance 'jnone)
(define (ImageUnifierUtil.jstatic_instance)
  (when (eq? ImageUnifierUtil.jcell_instance 'jnone) (set! ImageUnifierUtil.jcell_instance (ImageUnifierUtil.jnew_0)))
  ImageUnifierUtil.jcell_instance)
(define (ImageUnifierUtil.jsetstatic_instance value) (set! ImageUnifierUtil.jcell_instance value))

(define (ImageUnifierUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_imageUtil this (ImageUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageUnifierUtil.jnew_0)
  (define this (new ImageUnifierUtil% [jclass "ImageUnifierUtil"]))
  (ImageUnifierUtil.jinit_0 this)
  this)

(define (ImageUnifierUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageUnifierUtil.jstatic_instance)))))



