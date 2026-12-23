#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.game.rts.technology.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define TechEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.rts.technology.event.TechEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_techEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _techEventListenerInterface _eventListenerInterface)
        (JR.send _techEventListenerInterface jm_onTechEvent_1 _eventObject))))))
(define (TechEventHandler.jclassValue) TechEventHandler%)
(JR.registerType "TechEventHandler" TechEventHandler%)

(JR.registerClass! TechEventHandler% BasicEventHandler% #f)

(define TechEventHandler.jcell_eventHandler 'jnone)
(define (TechEventHandler.jstatic_eventHandler)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? TechEventHandler.jcell_eventHandler 'jnone) (set! TechEventHandler.jcell_eventHandler (TechEventHandler.jnew_0)))
  TechEventHandler.jcell_eventHandler)
(define (TechEventHandler.jsetstatic_eventHandler value)
  (JR.clinitChain BasicEventHandler%) (set! TechEventHandler.jcell_eventHandler value))

(define (TechEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TechEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new TechEventHandler% [jclass "TechEventHandler"]))
  (TechEventHandler.jinit_0 this)
  this)

(define (TechEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (TechEventHandler.jstatic_eventHandler)))))



