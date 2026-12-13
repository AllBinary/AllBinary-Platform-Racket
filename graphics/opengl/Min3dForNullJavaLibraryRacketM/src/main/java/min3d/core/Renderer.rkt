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
;; package min3d.core

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(provide (all-defined-out))

(define Renderer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "min3d.core.Renderer")
    (define/public (jm_onSurfaceCreated_2 _gl _config)
      (raise (JR.newException "AbstractMethodError" "onSurfaceCreated")))
    (define/public (jm_onSurfaceChanged_3 _gl _width _height)
      (raise (JR.newException "AbstractMethodError" "onSurfaceChanged")))
    (define/public (jm_onDrawFrame_1 _gl)
      (raise (JR.newException "AbstractMethodError" "onDrawFrame")))))
(define (Renderer.jclassValue) Renderer%)
(JR.registerType "Renderer" Renderer%)

(define (Renderer.jinit_0 this)
  (void))
(define (Renderer.jnew_0)
  (define this (new Renderer% [jclass "Renderer"]))
  (Renderer.jinit_0 this)
  this)



