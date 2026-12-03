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
    (super-new)))
(define (UpgradeSound.jclassValue) UpgradeSound%)

(define UpgradeSound.jcell_soundInterface 'jnone)
(define (UpgradeSound.jstatic_soundInterface)
  (when (eq? UpgradeSound.jcell_soundInterface 'jnone) (set! UpgradeSound.jcell_soundInterface (UpgradeSound.jnew_0)))
  UpgradeSound.jcell_soundInterface)
(define (UpgradeSound.jsetstatic_soundInterface value) (set! UpgradeSound.jcell_soundInterface value))

(define (UpgradeSound.jinit_0 this)
  (JR.superInit this 'jsuper_1 "resource:/wav/upgrade.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (UpgradeSound.jnew_0)
  (define this (new UpgradeSound% [jclass "UpgradeSound"]))
  (UpgradeSound.jinit_0 this)
  this)

(define (UpgradeSound.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (UpgradeSound.jstatic_soundInterface)))))



