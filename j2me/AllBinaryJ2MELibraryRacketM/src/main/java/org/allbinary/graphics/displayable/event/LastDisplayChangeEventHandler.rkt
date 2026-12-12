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
;; package org.allbinary.graphics.displayable.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define LastDisplayChangeEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_displayChangeEventListener JR.null])
      (let/ec jreturn
        (set! _displayChangeEventListener _eventListenerInterface)
        (JR.send _displayChangeEventListener jm_onDisplayChangeEvent_1 _eventObject))))))
(define (LastDisplayChangeEventHandler.jclassValue) LastDisplayChangeEventHandler%)
(JR.registerType "LastDisplayChangeEventHandler" LastDisplayChangeEventHandler%)

(JR.registerClass! LastDisplayChangeEventHandler% BasicEventHandler% #f)

(define LastDisplayChangeEventHandler.jcell_SINGLETON 'jnone)
(define (LastDisplayChangeEventHandler.jstatic_SINGLETON)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? LastDisplayChangeEventHandler.jcell_SINGLETON 'jnone) (set! LastDisplayChangeEventHandler.jcell_SINGLETON (LastDisplayChangeEventHandler.jnew_0)))
  LastDisplayChangeEventHandler.jcell_SINGLETON)
(define (LastDisplayChangeEventHandler.jsetstatic_SINGLETON value)
  (JR.clinitChain BasicEventHandler%) (set! LastDisplayChangeEventHandler.jcell_SINGLETON value))

(define (LastDisplayChangeEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LastDisplayChangeEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new LastDisplayChangeEventHandler% [jclass "LastDisplayChangeEventHandler"]))
  (LastDisplayChangeEventHandler.jinit_0 this)
  this)

(define (LastDisplayChangeEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (LastDisplayChangeEventHandler.jstatic_SINGLETON)))))



