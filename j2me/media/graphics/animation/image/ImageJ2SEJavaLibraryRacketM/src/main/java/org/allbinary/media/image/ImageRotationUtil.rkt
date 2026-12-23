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
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["./ImageJ2SERotationUtil.rkt" (ImageJ2SERotationUtil.jm_getInstance_0)])
(lazy-require ["./ImageCreationUtil.rkt" (ImageCreationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageRotationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageRotationUtil")
    (field [f_imageJ2SERotationUtil JR.null])
    (define/public (jm_rotateImage_3 _originalImage _image _totalAngle)
    (let ([_j2seImage JR.null][_newBufferedImage JR.null][_originalAwtImage JR.null][_originalJ2SEImage JR.null])
      (let/ec jreturn
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _j2seImage _image)
            (set! _newBufferedImage (JR.send _j2seImage jm_getImage_0))
            (set! _originalAwtImage JR.null)
            (if (JR.send _originalImage jm_isMutable_0)
                (begin
                (set! _originalJ2SEImage _originalImage)
                (set! _originalAwtImage (JR.send _originalJ2SEImage jm_getImage_0)))
                (begin
                (set! _originalJ2SEImage _originalImage)
                (set! _originalAwtImage (JR.send _originalJ2SEImage jm_getImage_0))))
            (JR.send (JR.get-field f_imageJ2SERotationUtil this) jm_rotateImage_3 _originalAwtImage _newBufferedImage _totalAngle))
            (begin
            (PreLogUtil.jm_putOE_4 "Not Mutable" this "getRotatedImage" (JR.newException "Exception")))))))
    (define/public (jm_createRotatedImage_2 _originalImage _rotationInDegrees)
    (let ([_image JR.null][_originalAwtImage JR.null][_originalJ2SEImage JR.null][_j2seImage JR.null][_newBufferedImage JR.null][_bufferedImage JR.null])
      (let/ec jreturn
        (set! _image (JR.send (ImageCreationUtil.jm_getInstance_0) jm_createImageWH_2 (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0)))
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _originalAwtImage JR.null)
            (if (JR.send _originalImage jm_isMutable_0)
                (begin
                (set! _originalJ2SEImage _originalImage)
                (set! _originalAwtImage (JR.send _originalJ2SEImage jm_getImage_0)))
                (begin
                (set! _originalJ2SEImage _originalImage)
                (set! _originalAwtImage (JR.send _originalJ2SEImage jm_getImage_0))))
            (set! _j2seImage _image)
            (set! _newBufferedImage (JR.send _j2seImage jm_getImage_0))
            (set! _bufferedImage (JR.send (JR.get-field f_imageJ2SERotationUtil this) jm_createRotatedImage_3 _originalAwtImage _newBufferedImage _rotationInDegrees))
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
    (set-field! f_imageJ2SERotationUtil this (ImageJ2SERotationUtil.jm_getInstance_0))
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



