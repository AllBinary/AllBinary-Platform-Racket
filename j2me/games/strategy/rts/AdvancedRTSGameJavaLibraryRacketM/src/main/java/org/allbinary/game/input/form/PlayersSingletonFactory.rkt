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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PlayersSingletonFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.PlayersSingletonFactory")))
(define (PlayersSingletonFactory.jclassValue) PlayersSingletonFactory%)
(JR.registerType "PlayersSingletonFactory" PlayersSingletonFactory%)

(define PlayersSingletonFactory.jcell_total 'jnone)
(define (PlayersSingletonFactory.jstatic_total)
  (when (eq? PlayersSingletonFactory.jcell_total 'jnone) (set! PlayersSingletonFactory.jcell_total 0))
  PlayersSingletonFactory.jcell_total)
(define (PlayersSingletonFactory.jsetstatic_total value) (set! PlayersSingletonFactory.jcell_total value))

(define (PlayersSingletonFactory.jinit_0 this)
  (void))
(define (PlayersSingletonFactory.jnew_0)
  (define this (new PlayersSingletonFactory% [jclass "PlayersSingletonFactory"]))
  (PlayersSingletonFactory.jinit_0 this)
  this)



