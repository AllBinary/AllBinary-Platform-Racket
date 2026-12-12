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
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define AnimationEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.AnimationEventHandler")))
(define (AnimationEventHandler.jclassValue) AnimationEventHandler%)
(JR.registerType "AnimationEventHandler" AnimationEventHandler%)

(JR.registerClass! AnimationEventHandler% BasicEventHandler% #f)

(define AnimationEventHandler.jcell_eventHandler 'jnone)
(define (AnimationEventHandler.jstatic_eventHandler)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? AnimationEventHandler.jcell_eventHandler 'jnone) (set! AnimationEventHandler.jcell_eventHandler (AnimationEventHandler.jnew_0)))
  AnimationEventHandler.jcell_eventHandler)
(define (AnimationEventHandler.jsetstatic_eventHandler value)
  (JR.clinitChain BasicEventHandler%) (set! AnimationEventHandler.jcell_eventHandler value))

(define (AnimationEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AnimationEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new AnimationEventHandler% [jclass "AnimationEventHandler"]))
  (AnimationEventHandler.jinit_0 this)
  this)

(define (AnimationEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (AnimationEventHandler.jstatic_eventHandler)))))



