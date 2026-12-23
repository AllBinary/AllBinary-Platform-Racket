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
(lazy-require ["../../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createImageWH_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../playn/core/PlayN.rkt" (PlayN.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageJ2MEScaleUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageJ2MEScaleUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_scaleArray_3 _images _width _height)
    (let ([_scaledImages JR.null][_index JR.null])
      (let/ec jreturn
        (set! _scaledImages (JR.newArray JR.null (JR.length _images)))
        (begin
            (set! _index (JR.length _images))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (vector-set! _scaledImages _index (JR.send this jm_scale_3 (vector-ref _images _index) _width _height))) (jloop)))))
        (jreturn _scaledImages))))
    (define/public (jm_scale_3 _image _width _height)
    (let ([_originalPlayNImage JR.null][_originalHTMLImage JR.null][_scaledImage JR.null][_htmlImage JR.null][_scaledPlayNImage JR.null][_canvas JR.null])
      (let/ec jreturn
        (set! _originalPlayNImage JR.null)
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _originalHTMLImage _image)
            (set! _originalPlayNImage (JR.send _originalHTMLImage jm_getImage_0)))
            (begin
            (set! _originalHTMLImage _image)
            (set! _originalPlayNImage (JR.send _originalHTMLImage jm_getImage_0))))
        (set! _scaledImage (Image.jm_createImageWH_2 _width _height))
        (set! _htmlImage _scaledImage)
        (set! _scaledPlayNImage (JR.send _htmlImage jm_getImage_0))
        (set! _canvas (JR.send (JR.send (PlayN.jm_getInstance_0) jm_graphics_0) jm_get_1 _scaledPlayNImage))
        (JR.send _canvas jm_drawScale_9 _originalPlayNImage 0 0 (JR.send _scaledImage jm_getWidth_0) (JR.send _scaledImage jm_getHeight_0) 0 0 (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0))
        (jreturn _scaledImage))))))
(define (ImageJ2MEScaleUtil.jclassValue) ImageJ2MEScaleUtil%)
(JR.registerType "ImageJ2MEScaleUtil" ImageJ2MEScaleUtil%)

(define ImageJ2MEScaleUtil.jcell_instance 'jnone)
(define (ImageJ2MEScaleUtil.jstatic_instance)
  (when (eq? ImageJ2MEScaleUtil.jcell_instance 'jnone) (set! ImageJ2MEScaleUtil.jcell_instance (ImageJ2MEScaleUtil.jnew_0)))
  ImageJ2MEScaleUtil.jcell_instance)
(define (ImageJ2MEScaleUtil.jsetstatic_instance value) (set! ImageJ2MEScaleUtil.jcell_instance value))

(define (ImageJ2MEScaleUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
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



