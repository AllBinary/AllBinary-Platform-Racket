#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CompositeSound.rkt"))

(define AttackSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AttackSound")))
(define (AttackSound.jclassValue) AttackSound%)
(JR.registerType "AttackSound" AttackSound%)

(JR.registerClass! AttackSound% CompositeSound% #f)

(define AttackSound.jcell_soundInterface 'jnone)
(define (AttackSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? AttackSound.jcell_soundInterface 'jnone) (set! AttackSound.jcell_soundInterface (AttackSound.jnew_0)))
  AttackSound.jcell_soundInterface)
(define (AttackSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! AttackSound.jcell_soundInterface value))

(define (AttackSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/attack.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (AttackSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new AttackSound% [jclass "AttackSound"]))
  (AttackSound.jinit_0 this)
  this)

(define (AttackSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (AttackSound.jstatic_soundInterface)))))



