#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GameInputProcessor.rkt"))

(define RTSPlayerGameInputProcessor%
  (class GameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.RTSPlayerGameInputProcessor")
    (field [f_rtsPlayerGameInput JR.null])))
(define (RTSPlayerGameInputProcessor.jclassValue) RTSPlayerGameInputProcessor%)
(JR.registerType "RTSPlayerGameInputProcessor" RTSPlayerGameInputProcessor%)

(JR.registerClass! RTSPlayerGameInputProcessor% GameInputProcessor% #f)

(define (RTSPlayerGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
  (GameInputProcessor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rtsPlayerGameInput this _rtsPlayerGameInput))))
(define (RTSPlayerGameInputProcessor.jnew_1 _rtsPlayerGameInput)
  (JR.clinitChain GameInputProcessor%)
  (define this (new RTSPlayerGameInputProcessor% [jclass "RTSPlayerGameInputProcessor"]))
  (RTSPlayerGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
  this)



