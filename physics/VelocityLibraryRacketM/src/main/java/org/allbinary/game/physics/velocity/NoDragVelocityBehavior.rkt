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
;; package org.allbinary.game.physics.velocity

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./VelocityBehaviorBase.rkt")
(provide (all-defined-out))
(provide (all-from-out "./VelocityBehaviorBase.rkt"))

(define NoDragVelocityBehavior%
  (class VelocityBehaviorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.physics.velocity.NoDragVelocityBehavior")))
(define (NoDragVelocityBehavior.jclassValue) NoDragVelocityBehavior%)
(JR.registerType "NoDragVelocityBehavior" NoDragVelocityBehavior%)

(JR.registerClass! NoDragVelocityBehavior% VelocityBehaviorBase% #f)

(define NoDragVelocityBehavior.jcell_instance 'jnone)
(define (NoDragVelocityBehavior.jstatic_instance)
  (JR.clinitChain VelocityBehaviorBase%)
  (when (eq? NoDragVelocityBehavior.jcell_instance 'jnone) (set! NoDragVelocityBehavior.jcell_instance (NoDragVelocityBehavior.jnew_0)))
  NoDragVelocityBehavior.jcell_instance)
(define (NoDragVelocityBehavior.jsetstatic_instance value)
  (JR.clinitChain VelocityBehaviorBase%) (set! NoDragVelocityBehavior.jcell_instance value))

(define (NoDragVelocityBehavior.jinit_0 this)
  (VelocityBehaviorBase.jinit_0 this)
  (void))
(define (NoDragVelocityBehavior.jnew_0)
  (JR.clinitChain VelocityBehaviorBase%)
  (define this (new NoDragVelocityBehavior% [jclass "NoDragVelocityBehavior"]))
  (NoDragVelocityBehavior.jinit_0 this)
  this)



