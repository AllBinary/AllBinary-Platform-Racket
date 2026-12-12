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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define DemoGameMidletEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.DemoGameMidletEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_demoGameMidletEventListener JR.null])
      (let/ec jreturn
        (set! _demoGameMidletEventListener _eventListenerInterface)
        (JR.send _demoGameMidletEventListener jm_onDemoGameMidletEvent_1 _eventObject))))))
(define (DemoGameMidletEventHandler.jclassValue) DemoGameMidletEventHandler%)
(JR.registerType "DemoGameMidletEventHandler" DemoGameMidletEventHandler%)

(JR.registerClass! DemoGameMidletEventHandler% BasicEventHandler% #f)

(define DemoGameMidletEventHandler.jcell_gameKeyEventHandler 'jnone)
(define (DemoGameMidletEventHandler.jstatic_gameKeyEventHandler)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? DemoGameMidletEventHandler.jcell_gameKeyEventHandler 'jnone) (set! DemoGameMidletEventHandler.jcell_gameKeyEventHandler (DemoGameMidletEventHandler.jnew_0)))
  DemoGameMidletEventHandler.jcell_gameKeyEventHandler)
(define (DemoGameMidletEventHandler.jsetstatic_gameKeyEventHandler value)
  (JR.clinitChain BasicEventHandler%) (set! DemoGameMidletEventHandler.jcell_gameKeyEventHandler value))

(define (DemoGameMidletEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DemoGameMidletEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new DemoGameMidletEventHandler% [jclass "DemoGameMidletEventHandler"]))
  (DemoGameMidletEventHandler.jinit_0 this)
  this)

(define (DemoGameMidletEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (DemoGameMidletEventHandler.jstatic_gameKeyEventHandler)))))



