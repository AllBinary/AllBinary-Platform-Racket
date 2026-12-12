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

(define UpGameKeyEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.event.UpGameKeyEventListenerInterface")
    (define/public (jm_onUpGameKeyEvent_1 _gameKeyEvent)
      (raise (JR.newException "AbstractMethodError" "onUpGameKeyEvent")))))
(define (UpGameKeyEventListenerInterface.jclassValue) UpGameKeyEventListenerInterface%)
(JR.registerType "UpGameKeyEventListenerInterface" UpGameKeyEventListenerInterface%)

(define (UpGameKeyEventListenerInterface.jinit_0 this)
  (void))
(define (UpGameKeyEventListenerInterface.jnew_0)
  (define this (new UpGameKeyEventListenerInterface% [jclass "UpGameKeyEventListenerInterface"]))
  (UpGameKeyEventListenerInterface.jinit_0 this)
  this)



