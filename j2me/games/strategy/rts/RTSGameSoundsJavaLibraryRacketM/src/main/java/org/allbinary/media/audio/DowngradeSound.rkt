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
  "../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define DowngradeSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.DowngradeSound")))
(define (DowngradeSound.jclassValue) DowngradeSound%)
(JR.registerType "DowngradeSound" DowngradeSound%)

(JR.registerClass! DowngradeSound% CompositeSound% #f)

(define DowngradeSound.jcell_soundInterface 'jnone)
(define (DowngradeSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? DowngradeSound.jcell_soundInterface 'jnone) (set! DowngradeSound.jcell_soundInterface (DowngradeSound.jnew_0)))
  DowngradeSound.jcell_soundInterface)
(define (DowngradeSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! DowngradeSound.jcell_soundInterface value))

(define (DowngradeSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/downgrade.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (DowngradeSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new DowngradeSound% [jclass "DowngradeSound"]))
  (DowngradeSound.jinit_0 this)
  this)

(define (DowngradeSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (DowngradeSound.jstatic_soundInterface)))))



