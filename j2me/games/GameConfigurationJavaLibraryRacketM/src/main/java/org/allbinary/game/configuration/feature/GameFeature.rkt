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
  "../../../../../allbinary_java.rkt"
  "./Feature.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Feature.rkt"))

(define GameFeature%
  (class Feature%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.feature.GameFeature")))
(define (GameFeature.jclassValue) GameFeature%)
(JR.registerType "GameFeature" GameFeature%)

(JR.registerClass! GameFeature% Feature% #f)

(define (GameFeature.jinit_1 this _name)
  (Feature.jinit_1 this _name)
    (let ()
      (let/ec jreturn
        (void))))
(define (GameFeature.jnew_1 _name)
  (JR.clinitChain Feature%)
  (define this (new GameFeature% [jclass "GameFeature"]))
  (GameFeature.jinit_1 this _name)
  this)



