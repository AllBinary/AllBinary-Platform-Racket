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
  "../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define PressGameKeyEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.event.PressGameKeyEventListenerInterface")
    (define/public (jm_onPressGameKeyEvent_1 _gameKeyEvent)
      (raise (JR.newException "AbstractMethodError" "onPressGameKeyEvent")))))
(define (PressGameKeyEventListenerInterface.jclassValue) PressGameKeyEventListenerInterface%)
(JR.registerType "PressGameKeyEventListenerInterface" PressGameKeyEventListenerInterface%)

(define (PressGameKeyEventListenerInterface.jinit_0 this)
  (void))
(define (PressGameKeyEventListenerInterface.jnew_0)
  (define this (new PressGameKeyEventListenerInterface% [jclass "PressGameKeyEventListenerInterface"]))
  (PressGameKeyEventListenerInterface.jinit_0 this)
  this)



