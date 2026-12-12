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
;; package org.allbinary.game.input.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DownGameKeyEventListenerInterface.rkt"
  "./UpGameKeyEventListenerInterface.rkt"
  "./PressGameKeyEventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./DownGameKeyEventListenerInterface.rkt"))
(provide (all-from-out "./UpGameKeyEventListenerInterface.rkt"))
(provide (all-from-out "./PressGameKeyEventListenerInterface.rkt"))

(define GameKeyEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.event.GameKeyEventListenerInterface")))
(define (GameKeyEventListenerInterface.jclassValue) GameKeyEventListenerInterface%)
(JR.registerType "GameKeyEventListenerInterface" GameKeyEventListenerInterface%)

(define (GameKeyEventListenerInterface.jinit_0 this)
  (void))
(define (GameKeyEventListenerInterface.jnew_0)
  (define this (new GameKeyEventListenerInterface% [jclass "GameKeyEventListenerInterface"]))
  (GameKeyEventListenerInterface.jinit_0 this)
  this)



