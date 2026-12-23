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
  "./SelectedRTSLayersPlayerGameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./SelectedRTSLayersPlayerGameInputProcessor.rkt"))

(define SelectedRTSLayersPlayerDowngradeGameInputProcessor%
  (class SelectedRTSLayersPlayerGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_selectedRTSLayersPlayerGameInput this) jm_downgrade_0))))))
(define (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclassValue) SelectedRTSLayersPlayerDowngradeGameInputProcessor%)
(JR.registerType "SelectedRTSLayersPlayerDowngradeGameInputProcessor" SelectedRTSLayersPlayerDowngradeGameInputProcessor%)

(JR.registerClass! SelectedRTSLayersPlayerDowngradeGameInputProcessor% SelectedRTSLayersPlayerGameInputProcessor% #f)

(define (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1 this _selectedRTSLayersPlayerGameInput)
  (SelectedRTSLayersPlayerGameInputProcessor.jinit_1 this _selectedRTSLayersPlayerGameInput)
    (let ()
      (let/ec jreturn
        (void))))
(define (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1 _selectedRTSLayersPlayerGameInput)
  (JR.clinitChain SelectedRTSLayersPlayerGameInputProcessor%)
  (define this (new SelectedRTSLayersPlayerDowngradeGameInputProcessor% [jclass "SelectedRTSLayersPlayerDowngradeGameInputProcessor"]))
  (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1 this _selectedRTSLayersPlayerGameInput)
  this)



