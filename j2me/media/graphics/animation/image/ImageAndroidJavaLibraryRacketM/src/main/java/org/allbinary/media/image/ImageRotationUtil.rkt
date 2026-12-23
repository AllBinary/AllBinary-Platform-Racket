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
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../android/graphics/Matrix.rkt" (Matrix.jnew_0)])
(lazy-require ["./ImageCreationUtil.rkt" (ImageCreationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageRotationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageRotationUtil")
    (field [f_matrix JR.null])
    (field [f_anchor 0])
    (define/public (jm_createRotatedImage_2 _originalImage _rotationInDegrees)
    (let ([_image JR.null][_bitmap JR.null][_width JR.null][_height JR.null][_canvas JR.null])
      (let/ec jreturn
        (set! _image (JR.send (ImageCreationUtil.jm_getInstance_0) jm_createImageWH_2 (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0)))
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _bitmap (JR.send _image jm_getBitmap_0))
            (set! _width (JR.send _bitmap jm_getWidth_0))
            (set! _height (JR.send _bitmap jm_getHeight_0))
            (JR.send (JR.get-field f_matrix this) jm_setRotate_3 (JR.f32 _rotationInDegrees) (JR.f32 (arithmetic-shift _width (- (bitwise-and 1 31)))) (JR.f32 (arithmetic-shift _height (- (bitwise-and 1 31)))))
            (set! _canvas (JR.send _image jm_getCanvas_0))
            (JR.send _canvas jm_concat_1 (JR.get-field f_matrix this))
            (JR.send (JR.send _image jm_getGraphics_0) jm_drawImage_4 _originalImage 0 0 (JR.get-field f_anchor this))
            (jreturn _image))
            (begin
            (raise (JR.newException "Exception" "Not Mutable")))))))))
(define (ImageRotationUtil.jclassValue) ImageRotationUtil%)
(JR.registerType "ImageRotationUtil" ImageRotationUtil%)

(define ImageRotationUtil.jcell_instance 'jnone)
(define (ImageRotationUtil.jstatic_instance)
  (when (eq? ImageRotationUtil.jcell_instance 'jnone) (set! ImageRotationUtil.jcell_instance (ImageRotationUtil.jnew_0)))
  ImageRotationUtil.jcell_instance)
(define (ImageRotationUtil.jsetstatic_instance value) (set! ImageRotationUtil.jcell_instance value))

(define (ImageRotationUtil.jinit_0 this)
    (set-field! f_matrix this (Matrix.jnew_0))
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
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



