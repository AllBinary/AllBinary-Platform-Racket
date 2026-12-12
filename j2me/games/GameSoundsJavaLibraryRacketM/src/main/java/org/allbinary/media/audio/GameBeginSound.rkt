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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CompositeSound.rkt"))

;Use 8hz16bitmono for most J2ME
(define GameBeginSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GameBeginSound")))
(define (GameBeginSound.jclassValue) GameBeginSound%)
(JR.registerType "GameBeginSound" GameBeginSound%)

(JR.registerClass! GameBeginSound% CompositeSound% #f)

(define GameBeginSound.jcell_soundInterface 'jnone)
(define (GameBeginSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GameBeginSound.jcell_soundInterface 'jnone) (set! GameBeginSound.jcell_soundInterface (GameBeginSound.jnew_0)))
  GameBeginSound.jcell_soundInterface)
(define (GameBeginSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GameBeginSound.jcell_soundInterface value))

(define (GameBeginSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/begin.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GameBeginSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GameBeginSound% [jclass "GameBeginSound"]))
  (GameBeginSound.jinit_0 this)
  this)

(define (GameBeginSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GameBeginSound.jstatic_soundInterface)))))



