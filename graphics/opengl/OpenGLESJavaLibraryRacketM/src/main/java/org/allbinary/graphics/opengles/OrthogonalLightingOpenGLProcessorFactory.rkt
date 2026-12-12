#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
(lazy-require ["./NullOpenGLProcessorFactory.rkt" (NullOpenGLProcessorFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define OrthogonalLightingOpenGLProcessorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory")
    (field [f_sceneLightingOrthogonalModeOpenGLProcessor JR.null])
    (field [f_sceneLightsOrthogonalModeOpenGLProcessor JR.null])))
(define (OrthogonalLightingOpenGLProcessorFactory.jclassValue) OrthogonalLightingOpenGLProcessorFactory%)
(JR.registerType "OrthogonalLightingOpenGLProcessorFactory" OrthogonalLightingOpenGLProcessorFactory%)

(define OrthogonalLightingOpenGLProcessorFactory.jcell_instance 'jnone)
(define (OrthogonalLightingOpenGLProcessorFactory.jstatic_instance)
  (when (eq? OrthogonalLightingOpenGLProcessorFactory.jcell_instance 'jnone) (set! OrthogonalLightingOpenGLProcessorFactory.jcell_instance (OrthogonalLightingOpenGLProcessorFactory.jnew_0)))
  OrthogonalLightingOpenGLProcessorFactory.jcell_instance)
(define (OrthogonalLightingOpenGLProcessorFactory.jsetstatic_instance value) (set! OrthogonalLightingOpenGLProcessorFactory.jcell_instance value))

(define (OrthogonalLightingOpenGLProcessorFactory.jinit_0 this)
    (set-field! f_sceneLightingOrthogonalModeOpenGLProcessor this (NullOpenGLProcessorFactory.jm_getInstance_0))
    (set-field! f_sceneLightsOrthogonalModeOpenGLProcessor this (NullOpenGLProcessorFactory.jm_getInstance_0))
  (void))
(define (OrthogonalLightingOpenGLProcessorFactory.jnew_0)
  (define this (new OrthogonalLightingOpenGLProcessorFactory% [jclass "OrthogonalLightingOpenGLProcessorFactory"]))
  (OrthogonalLightingOpenGLProcessorFactory.jinit_0 this)
  this)

(define (OrthogonalLightingOpenGLProcessorFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OrthogonalLightingOpenGLProcessorFactory.jstatic_instance)))))



