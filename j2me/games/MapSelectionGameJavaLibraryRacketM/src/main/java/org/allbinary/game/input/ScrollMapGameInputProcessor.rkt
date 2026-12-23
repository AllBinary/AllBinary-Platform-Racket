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
  "./GameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GameInputProcessor.rkt"))

(define ScrollMapGameInputProcessor%
  (class GameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.ScrollMapGameInputProcessor")
    (field [f_scrollMapPlayerGameInput JR.null])))
(define (ScrollMapGameInputProcessor.jclassValue) ScrollMapGameInputProcessor%)
(JR.registerType "ScrollMapGameInputProcessor" ScrollMapGameInputProcessor%)

(JR.registerClass! ScrollMapGameInputProcessor% GameInputProcessor% #f)

(define (ScrollMapGameInputProcessor.jinit_1 this _scrollMapPlayerGameInput)
  (GameInputProcessor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scrollMapPlayerGameInput this _scrollMapPlayerGameInput))))
(define (ScrollMapGameInputProcessor.jnew_1 _scrollMapPlayerGameInput)
  (JR.clinitChain GameInputProcessor%)
  (define this (new ScrollMapGameInputProcessor% [jclass "ScrollMapGameInputProcessor"]))
  (ScrollMapGameInputProcessor.jinit_1 this _scrollMapPlayerGameInput)
  this)



