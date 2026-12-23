#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./CustomMapGeneratorBaseFactory.rkt")
(lazy-require ["./CustomMapGenerator.rkt" (CustomMapGenerator.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./CustomMapGeneratorBaseFactory.rkt"))

(define CustomMapGeneratorFactory%
  (class CustomMapGeneratorBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorFactory")
    (define/override (jm_create_1 _raceTrackGeographicMap)
    (let ()
      (let/ec jreturn
        (jreturn (CustomMapGenerator.jnew_1 _raceTrackGeographicMap)))))))
(define (CustomMapGeneratorFactory.jclassValue) CustomMapGeneratorFactory%)
(JR.registerType "CustomMapGeneratorFactory" CustomMapGeneratorFactory%)

(JR.registerClass! CustomMapGeneratorFactory% CustomMapGeneratorBaseFactory% #f)

(define (CustomMapGeneratorFactory.jinit_0 this)
  (CustomMapGeneratorBaseFactory.jinit_0 this)
  (void))
(define (CustomMapGeneratorFactory.jnew_0)
  (JR.clinitChain CustomMapGeneratorBaseFactory%)
  (define this (new CustomMapGeneratorFactory% [jclass "CustomMapGeneratorFactory"]))
  (CustomMapGeneratorFactory.jinit_0 this)
  this)



