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
;; package org.allbinary.input

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./AllBinarySensor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AllBinarySensor.rkt"))

(define NoAllBinarySensor%
  (class AllBinarySensor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.NoAllBinarySensor")))
(define (NoAllBinarySensor.jclassValue) NoAllBinarySensor%)
(JR.registerType "NoAllBinarySensor" NoAllBinarySensor%)

(JR.registerClass! NoAllBinarySensor% AllBinarySensor% #f)

(define NoAllBinarySensor.jcell_instance 'jnone)
(define (NoAllBinarySensor.jstatic_instance)
  (JR.clinitChain AllBinarySensor%)
  (when (eq? NoAllBinarySensor.jcell_instance 'jnone) (set! NoAllBinarySensor.jcell_instance (NoAllBinarySensor.jnew_0)))
  NoAllBinarySensor.jcell_instance)
(define (NoAllBinarySensor.jsetstatic_instance value)
  (JR.clinitChain AllBinarySensor%) (set! NoAllBinarySensor.jcell_instance value))

(define (NoAllBinarySensor.jinit_0 this)
  (AllBinarySensor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NoAllBinarySensor.jnew_0)
  (JR.clinitChain AllBinarySensor%)
  (define this (new NoAllBinarySensor% [jclass "NoAllBinarySensor"]))
  (NoAllBinarySensor.jinit_0 this)
  this)

(define (NoAllBinarySensor.jm_getInstance_0)
  (JR.clinitChain AllBinarySensor%)
    (let ()
      (let/ec jreturn
        (jreturn (NoAllBinarySensor.jstatic_instance)))))



