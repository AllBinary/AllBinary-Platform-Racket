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

(define WorkSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.WorkSound")))
(define (WorkSound.jclassValue) WorkSound%)
(JR.registerType "WorkSound" WorkSound%)

(JR.registerClass! WorkSound% CompositeSound% #f)

(define WorkSound.jcell_soundInterface 'jnone)
(define (WorkSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? WorkSound.jcell_soundInterface 'jnone) (set! WorkSound.jcell_soundInterface (WorkSound.jnew_0)))
  WorkSound.jcell_soundInterface)
(define (WorkSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! WorkSound.jcell_soundInterface value))

(define (WorkSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/work.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (WorkSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new WorkSound% [jclass "WorkSound"]))
  (WorkSound.jinit_0 this)
  this)

(define (WorkSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (WorkSound.jstatic_soundInterface)))))



