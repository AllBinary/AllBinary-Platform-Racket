#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["./SensorAction.rkt" (SensorAction.jnew_1)])
(provide (all-defined-out))

(define SensorActionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.SensorActionFactory")
    (field [f_ATTACK JR.null])
    (field [f_EVADE JR.null])))
(define (SensorActionFactory.jclassValue) SensorActionFactory%)
(JR.registerType "SensorActionFactory" SensorActionFactory%)

(define SensorActionFactory.jcell_instance 'jnone)
(define (SensorActionFactory.jstatic_instance)
  (when (eq? SensorActionFactory.jcell_instance 'jnone) (set! SensorActionFactory.jcell_instance (SensorActionFactory.jnew_0)))
  SensorActionFactory.jcell_instance)
(define (SensorActionFactory.jsetstatic_instance value) (set! SensorActionFactory.jcell_instance value))

(define (SensorActionFactory.jinit_0 this)
    (set-field! f_ATTACK this (SensorAction.jnew_1 "Attack"))
    (set-field! f_EVADE this (SensorAction.jnew_1 "Evade"))
    (let ()
      (let/ec jreturn (void))))
(define (SensorActionFactory.jnew_0)
  (define this (new SensorActionFactory% [jclass "SensorActionFactory"]))
  (SensorActionFactory.jinit_0 this)
  this)

(define (SensorActionFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SensorActionFactory.jstatic_instance)))))



