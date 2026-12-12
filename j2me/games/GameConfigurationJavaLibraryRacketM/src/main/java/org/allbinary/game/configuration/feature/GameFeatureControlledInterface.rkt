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
;; package org.allbinary.game.configuration.feature

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameFeatureControlledInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.feature.GameFeatureControlledInterface")
    (define/public (jm_init_1 _level)
      (raise (JR.newException "AbstractMethodError" "init")))
    (define/public (jm_isFeature_0)
      (raise (JR.newException "AbstractMethodError" "isFeature")))
    (define/public (jm_isLoadingLevel_1 _level)
      (raise (JR.newException "AbstractMethodError" "isLoadingLevel")))))
(define (GameFeatureControlledInterface.jclassValue) GameFeatureControlledInterface%)
(JR.registerType "GameFeatureControlledInterface" GameFeatureControlledInterface%)

(define (GameFeatureControlledInterface.jinit_0 this)
  (void))
(define (GameFeatureControlledInterface.jnew_0)
  (define this (new GameFeatureControlledInterface% [jclass "GameFeatureControlledInterface"]))
  (GameFeatureControlledInterface.jinit_0 this)
  this)



