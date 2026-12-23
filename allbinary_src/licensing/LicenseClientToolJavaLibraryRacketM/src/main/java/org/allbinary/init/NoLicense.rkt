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
;; package org.allbinary.init

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/globals/Globals.rkt" (Globals.jm_init_2)])
(provide (all-defined-out))

(define NoLicense%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.init.NoLicense")))
(define (NoLicense.jclassValue) NoLicense%)
(JR.registerType "NoLicense" NoLicense%)

(define (NoLicense.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NoLicense.jnew_0)
  (define this (new NoLicense% [jclass "NoLicense"]))
  (NoLicense.jinit_0 this)
  this)

(define (NoLicense.jm_init_2 _classLoader _pathString)
    (let ()
      (let/ec jreturn
        (Globals.jm_init_2 _classLoader _pathString))))



