#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./RenderQualitySource.rkt")
(lazy-require ["./FrameQuality.rkt" (FrameQuality.jstatic_NONE)])
(provide (all-defined-out))
(provide (all-from-out "./RenderQualitySource.rkt"))

; No demo is active unless the game supplies one. 
(define BaseRenderQualitySource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.BaseRenderQualitySource")
    (define/public (jm_scene_0)
    (let ()
      (let/ec jreturn
        (jreturn (FrameQuality.jstatic_NONE)))))
    (define/public (jm_targetMs_0)
    (let ()
      (let/ec jreturn
        (jreturn 33))))))
(define (BaseRenderQualitySource.jclassValue) BaseRenderQualitySource%)
(JR.registerType "BaseRenderQualitySource" BaseRenderQualitySource%)

(define (BaseRenderQualitySource.jinit_0 this)
  (void))
(define (BaseRenderQualitySource.jnew_0)
  (define this (new BaseRenderQualitySource% [jclass "BaseRenderQualitySource"]))
  (BaseRenderQualitySource.jinit_0 this)
  this)



