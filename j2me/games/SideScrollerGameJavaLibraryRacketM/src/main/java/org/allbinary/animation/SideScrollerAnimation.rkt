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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SideScrollerAnimation%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.SideScrollerAnimation")
    (define/public (jm_jump_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_walk_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_crouch_0)
    (let ()
      (let/ec jreturn (void))))))
(define (SideScrollerAnimation.jclassValue) SideScrollerAnimation%)
(JR.registerType "SideScrollerAnimation" SideScrollerAnimation%)

(define (SideScrollerAnimation.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SideScrollerAnimation.jnew_0)
  (define this (new SideScrollerAnimation% [jclass "SideScrollerAnimation"]))
  (SideScrollerAnimation.jinit_0 this)
  this)



