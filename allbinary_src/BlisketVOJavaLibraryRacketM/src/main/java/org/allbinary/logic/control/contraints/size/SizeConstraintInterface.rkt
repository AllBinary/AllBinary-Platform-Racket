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
;; package org.allbinary.logic.control.contraints.size

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/control/contraints/MinMaxIntConstraintInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/control/contraints/MinMaxIntConstraintInterface.rkt"))

(define SizeConstraintInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.contraints.size.SizeConstraintInterface")))
(define (SizeConstraintInterface.jclassValue) SizeConstraintInterface%)
(JR.registerType "SizeConstraintInterface" SizeConstraintInterface%)

(define (SizeConstraintInterface.jinit_0 this)
  (void))
(define (SizeConstraintInterface.jnew_0)
  (define this (new SizeConstraintInterface% [jclass "SizeConstraintInterface"]))
  (SizeConstraintInterface.jinit_0 this)
  this)



