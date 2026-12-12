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
;; package org.allbinary.game.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameInitializationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GameInitializationInterface")
    (define/public (jm_init_3 _abeClientInformation _commandListener _level)
      (raise (JR.newException "AbstractMethodError" "init")))))
(define (GameInitializationInterface.jclassValue) GameInitializationInterface%)
(JR.registerType "GameInitializationInterface" GameInitializationInterface%)

(define (GameInitializationInterface.jinit_0 this)
  (void))
(define (GameInitializationInterface.jnew_0)
  (define this (new GameInitializationInterface% [jclass "GameInitializationInterface"]))
  (GameInitializationInterface.jinit_0 this)
  this)



