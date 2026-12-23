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

(define BuildingSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.BuildingSound")))
(define (BuildingSound.jclassValue) BuildingSound%)
(JR.registerType "BuildingSound" BuildingSound%)

(JR.registerClass! BuildingSound% CompositeSound% #f)

(define BuildingSound.jcell_soundInterface 'jnone)
(define (BuildingSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? BuildingSound.jcell_soundInterface 'jnone) (set! BuildingSound.jcell_soundInterface (BuildingSound.jnew_0)))
  BuildingSound.jcell_soundInterface)
(define (BuildingSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! BuildingSound.jcell_soundInterface value))

(define (BuildingSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/building.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (BuildingSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new BuildingSound% [jclass "BuildingSound"]))
  (BuildingSound.jinit_0 this)
  this)

(define (BuildingSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (BuildingSound.jstatic_soundInterface)))))



