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
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["./CustomMapGeneratorBase.rkt" (CustomMapGeneratorBase.jnew_0)])
(provide (all-defined-out))

(define CustomMapGeneratorBaseFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory")
    (define/public (jm_create_1 _raceTrackGeographicMap)
    (let ()
      (let/ec jreturn
        (jreturn (CustomMapGeneratorBase.jnew_0)))))))
(define (CustomMapGeneratorBaseFactory.jclassValue) CustomMapGeneratorBaseFactory%)
(JR.registerType "CustomMapGeneratorBaseFactory" CustomMapGeneratorBaseFactory%)

(define CustomMapGeneratorBaseFactory.jcell_instance 'jnone)
(define (CustomMapGeneratorBaseFactory.jstatic_instance)
  (when (eq? CustomMapGeneratorBaseFactory.jcell_instance 'jnone) (set! CustomMapGeneratorBaseFactory.jcell_instance (CustomMapGeneratorBaseFactory.jnew_0)))
  CustomMapGeneratorBaseFactory.jcell_instance)
(define (CustomMapGeneratorBaseFactory.jsetstatic_instance value) (set! CustomMapGeneratorBaseFactory.jcell_instance value))

(define (CustomMapGeneratorBaseFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CustomMapGeneratorBaseFactory.jnew_0)
  (define this (new CustomMapGeneratorBaseFactory% [jclass "CustomMapGeneratorBaseFactory"]))
  (CustomMapGeneratorBaseFactory.jinit_0 this)
  this)

(define (CustomMapGeneratorBaseFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CustomMapGeneratorBaseFactory.jstatic_instance)))))



