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
;; package org.allbinary.game.configuration.feature

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../javax/microedition/lcdui/Canvas.rkt")
(provide (all-defined-out))

(define GameFeatureCanvas%
  (class Canvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.feature.GameFeatureCanvas")
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (GameFeatureCanvas.jclassValue) GameFeatureCanvas%)
(JR.registerType "GameFeatureCanvas" GameFeatureCanvas%)

(JR.registerClass! GameFeatureCanvas% Canvas% #f)

(define (GameFeatureCanvas.jinit_0 this)
  (Canvas.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GameFeatureCanvas.jnew_0)
  (JR.clinitChain Canvas%)
  (define this (new GameFeatureCanvas% [jclass "GameFeatureCanvas"]))
  (GameFeatureCanvas.jinit_0 this)
  this)



