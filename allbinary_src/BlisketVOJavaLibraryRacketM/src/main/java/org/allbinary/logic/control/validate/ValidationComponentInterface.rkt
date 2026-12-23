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
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/visual/transform/TransformInterface.rkt"
  "./ValidationInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/visual/transform/TransformInterface.rkt"))
(provide (all-from-out "./ValidationInterface.rkt"))

(define ValidationComponentInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.validate.ValidationComponentInterface")))
(define (ValidationComponentInterface.jclassValue) ValidationComponentInterface%)
(JR.registerType "ValidationComponentInterface" ValidationComponentInterface%)

(define (ValidationComponentInterface.jinit_0 this)
  (void))
(define (ValidationComponentInterface.jnew_0)
  (define this (new ValidationComponentInterface% [jclass "ValidationComponentInterface"]))
  (ValidationComponentInterface.jinit_0 this)
  this)



