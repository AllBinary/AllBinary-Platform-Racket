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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../playn/html/HTMLPlaynUtil.rkt" (HTMLPlaynUtil.jm_getInstance_0)])
(lazy-require ["./ImageCreationUtil.rkt" (ImageCreationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageScaleUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageScaleUtil")
    (field [f_playnUtil JR.null])
    (define/public (jm_createImage2_7 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached #t)))))
    (define/public (jm_createImage3_8 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached _mutable)
    (let ([_scaleX JR.null][_scaleY JR.null])
      (let/ec jreturn
        (set! _scaleX (JR.f32 (JR.fdiv _scaleNominatorX _scaleDenominatorX)))
        (set! _scaleY (JR.f32 (JR.fdiv _scaleNominatorY _scaleDenominatorY)))
        (jreturn (JR.send this jm_createImage_5 _imageCache _originalImage _scaleX _scaleY _cached)))))
    (define/public (jm_createImage_5 _imageCache _originalImage _scaleX _scaleY _cached)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createImageInternal_3 _originalImage _scaleX _scaleY)))))
    (define/public (jm_createImageInternal_3 _originalImage _scaleX _scaleY)
    (let ([_image JR.null][_originalPlayNImage JR.null][_originalHTMLImage JR.null][_htmlImage JR.null][_canvasImage JR.null][_canvas JR.null])
      (let/ec jreturn
        (set! _image (JR.send (ImageCreationUtil.jm_getInstance_0) jm_createImageWH_2 (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send _originalImage jm_getWidth_0)) _scaleX))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send _originalImage jm_getHeight_0)) _scaleY)))))
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _originalPlayNImage JR.null)
            (if (JR.send _originalImage jm_isMutable_0)
                (begin
                (set! _originalHTMLImage _originalImage)
                (set! _originalPlayNImage (JR.send _originalHTMLImage jm_getImage_0)))
                (begin
                (set! _originalHTMLImage _originalImage)
                (set! _originalPlayNImage (JR.send _originalHTMLImage jm_getImage_0))))
            (set! _htmlImage _image)
            (set! _canvasImage (JR.send _htmlImage jm_getImage_0))
            (set! _canvas (JR.send (JR.get-field f_playnUtil this) jm_getCanvas_1 _canvasImage))
            (JR.send _canvas jm_drawScale_9 _originalPlayNImage 0 0 (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0) 0 0 (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0))
            (jreturn _image))
            (begin
            (raise (JR.newException "Exception" "Not Mutable")))))))))
(define (ImageScaleUtil.jclassValue) ImageScaleUtil%)
(JR.registerType "ImageScaleUtil" ImageScaleUtil%)

(define ImageScaleUtil.jcell_instance 'jnone)
(define (ImageScaleUtil.jstatic_instance)
  (when (eq? ImageScaleUtil.jcell_instance 'jnone) (set! ImageScaleUtil.jcell_instance (ImageScaleUtil.jnew_0)))
  ImageScaleUtil.jcell_instance)
(define (ImageScaleUtil.jsetstatic_instance value) (set! ImageScaleUtil.jcell_instance value))

(define (ImageScaleUtil.jinit_0 this)
    (set-field! f_playnUtil this (HTMLPlaynUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageScaleUtil.jnew_0)
  (define this (new ImageScaleUtil% [jclass "ImageScaleUtil"]))
  (ImageScaleUtil.jinit_0 this)
  this)

(define (ImageScaleUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageScaleUtil.jstatic_instance)))))



