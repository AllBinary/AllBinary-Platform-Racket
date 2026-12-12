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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameInputProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.GameInputProcessorInterface")
    (define/public (jm_onInput_1 _list)
      (raise (JR.newException "AbstractMethodError" "onInput")))))
(define (GameInputProcessorInterface.jclassValue) GameInputProcessorInterface%)
(JR.registerType "GameInputProcessorInterface" GameInputProcessorInterface%)

(define (GameInputProcessorInterface.jinit_0 this)
  (void))
(define (GameInputProcessorInterface.jnew_0)
  (define this (new GameInputProcessorInterface% [jclass "GameInputProcessorInterface"]))
  (GameInputProcessorInterface.jinit_0 this)
  this)



