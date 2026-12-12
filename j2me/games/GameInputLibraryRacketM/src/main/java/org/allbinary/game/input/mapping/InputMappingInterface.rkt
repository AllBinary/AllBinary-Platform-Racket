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
;; package org.allbinary.game.input.mapping

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputMappingInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.mapping.InputMappingInterface")
    (define/public (jm_processInputMapping_2 _gameKey _input)
      (raise (JR.newException "AbstractMethodError" "processInputMapping")))))
(define (InputMappingInterface.jclassValue) InputMappingInterface%)
(JR.registerType "InputMappingInterface" InputMappingInterface%)

(define (InputMappingInterface.jinit_0 this)
  (void))
(define (InputMappingInterface.jnew_0)
  (define this (new InputMappingInterface% [jclass "InputMappingInterface"]))
  (InputMappingInterface.jinit_0 this)
  this)



