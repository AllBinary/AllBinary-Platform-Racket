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
;; package org.allbinary.input.automation.module.game

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MagicCharacterGameObjectInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.MagicCharacterGameObjectInterface")
    (define/public (jm_getHitPointGameObjectInterface_0)
      (raise (JR.newException "AbstractMethodError" "getHitPointGameObjectInterface")))
    (define/public (jm_getMagicGameObjectInterface_0)
      (raise (JR.newException "AbstractMethodError" "getMagicGameObjectInterface")))))
(define (MagicCharacterGameObjectInterface.jclassValue) MagicCharacterGameObjectInterface%)
(JR.registerType "MagicCharacterGameObjectInterface" MagicCharacterGameObjectInterface%)

(define (MagicCharacterGameObjectInterface.jinit_0 this)
  (void))
(define (MagicCharacterGameObjectInterface.jnew_0)
  (define this (new MagicCharacterGameObjectInterface% [jclass "MagicCharacterGameObjectInterface"]))
  (MagicCharacterGameObjectInterface.jinit_0 this)
  this)



