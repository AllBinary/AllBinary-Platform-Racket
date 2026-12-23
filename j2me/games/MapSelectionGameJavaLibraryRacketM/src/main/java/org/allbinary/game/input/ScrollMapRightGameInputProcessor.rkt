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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ScrollMapGameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ScrollMapGameInputProcessor.rkt"))

(define ScrollMapRightGameInputProcessor%
  (class ScrollMapGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.ScrollMapRightGameInputProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_scrollMapPlayerGameInput this) jm_right_0))))))
(define (ScrollMapRightGameInputProcessor.jclassValue) ScrollMapRightGameInputProcessor%)
(JR.registerType "ScrollMapRightGameInputProcessor" ScrollMapRightGameInputProcessor%)

(JR.registerClass! ScrollMapRightGameInputProcessor% ScrollMapGameInputProcessor% #f)

(define (ScrollMapRightGameInputProcessor.jinit_1 this _scrollMapPlayerGameInput)
  (ScrollMapGameInputProcessor.jinit_1 this _scrollMapPlayerGameInput)
    (let ()
      (let/ec jreturn
        (void))))
(define (ScrollMapRightGameInputProcessor.jnew_1 _scrollMapPlayerGameInput)
  (JR.clinitChain ScrollMapGameInputProcessor%)
  (define this (new ScrollMapRightGameInputProcessor% [jclass "ScrollMapRightGameInputProcessor"]))
  (ScrollMapRightGameInputProcessor.jinit_1 this _scrollMapPlayerGameInput)
  this)



