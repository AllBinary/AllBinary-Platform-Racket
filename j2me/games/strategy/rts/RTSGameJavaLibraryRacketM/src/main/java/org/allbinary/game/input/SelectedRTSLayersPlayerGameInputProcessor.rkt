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

(define SelectedRTSLayersPlayerGameInputProcessor%
  (class GameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.SelectedRTSLayersPlayerGameInputProcessor")
    (field [f_selectedRTSLayersPlayerGameInput JR.null])))
(define (SelectedRTSLayersPlayerGameInputProcessor.jclassValue) SelectedRTSLayersPlayerGameInputProcessor%)
(JR.registerType "SelectedRTSLayersPlayerGameInputProcessor" SelectedRTSLayersPlayerGameInputProcessor%)

(JR.registerClass! SelectedRTSLayersPlayerGameInputProcessor% GameInputProcessor% #f)

(define (SelectedRTSLayersPlayerGameInputProcessor.jinit_1 this _selectedRTSLayersPlayerGameInput)
  (GameInputProcessor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selectedRTSLayersPlayerGameInput this _selectedRTSLayersPlayerGameInput))))
(define (SelectedRTSLayersPlayerGameInputProcessor.jnew_1 _selectedRTSLayersPlayerGameInput)
  (JR.clinitChain GameInputProcessor%)
  (define this (new SelectedRTSLayersPlayerGameInputProcessor% [jclass "SelectedRTSLayersPlayerGameInputProcessor"]))
  (SelectedRTSLayersPlayerGameInputProcessor.jinit_1 this _selectedRTSLayersPlayerGameInput)
  this)



