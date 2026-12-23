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

(define UpgradeSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.UpgradeSound")))
(define (UpgradeSound.jclassValue) UpgradeSound%)
(JR.registerType "UpgradeSound" UpgradeSound%)

(JR.registerClass! UpgradeSound% CompositeSound% #f)

(define UpgradeSound.jcell_soundInterface 'jnone)
(define (UpgradeSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? UpgradeSound.jcell_soundInterface 'jnone) (set! UpgradeSound.jcell_soundInterface (UpgradeSound.jnew_0)))
  UpgradeSound.jcell_soundInterface)
(define (UpgradeSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! UpgradeSound.jcell_soundInterface value))

(define (UpgradeSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/upgrade.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (UpgradeSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new UpgradeSound% [jclass "UpgradeSound"]))
  (UpgradeSound.jinit_0 this)
  this)

(define (UpgradeSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (UpgradeSound.jstatic_soundInterface)))))



