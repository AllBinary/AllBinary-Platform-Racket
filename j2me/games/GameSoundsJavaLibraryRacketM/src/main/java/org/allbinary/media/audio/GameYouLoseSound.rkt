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
(define GameYouLoseSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GameYouLoseSound")))
(define (GameYouLoseSound.jclassValue) GameYouLoseSound%)
(JR.registerType "GameYouLoseSound" GameYouLoseSound%)

(JR.registerClass! GameYouLoseSound% CompositeSound% #f)

(define GameYouLoseSound.jcell_soundInterface 'jnone)
(define (GameYouLoseSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GameYouLoseSound.jcell_soundInterface 'jnone) (set! GameYouLoseSound.jcell_soundInterface (GameYouLoseSound.jnew_0)))
  GameYouLoseSound.jcell_soundInterface)
(define (GameYouLoseSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GameYouLoseSound.jcell_soundInterface value))

(define (GameYouLoseSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/youlose.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GameYouLoseSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GameYouLoseSound% [jclass "GameYouLoseSound"]))
  (GameYouLoseSound.jinit_0 this)
  this)

(define (GameYouLoseSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GameYouLoseSound.jstatic_soundInterface)))))



