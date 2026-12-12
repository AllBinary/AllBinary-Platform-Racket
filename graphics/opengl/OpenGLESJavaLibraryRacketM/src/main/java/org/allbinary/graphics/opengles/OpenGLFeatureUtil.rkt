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
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["./OpenGLConfiguration.rkt" (OpenGLConfiguration.jm_getInstance_0)])
(lazy-require ["./OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define OpenGLFeatureUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLFeatureUtil")
    (field [f_anyThreed #f])
    (define/public (jm_isAnyThreed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_anyThreed this)))))))
(define (OpenGLFeatureUtil.jclassValue) OpenGLFeatureUtil%)
(JR.registerType "OpenGLFeatureUtil" OpenGLFeatureUtil%)

(define OpenGLFeatureUtil.jcell_instance 'jnone)
(define (OpenGLFeatureUtil.jstatic_instance)
  (when (eq? OpenGLFeatureUtil.jcell_instance 'jnone) (set! OpenGLFeatureUtil.jcell_instance (OpenGLFeatureUtil.jnew_0)))
  OpenGLFeatureUtil.jcell_instance)
(define (OpenGLFeatureUtil.jsetstatic_instance value) (set! OpenGLFeatureUtil.jcell_instance value))

(define (OpenGLFeatureUtil.jinit_0 this)
    
    (let ([_openGLConfiguration JR.null][_features JR.null][_openGLFeatureFactory JR.null])
      (let/ec jreturn
        (set! _openGLConfiguration (OpenGLConfiguration.jm_getInstance_0))
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (JR.set-field! f_anyThreed this (and (JR.send _openGLConfiguration jm_isOpenGL_0) (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory))))))))
(define (OpenGLFeatureUtil.jnew_0)
  (define this (new OpenGLFeatureUtil% [jclass "OpenGLFeatureUtil"]))
  (OpenGLFeatureUtil.jinit_0 this)
  this)

(define (OpenGLFeatureUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLFeatureUtil.jstatic_instance)))))



