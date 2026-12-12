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
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OpenGLESImageDraw%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESImageDraw")
    (define/public (jm_drawRegion_9 _gl _viewHeight _x_src _y_src _width _height _x _y _z)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_draw_4 _gl _x _y _z)
    (let ()
      (let/ec jreturn (void))))))
(define (OpenGLESImageDraw.jclassValue) OpenGLESImageDraw%)
(JR.registerType "OpenGLESImageDraw" OpenGLESImageDraw%)

(define OpenGLESImageDraw.jcell_instance 'jnone)
(define (OpenGLESImageDraw.jstatic_instance)
  (when (eq? OpenGLESImageDraw.jcell_instance 'jnone) (set! OpenGLESImageDraw.jcell_instance (OpenGLESImageDraw.jnew_0)))
  OpenGLESImageDraw.jcell_instance)
(define (OpenGLESImageDraw.jsetstatic_instance value) (set! OpenGLESImageDraw.jcell_instance value))

(define (OpenGLESImageDraw.jinit_0 this)
  (void))
(define (OpenGLESImageDraw.jnew_0)
  (define this (new OpenGLESImageDraw% [jclass "OpenGLESImageDraw"]))
  (OpenGLESImageDraw.jinit_0 this)
  this)

(define (OpenGLESImageDraw.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLESImageDraw.jstatic_instance)))))



