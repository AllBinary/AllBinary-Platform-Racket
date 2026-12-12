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
  "./PlayerGameInput.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./PlayerGameInput.rkt"))

(define NoPlayerGameInput%
  (class PlayerGameInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.NoPlayerGameInput")
    (define/override (jm_onDownGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_onUpGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))))
(define (NoPlayerGameInput.jclassValue) NoPlayerGameInput%)
(JR.registerType "NoPlayerGameInput" NoPlayerGameInput%)

(JR.registerClass! NoPlayerGameInput% PlayerGameInput% #f)

(define NoPlayerGameInput.jcell_SINGLETON 'jnone)
(define (NoPlayerGameInput.jstatic_SINGLETON)
  (JR.clinitChain PlayerGameInput%)
  (when (eq? NoPlayerGameInput.jcell_SINGLETON 'jnone) (set! NoPlayerGameInput.jcell_SINGLETON (NoPlayerGameInput.jnew_0)))
  NoPlayerGameInput.jcell_SINGLETON)
(define (NoPlayerGameInput.jsetstatic_SINGLETON value)
  (JR.clinitChain PlayerGameInput%) (set! NoPlayerGameInput.jcell_SINGLETON value))

(define (NoPlayerGameInput.jinit_0 this)
  (PlayerGameInput.jinit_3 this (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (JR.i32 (- 1)))
    (let ()
      (let/ec jreturn
        (void))))
(define (NoPlayerGameInput.jnew_0)
  (JR.clinitChain PlayerGameInput%)
  (define this (new NoPlayerGameInput% [jclass "NoPlayerGameInput"]))
  (NoPlayerGameInput.jinit_0 this)
  this)

(define (NoPlayerGameInput.jm_getInstance_0)
  (JR.clinitChain PlayerGameInput%)
    (let ()
      (let/ec jreturn
        (jreturn (NoPlayerGameInput.jstatic_SINGLETON)))))



