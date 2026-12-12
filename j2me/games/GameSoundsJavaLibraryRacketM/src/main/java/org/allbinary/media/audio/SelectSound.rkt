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
(define SelectSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.SelectSound")))
(define (SelectSound.jclassValue) SelectSound%)
(JR.registerType "SelectSound" SelectSound%)

(JR.registerClass! SelectSound% CompositeSound% #f)

(define SelectSound.jcell_soundInterface 'jnone)
(define (SelectSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? SelectSound.jcell_soundInterface 'jnone) (set! SelectSound.jcell_soundInterface (SelectSound.jnew_0)))
  SelectSound.jcell_soundInterface)
(define (SelectSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! SelectSound.jcell_soundInterface value))

(define (SelectSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/select.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (SelectSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new SelectSound% [jclass "SelectSound"]))
  (SelectSound.jinit_0 this)
  this)

(define (SelectSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (SelectSound.jstatic_soundInterface)))))



