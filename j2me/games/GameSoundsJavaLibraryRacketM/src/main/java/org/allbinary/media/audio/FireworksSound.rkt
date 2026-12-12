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
(define FireworksSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.FireworksSound")))
(define (FireworksSound.jclassValue) FireworksSound%)
(JR.registerType "FireworksSound" FireworksSound%)

(JR.registerClass! FireworksSound% CompositeSound% #f)

(define FireworksSound.jcell_soundInterface 'jnone)
(define (FireworksSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? FireworksSound.jcell_soundInterface 'jnone) (set! FireworksSound.jcell_soundInterface (FireworksSound.jnew_0)))
  FireworksSound.jcell_soundInterface)
(define (FireworksSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! FireworksSound.jcell_soundInterface value))

(define (FireworksSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/fireworks.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (FireworksSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new FireworksSound% [jclass "FireworksSound"]))
  (FireworksSound.jinit_0 this)
  this)

(define (FireworksSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (FireworksSound.jstatic_soundInterface)))))



