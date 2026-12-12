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
  "./BaseSoundsFactory.rkt")
(lazy-require ["./SelectSound.rkt" (SelectSound.jm_getInstance_0)])
(lazy-require ["./ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseSoundsFactory.rkt"))

(define EarlySoundsFactory%
  (class BaseSoundsFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.EarlySoundsFactory")
    (define/override (jm_getSoundInterfaceArray_0)
    (let ([_soundInterfaceArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _soundInterfaceArray (JR.newArray JR.null 2))
        (set! _index 0)
        (vector-set! _soundInterfaceArray (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue) (SelectSound.jm_getInstance_0))
        (vector-set! _soundInterfaceArray (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue) (ErrorSound.jm_getInstance_0))
        (jreturn _soundInterfaceArray))))))
(define (EarlySoundsFactory.jclassValue) EarlySoundsFactory%)
(JR.registerType "EarlySoundsFactory" EarlySoundsFactory%)

(JR.registerClass! EarlySoundsFactory% BaseSoundsFactory% #f)

(define EarlySoundsFactory.jcell_instance 'jnone)
(define (EarlySoundsFactory.jstatic_instance)
  (JR.clinitChain BaseSoundsFactory%)
  (when (eq? EarlySoundsFactory.jcell_instance 'jnone) (set! EarlySoundsFactory.jcell_instance (EarlySoundsFactory.jnew_0)))
  EarlySoundsFactory.jcell_instance)
(define (EarlySoundsFactory.jsetstatic_instance value)
  (JR.clinitChain BaseSoundsFactory%) (set! EarlySoundsFactory.jcell_instance value))

(define (EarlySoundsFactory.jinit_0 this)
  (BaseSoundsFactory.jinit_0 this)
  (void))
(define (EarlySoundsFactory.jnew_0)
  (JR.clinitChain BaseSoundsFactory%)
  (define this (new EarlySoundsFactory% [jclass "EarlySoundsFactory"]))
  (EarlySoundsFactory.jinit_0 this)
  this)

(define (EarlySoundsFactory.jm_getInstance_0)
  (JR.clinitChain BaseSoundsFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (EarlySoundsFactory.jstatic_instance)))))



