#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; Game state and frame budget used by adaptive rendering. 
(define RenderQualitySource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.RenderQualitySource")
    (define/public (jm_scene_0)
      (raise (JR.newException "AbstractMethodError" "scene")))
    (define/public (jm_targetMs_0)
      (raise (JR.newException "AbstractMethodError" "targetMs")))))
(define (RenderQualitySource.jclassValue) RenderQualitySource%)
(JR.registerType "RenderQualitySource" RenderQualitySource%)

(define (RenderQualitySource.jinit_0 this)
  (void))
(define (RenderQualitySource.jnew_0)
  (define this (new RenderQualitySource% [jclass "RenderQualitySource"]))
  (RenderQualitySource.jinit_0 this)
  this)



