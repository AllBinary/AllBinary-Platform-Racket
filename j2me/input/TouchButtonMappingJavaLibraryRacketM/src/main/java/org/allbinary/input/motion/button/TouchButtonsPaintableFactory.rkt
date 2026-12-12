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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./TouchButtonsPaintable.rkt" (TouchButtonsPaintable.jnew_1)])
(provide (all-defined-out))

(define TouchButtonsPaintableFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonsPaintableFactory")))
(define (TouchButtonsPaintableFactory.jclassValue) TouchButtonsPaintableFactory%)
(JR.registerType "TouchButtonsPaintableFactory" TouchButtonsPaintableFactory%)

(define (TouchButtonsPaintableFactory.jinit_0 this)
  (void))
(define (TouchButtonsPaintableFactory.jnew_0)
  (define this (new TouchButtonsPaintableFactory% [jclass "TouchButtonsPaintableFactory"]))
  (TouchButtonsPaintableFactory.jinit_0 this)
  this)

(define (TouchButtonsPaintableFactory.jm_getInstance_1 _basicColor)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonsPaintable.jnew_1 _basicColor)))))



