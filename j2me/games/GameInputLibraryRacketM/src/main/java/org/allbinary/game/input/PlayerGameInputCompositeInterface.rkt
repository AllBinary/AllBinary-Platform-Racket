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
  "./GameInputInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GameInputInterface.rkt"))

(define PlayerGameInputCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.PlayerGameInputCompositeInterface")
    (define/public (jm_getPlayerGameInput_0)
      (raise (JR.newException "AbstractMethodError" "getPlayerGameInput")))))
(define (PlayerGameInputCompositeInterface.jclassValue) PlayerGameInputCompositeInterface%)
(JR.registerType "PlayerGameInputCompositeInterface" PlayerGameInputCompositeInterface%)

(define (PlayerGameInputCompositeInterface.jinit_0 this)
  (void))
(define (PlayerGameInputCompositeInterface.jnew_0)
  (define this (new PlayerGameInputCompositeInterface% [jclass "PlayerGameInputCompositeInterface"]))
  (PlayerGameInputCompositeInterface.jinit_0 this)
  this)



