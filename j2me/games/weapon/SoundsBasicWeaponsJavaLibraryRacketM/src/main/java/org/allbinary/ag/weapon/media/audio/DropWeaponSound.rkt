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
;; package org.allbinary.ag.weapon.media.audio

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define DropWeaponSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.ag.weapon.media.audio.DropWeaponSound")))
(define (DropWeaponSound.jclassValue) DropWeaponSound%)
(JR.registerType "DropWeaponSound" DropWeaponSound%)

(JR.registerClass! DropWeaponSound% CompositeSound% #f)

(define DropWeaponSound.jcell_soundInterface 'jnone)
(define (DropWeaponSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? DropWeaponSound.jcell_soundInterface 'jnone) (set! DropWeaponSound.jcell_soundInterface (DropWeaponSound.jnew_0)))
  DropWeaponSound.jcell_soundInterface)
(define (DropWeaponSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! DropWeaponSound.jcell_soundInterface value))

(define (DropWeaponSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/mine.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (DropWeaponSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new DropWeaponSound% [jclass "DropWeaponSound"]))
  (DropWeaponSound.jinit_0 this)
  this)

(define (DropWeaponSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (DropWeaponSound.jstatic_soundInterface)))))



