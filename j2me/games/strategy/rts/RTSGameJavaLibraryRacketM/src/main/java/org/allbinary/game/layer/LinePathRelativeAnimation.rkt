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
  "../../../../allbinary_java.rkt"
  "./LinePathAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./LinePathAnimation.rkt"))

(define LinePathRelativeAnimation%
  (class LinePathAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.LinePathRelativeAnimation")
    (define/override (jm_paint_4 _graphics _point _nextPoint _tiledLayer)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawLine_4 (JR.i32 (- (JR.send _nextPoint jm_getX_0) (JR.send _tiledLayer jm_getXP_0))) (JR.i32 (- (JR.send _nextPoint jm_getY_0) (JR.send _tiledLayer jm_getYP_0))) (JR.i32 (- (JR.send _point jm_getX_0) (JR.send _tiledLayer jm_getXP_0))) (JR.i32 (- (JR.send _point jm_getY_0) (JR.send _tiledLayer jm_getYP_0)))))))))
(define (LinePathRelativeAnimation.jclassValue) LinePathRelativeAnimation%)
(JR.registerType "LinePathRelativeAnimation" LinePathRelativeAnimation%)

(JR.registerClass! LinePathRelativeAnimation% LinePathAnimation% #f)

(define LinePathRelativeAnimation.jcell_instanceC 'jnone)
(define (LinePathRelativeAnimation.jstatic_instanceC)
  (JR.clinitChain LinePathAnimation%)
  (when (eq? LinePathRelativeAnimation.jcell_instanceC 'jnone) (set! LinePathRelativeAnimation.jcell_instanceC (LinePathRelativeAnimation.jnew_0)))
  LinePathRelativeAnimation.jcell_instanceC)
(define (LinePathRelativeAnimation.jsetstatic_instanceC value)
  (JR.clinitChain LinePathAnimation%) (set! LinePathRelativeAnimation.jcell_instanceC value))

(define (LinePathRelativeAnimation.jinit_0 this)
  (LinePathAnimation.jinit_0 this)
  (void))
(define (LinePathRelativeAnimation.jnew_0)
  (JR.clinitChain LinePathAnimation%)
  (define this (new LinePathRelativeAnimation% [jclass "LinePathRelativeAnimation"]))
  (LinePathRelativeAnimation.jinit_0 this)
  this)

(define (LinePathRelativeAnimation.jm_getInstance_0)
  (JR.clinitChain LinePathAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (LinePathRelativeAnimation.jstatic_instanceC)))))



