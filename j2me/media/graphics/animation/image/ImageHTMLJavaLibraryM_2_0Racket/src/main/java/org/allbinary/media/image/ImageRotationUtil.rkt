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

(define ImageRotationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageRotationUtil")
    (field [f_playnUtil JR.null])
    (define/public (jm_rotateImage_3 _originalImage _image _totalAngle)
    (let ([_htmlImage JR.null][_canvasImage JR.null][_canvas JR.null][_image2 JR.null])
      (let/ec jreturn
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _htmlImage _image)
            (set! _canvasImage (JR.send _htmlImage jm_getImage_0))
            (set! _canvas (JR.send (JR.get-field f_playnUtil this) jm_getCanvas_1 _canvasImage))
            (JR.send _canvas jm_save_0)
            (JR.send _canvas jm_clear_0)
            (JR.send _canvas jm_translate_2 (JR.idiv (JR.send _originalImage jm_getWidth_0) 2) (JR.idiv (JR.send _originalImage jm_getHeight_0) 2))
            (set! _image2 (JR.send this jm_rotateImageCanvasSurface_4 _originalImage _image _canvas _totalAngle))
            (JR.send this jm_drawImage_3 _originalImage _image _canvas)
            (JR.send _canvas jm_restore_0)
            (jreturn _image2))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_rotateImageCanvasSurfaceClear_4 _originalImage _image _canvasSurface _totalAngle)
    (let ()
      (let/ec jreturn
        (if (JR.send _image jm_isMutable_0)
            (begin
            (JR.send _canvasSurface jm_translate_2 (JR.idiv (JR.i32 (- (JR.send _originalImage jm_getWidth_0))) 2) (JR.idiv (JR.i32 (- (JR.send _originalImage jm_getHeight_0))) 2))
            (JR.send _canvasSurface jm_clear_0)
            (JR.send _canvasSurface jm_translate_2 (JR.idiv (JR.send _originalImage jm_getWidth_0) 2) (JR.idiv (JR.send _originalImage jm_getHeight_0) 2))
            (jreturn (JR.send this jm_rotateImageCanvasSurface_4 _originalImage _image _canvasSurface _totalAngle)))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_rotateImageCanvasSurface_4 _originalImage _image _canvasSurface _totalAngle)
    (let ()
      (let/ec jreturn
        (if (JR.send _image jm_isMutable_0)
            (begin
            (JR.send _canvasSurface jm_rotate_1 (JR.f32 (toRadians _totalAngle)))
            (jreturn _image))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_drawImage_3 _originalImage _image _canvasSurface)
    (let ([_originalPlayNImage JR.null][_originalHTMLImage JR.null])
      (let/ec jreturn
        (set! _originalPlayNImage JR.null)
        (if (JR.send _originalImage jm_isMutable_0)
            (begin
            (set! _originalHTMLImage _originalImage)
            (set! _originalPlayNImage (JR.send _originalHTMLImage jm_getImage_0)))
            (begin
            (set! _originalHTMLImage _originalImage)
            (set! _originalPlayNImage (JR.send _originalHTMLImage jm_getImage_0))))
        (JR.send _canvasSurface jm_draw_3 _originalPlayNImage (JR.idiv (JR.i32 (- (JR.send _originalImage jm_getWidth_0))) 2) (JR.idiv (JR.i32 (- (JR.send _originalImage jm_getHeight_0))) 2)))))
    (define/public (jm_createRotatedImage_2 _originalImage _rotationInDegrees)
    (let ([_image JR.null][_rotatedImage JR.null])
      (let/ec jreturn
        (set! _image (JR.send (ImageCreationUtil.jm_getInstance_0) jm_createImageWH_2 (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0)))
        (set! _rotatedImage (JR.send this jm_rotateImage_3 _originalImage _image _rotationInDegrees))
        (when (JR.null? _rotatedImage)
            (begin
            (raise (JR.newException "Exception" "Not Mutable"))))
        (jreturn _rotatedImage))))))
(define (ImageRotationUtil.jclassValue) ImageRotationUtil%)
(JR.registerType "ImageRotationUtil" ImageRotationUtil%)

(define ImageRotationUtil.jcell_instance 'jnone)
(define (ImageRotationUtil.jstatic_instance)
  (when (eq? ImageRotationUtil.jcell_instance 'jnone) (set! ImageRotationUtil.jcell_instance (ImageRotationUtil.jnew_0)))
  ImageRotationUtil.jcell_instance)
(define (ImageRotationUtil.jsetstatic_instance value) (set! ImageRotationUtil.jcell_instance value))

(define (ImageRotationUtil.jinit_0 this)
    (set-field! f_playnUtil this (HTMLPlaynUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageRotationUtil.jnew_0)
  (define this (new ImageRotationUtil% [jclass "ImageRotationUtil"]))
  (ImageRotationUtil.jinit_0 this)
  this)

(define (ImageRotationUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageRotationUtil.jstatic_instance)))))



