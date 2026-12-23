#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.image

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/media/image/ImageJ2MEScaleUtil.rkt" (ImageJ2MEScaleUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define AnimationFactoryImageScaleUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.AnimationFactoryImageScaleUtil")
    (field [f_imageScaleUtil JR.null])
    (define/public (jm_createImage_5 _image _width _height _scaleWidth _scaleHeight)
    (let ([_scaledImage JR.null][_scaleX JR.null][_scaleY JR.null][_scaledWidth JR.null][_scaledHeight JR.null])
      (let/ec jreturn
        (set! _scaledImage JR.null)
        (if (and (not (= _scaleWidth 0)) (not (= _scaleHeight 0)))
            (begin
            (set! _scaleX (JR.f32 (JR.fdiv (JR.f32 _scaleWidth) (JR.f32 _width))))
            (set! _scaleY (JR.f32 (JR.fdiv (JR.f32 _scaleHeight) (JR.f32 _height))))
            (if (or (and (= _scaleX (JR.f32 1.0)) (= _scaleY (JR.f32 1.0))) (or (= _scaleX (JR.f32 0.0)) (= _scaleY (JR.f32 0.0))))
                (begin
                (set! _scaledImage _image))
                (begin
                (set! _scaledWidth (JR.castIntegral 'INT (JR.f32 (* _scaleX (JR.f32 _width)))))
                (set! _scaledHeight (JR.castIntegral 'INT (JR.f32 (* _scaleY (JR.f32 _height)))))
                (set! _scaledImage (JR.send (JR.get-field f_imageScaleUtil this) jm_scale_3 _image _scaledWidth _scaledHeight)))))
            (begin
            (set! _scaledImage _image)))
        (jreturn _scaledImage))))
    (define/public (jm_processAdjust_1 _baseImageAnimationFactory)
    (let ([_scaleProperties JR.null][_animationFactoryInitializationVisitor JR.null][_scaleX JR.null][_scaleY JR.null])
      (let/ec jreturn
        (set! _scaleProperties (JR.send _baseImageAnimationFactory jm_getScalePropertiesP_0))
        (if (and (not (= (JR.get-field f_scaleWidth _scaleProperties) 0)) (not (= (JR.get-field f_scaleHeight _scaleProperties) 0)))
            (begin
            (set! _animationFactoryInitializationVisitor (JR.send _baseImageAnimationFactory jm_getAnimationFactoryInitializationVisitorP_0))
            (set! _scaleX (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_scaleWidth _scaleProperties)) (JR.f32 (JR.get-field f_width _animationFactoryInitializationVisitor)))))
            (set! _scaleY (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_scaleHeight _scaleProperties)) (JR.f32 (JR.get-field f_height _animationFactoryInitializationVisitor)))))
            (if (or (and (= _scaleX (JR.f32 1.0)) (= _scaleY (JR.f32 1.0))) (or (= _scaleX (JR.f32 0.0)) (= _scaleY (JR.f32 0.0))))
                (begin
                (void))
                (begin
                (JR.set-field! f_dx _animationFactoryInitializationVisitor (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_originalDx _animationFactoryInitializationVisitor)) _scaleX))))
                (JR.set-field! f_dy _animationFactoryInitializationVisitor (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_originalDy _animationFactoryInitializationVisitor)) _scaleY)))))))
            (begin
            (void))))))))
(define (AnimationFactoryImageScaleUtil.jclassValue) AnimationFactoryImageScaleUtil%)
(JR.registerType "AnimationFactoryImageScaleUtil" AnimationFactoryImageScaleUtil%)

(define AnimationFactoryImageScaleUtil.jcell_instance 'jnone)
(define (AnimationFactoryImageScaleUtil.jstatic_instance)
  (when (eq? AnimationFactoryImageScaleUtil.jcell_instance 'jnone) (set! AnimationFactoryImageScaleUtil.jcell_instance (AnimationFactoryImageScaleUtil.jnew_0)))
  AnimationFactoryImageScaleUtil.jcell_instance)
(define (AnimationFactoryImageScaleUtil.jsetstatic_instance value) (set! AnimationFactoryImageScaleUtil.jcell_instance value))

(define (AnimationFactoryImageScaleUtil.jinit_0 this)
    (set-field! f_imageScaleUtil this (ImageJ2MEScaleUtil.jm_getInstance_0))
  (void))
(define (AnimationFactoryImageScaleUtil.jnew_0)
  (define this (new AnimationFactoryImageScaleUtil% [jclass "AnimationFactoryImageScaleUtil"]))
  (AnimationFactoryImageScaleUtil.jinit_0 this)
  this)

(define (AnimationFactoryImageScaleUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AnimationFactoryImageScaleUtil.jstatic_instance)))))



