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
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESImage.rkt" (OpenGLESImage.jstatic_TYPE)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["./ImageSwtRotationUtil.rkt" (ImageSwtRotationUtil.jm_getInstance_0)])
(lazy-require ["./SwtOpenGLESImageBridge.rkt" (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1)])
(provide (all-defined-out))

(define ImageRotationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageRotationUtil")
    (field [f_imageSwtRotationUtil JR.null])
    (field [f_features JR.null])
    (define/public (jm_rotateImage_3 _originalImage _image _totalAngle)
    (let ([_originalImage2 JR.null][_openGLESImage JR.null][_originalSwtImage JR.null][_gc JR.null][_copySwtImage JR.null][_swtImage JR.null])
      (let/ec jreturn
        (set! _originalImage2 _originalImage)
        (when (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))
            (begin
            (if (>= (JR.send _image jm_getType_0) (OpenGLESImage.jstatic_TYPE))
                (begin
                (set! _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _image))
                (JR.set-field! f_angle (JR.get-field f_openGLESImageProperties _openGLESImage) _totalAngle)
                (jreturn (void)))
                (begin
                (PreLogUtil.jm_put_3 (JR.concat (JR.concat (JR.concat "OpenGL but image is: " (JR.str _image)) " type: ") (JR.str (JR.send _image jm_getType_0))) this "rotateImage")))))
        (set! _originalSwtImage (JR.send _originalImage2 jm_getImage_0))
        (set! _gc JR.null)
        (set! _copySwtImage JR.null)
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _swtImage _image)
            (set! _copySwtImage (JR.send _swtImage jm_getImage_0))
            (set! _gc (JR.send _swtImage jm_getGc_0))
            (JR.send (JR.get-field f_imageSwtRotationUtil this) jm_rotateImage_4 _originalSwtImage _copySwtImage _gc _totalAngle))
            (begin
            (PreLogUtil.jm_put_3 (JR.concat "No rotation for: " (JR.send _image jm_toString_0)) this "rotateImage"))))))
    (define/public (jm_createRotatedImage_2 _originalImage _rotationInDegrees)
    (let ()
      (let/ec jreturn
        (jreturn _originalImage))))))
(define (ImageRotationUtil.jclassValue) ImageRotationUtil%)
(JR.registerType "ImageRotationUtil" ImageRotationUtil%)

(define ImageRotationUtil.jcell_instance 'jnone)
(define (ImageRotationUtil.jstatic_instance)
  (when (eq? ImageRotationUtil.jcell_instance 'jnone) (set! ImageRotationUtil.jcell_instance (ImageRotationUtil.jnew_0)))
  ImageRotationUtil.jcell_instance)
(define (ImageRotationUtil.jsetstatic_instance value) (set! ImageRotationUtil.jcell_instance value))

(define (ImageRotationUtil.jinit_0 this)
    (set-field! f_imageSwtRotationUtil this (ImageSwtRotationUtil.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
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



