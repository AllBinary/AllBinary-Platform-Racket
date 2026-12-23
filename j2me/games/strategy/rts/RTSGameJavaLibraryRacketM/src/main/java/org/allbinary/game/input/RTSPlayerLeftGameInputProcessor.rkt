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
  "./RTSPlayerGameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./RTSPlayerGameInputProcessor.rkt"))

(define RTSPlayerLeftGameInputProcessor%
  (class RTSPlayerGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.RTSPlayerLeftGameInputProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rtsPlayerGameInput this) jm_left_0))))))
(define (RTSPlayerLeftGameInputProcessor.jclassValue) RTSPlayerLeftGameInputProcessor%)
(JR.registerType "RTSPlayerLeftGameInputProcessor" RTSPlayerLeftGameInputProcessor%)

(JR.registerClass! RTSPlayerLeftGameInputProcessor% RTSPlayerGameInputProcessor% #f)

(define (RTSPlayerLeftGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
  (RTSPlayerGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
    (let ()
      (let/ec jreturn
        (void))))
(define (RTSPlayerLeftGameInputProcessor.jnew_1 _rtsPlayerGameInput)
  (JR.clinitChain RTSPlayerGameInputProcessor%)
  (define this (new RTSPlayerLeftGameInputProcessor% [jclass "RTSPlayerLeftGameInputProcessor"]))
  (RTSPlayerLeftGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
  this)



