#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RenderQualityStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.RenderQualityStrings")
    (field [f_JOGL JR.null])
    (field [f_DETAIL JR.null])
    (field [f_CAMERA_BACK JR.null])
    (field [f_CAR_GLOW JR.null])
    (field [f_SAMPLER JR.null])
    (field [f_LIGHT_POSITION JR.null])
    (field [f_LIGHT_COLOR JR.null])
    (field [f_CAMERA_POSITION JR.null])
    (field [f_DIMENSION_SEPARATOR JR.null])
    (field [f_BEGIN_METHOD JR.null])
    (field [f_LINKED_PROGRAM JR.null])
    (field [f_SHADER_LABEL JR.null])
    (field [f_CREATE_METHOD JR.null])
    (field [f_LINK_FAILURE JR.null])
    (field [f_ES3_REQUIRED JR.null])
    (field [f_LEGACY_CACHED JR.null])
    (field [f_AUTOMATIC_METHOD JR.null])))
(define (RenderQualityStrings.jclassValue) RenderQualityStrings%)
(JR.registerType "RenderQualityStrings" RenderQualityStrings%)

(define RenderQualityStrings.jcell_INSTANCE 'jnone)
(define (RenderQualityStrings.jstatic_INSTANCE)
  (when (eq? RenderQualityStrings.jcell_INSTANCE 'jnone) (set! RenderQualityStrings.jcell_INSTANCE (RenderQualityStrings.jnew_0)))
  RenderQualityStrings.jcell_INSTANCE)
(define (RenderQualityStrings.jsetstatic_INSTANCE value) (set! RenderQualityStrings.jcell_INSTANCE value))

(define (RenderQualityStrings.jinit_0 this)
    (set-field! f_JOGL this "JOGL")
    (set-field! f_DETAIL this "detail")
    (set-field! f_CAMERA_BACK this "cameraBack")
    (set-field! f_CAR_GLOW this "carGlow")
    (set-field! f_SAMPLER this "myTexture")
    (set-field! f_LIGHT_POSITION this "lightPos")
    (set-field! f_LIGHT_COLOR this "lightColor")
    (set-field! f_CAMERA_POSITION this "cameraPos")
    (set-field! f_DIMENSION_SEPARATOR this "x")
    (set-field! f_BEGIN_METHOD this "begin")
    (set-field! f_LINKED_PROGRAM this " linked=true program=")
    (set-field! f_SHADER_LABEL this " shader=")
    (set-field! f_CREATE_METHOD this "create")
    (set-field! f_LINK_FAILURE this "Failed to link ")
    (set-field! f_ES3_REQUIRED this "Expected an ES 3 context, got major version ")
    (set-field! f_LEGACY_CACHED this " quality=Legacy cached=true")
    (set-field! f_AUTOMATIC_METHOD this "automatic")
    (let ()
      (let/ec jreturn (void))))
(define (RenderQualityStrings.jnew_0)
  (define this (new RenderQualityStrings% [jclass "RenderQualityStrings"]))
  (RenderQualityStrings.jinit_0 this)
  this)

(define (RenderQualityStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RenderQualityStrings.jstatic_INSTANCE)))))



