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
  "../../../../allbinary_java.rkt"
  "./GameInitializationInterfaceFactoryInterface.rkt")
(lazy-require ["./BaseGameInitialization.rkt" (BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION)])
(provide (all-defined-out))
(provide (all-from-out "./GameInitializationInterfaceFactoryInterface.rkt"))

(define BasicBuildGameInitializerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.BasicBuildGameInitializerFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION)))))))
(define (BasicBuildGameInitializerFactory.jclassValue) BasicBuildGameInitializerFactory%)
(JR.registerType "BasicBuildGameInitializerFactory" BasicBuildGameInitializerFactory%)

(define BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY 'jnone)
(define (BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY)
  (when (eq? BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY 'jnone) (set! BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY (BasicBuildGameInitializerFactory.jnew_0)))
  BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY)
(define (BasicBuildGameInitializerFactory.jsetstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY value) (set! BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY value))

(define (BasicBuildGameInitializerFactory.jinit_0 this)
  (void))
(define (BasicBuildGameInitializerFactory.jnew_0)
  (define this (new BasicBuildGameInitializerFactory% [jclass "BasicBuildGameInitializerFactory"]))
  (BasicBuildGameInitializerFactory.jinit_0 this)
  this)



