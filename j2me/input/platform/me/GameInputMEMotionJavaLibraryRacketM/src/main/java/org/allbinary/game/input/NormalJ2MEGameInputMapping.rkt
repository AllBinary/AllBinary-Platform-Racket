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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./J2MEGameInputMapping.rkt")
(lazy-require ["./NormalJ2MEDefaultGameInputMapping.rkt" (NormalJ2MEDefaultGameInputMapping.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./J2MEGameInputMapping.rkt"))

(define NormalJ2MEGameInputMapping%
  (class J2MEGameInputMapping%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.NormalJ2MEGameInputMapping")
    (define/override (jm_getDefault_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (NormalJ2MEDefaultGameInputMapping.jnew_0) jm_getInputMapping_0)))))))
(define (NormalJ2MEGameInputMapping.jclassValue) NormalJ2MEGameInputMapping%)
(JR.registerType "NormalJ2MEGameInputMapping" NormalJ2MEGameInputMapping%)

(JR.registerClass! NormalJ2MEGameInputMapping% J2MEGameInputMapping% #f)

(define (NormalJ2MEGameInputMapping.jinit_0 this)
  (J2MEGameInputMapping.jinit_0 this)
  (void))
(define (NormalJ2MEGameInputMapping.jnew_0)
  (JR.clinitChain J2MEGameInputMapping%)
  (define this (new NormalJ2MEGameInputMapping% [jclass "NormalJ2MEGameInputMapping"]))
  (NormalJ2MEGameInputMapping.jinit_0 this)
  this)



