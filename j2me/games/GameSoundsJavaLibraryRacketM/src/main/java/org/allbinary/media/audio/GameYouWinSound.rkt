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
(define GameYouWinSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GameYouWinSound")))
(define (GameYouWinSound.jclassValue) GameYouWinSound%)
(JR.registerType "GameYouWinSound" GameYouWinSound%)

(JR.registerClass! GameYouWinSound% CompositeSound% #f)

(define GameYouWinSound.jcell_soundInterface 'jnone)
(define (GameYouWinSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GameYouWinSound.jcell_soundInterface 'jnone) (set! GameYouWinSound.jcell_soundInterface (GameYouWinSound.jnew_0)))
  GameYouWinSound.jcell_soundInterface)
(define (GameYouWinSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GameYouWinSound.jcell_soundInterface value))

(define (GameYouWinSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/youwin.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GameYouWinSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GameYouWinSound% [jclass "GameYouWinSound"]))
  (GameYouWinSound.jinit_0 this)
  this)

(define (GameYouWinSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GameYouWinSound.jstatic_soundInterface)))))



