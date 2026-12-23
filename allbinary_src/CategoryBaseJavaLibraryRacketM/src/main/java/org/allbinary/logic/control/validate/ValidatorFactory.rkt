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
;; package org.allbinary.logic.control.validate

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ValidatorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.validate.ValidatorFactory")))
(define (ValidatorFactory.jclassValue) ValidatorFactory%)
(JR.registerType "ValidatorFactory" ValidatorFactory%)

(define (ValidatorFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ValidatorFactory.jnew_0)
  (define this (new ValidatorFactory% [jclass "ValidatorFactory"]))
  (ValidatorFactory.jinit_0 this)
  this)



