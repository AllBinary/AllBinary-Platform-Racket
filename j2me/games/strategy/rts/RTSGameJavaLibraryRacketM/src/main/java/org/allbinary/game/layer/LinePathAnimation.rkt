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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LinePathAnimation%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.LinePathAnimation")
    (define/public (jm_paint_4 _graphics _point _nextPoint _tiledLayer)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawLine_4 (JR.send _nextPoint jm_getX_0) (JR.send _nextPoint jm_getY_0) (JR.send _point jm_getX_0) (JR.send _point jm_getY_0)))))))
(define (LinePathAnimation.jclassValue) LinePathAnimation%)
(JR.registerType "LinePathAnimation" LinePathAnimation%)

(define LinePathAnimation.jcell_instance 'jnone)
(define (LinePathAnimation.jstatic_instance)
  (when (eq? LinePathAnimation.jcell_instance 'jnone) (set! LinePathAnimation.jcell_instance (LinePathAnimation.jnew_0)))
  LinePathAnimation.jcell_instance)
(define (LinePathAnimation.jsetstatic_instance value) (set! LinePathAnimation.jcell_instance value))

(define (LinePathAnimation.jinit_0 this)
  (void))
(define (LinePathAnimation.jnew_0)
  (define this (new LinePathAnimation% [jclass "LinePathAnimation"]))
  (LinePathAnimation.jinit_0 this)
  this)

(define (LinePathAnimation.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LinePathAnimation.jstatic_instance)))))



