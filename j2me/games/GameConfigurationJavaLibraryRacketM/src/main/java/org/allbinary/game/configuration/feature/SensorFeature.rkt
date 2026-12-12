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

(define SensorFeature%
  (class Feature%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.feature.SensorFeature")))
(define (SensorFeature.jclassValue) SensorFeature%)
(JR.registerType "SensorFeature" SensorFeature%)

(JR.registerClass! SensorFeature% Feature% #f)

(define (SensorFeature.jinit_1 this _name)
  (Feature.jinit_1 this _name)
    (let ()
      (let/ec jreturn
        (void))))
(define (SensorFeature.jnew_1 _name)
  (JR.clinitChain Feature%)
  (define this (new SensorFeature% [jclass "SensorFeature"]))
  (SensorFeature.jinit_1 this _name)
  this)



