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
  "../../../../../../allbinary_java.rkt"
  "./MeteredGameObjectInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./MeteredGameObjectInterface.rkt"))

(define MagicGameObjectInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.MagicGameObjectInterface")))
(define (MagicGameObjectInterface.jclassValue) MagicGameObjectInterface%)
(JR.registerType "MagicGameObjectInterface" MagicGameObjectInterface%)

(define (MagicGameObjectInterface.jinit_0 this)
  (void))
(define (MagicGameObjectInterface.jnew_0)
  (define this (new MagicGameObjectInterface% [jclass "MagicGameObjectInterface"]))
  (MagicGameObjectInterface.jinit_0 this)
  this)



