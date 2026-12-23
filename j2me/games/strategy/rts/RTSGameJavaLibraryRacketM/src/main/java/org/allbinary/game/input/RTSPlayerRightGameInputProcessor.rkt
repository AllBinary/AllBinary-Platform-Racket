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

(define RTSPlayerRightGameInputProcessor%
  (class RTSPlayerGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.RTSPlayerRightGameInputProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rtsPlayerGameInput this) jm_right_0))))))
(define (RTSPlayerRightGameInputProcessor.jclassValue) RTSPlayerRightGameInputProcessor%)
(JR.registerType "RTSPlayerRightGameInputProcessor" RTSPlayerRightGameInputProcessor%)

(JR.registerClass! RTSPlayerRightGameInputProcessor% RTSPlayerGameInputProcessor% #f)

(define (RTSPlayerRightGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
  (RTSPlayerGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
    (let ()
      (let/ec jreturn
        (void))))
(define (RTSPlayerRightGameInputProcessor.jnew_1 _rtsPlayerGameInput)
  (JR.clinitChain RTSPlayerGameInputProcessor%)
  (define this (new RTSPlayerRightGameInputProcessor% [jclass "RTSPlayerRightGameInputProcessor"]))
  (RTSPlayerRightGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
  this)



