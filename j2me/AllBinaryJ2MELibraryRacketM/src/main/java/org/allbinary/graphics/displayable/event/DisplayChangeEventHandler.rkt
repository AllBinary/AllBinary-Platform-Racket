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
;; package org.allbinary.graphics.displayable.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define DisplayChangeEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_displayChangeEventListener JR.null])
      (let/ec jreturn
        (set! _displayChangeEventListener _eventListenerInterface)
        (JR.send _displayChangeEventListener jm_onDisplayChangeEvent_1 _eventObject))))))
(define (DisplayChangeEventHandler.jclassValue) DisplayChangeEventHandler%)
(JR.registerType "DisplayChangeEventHandler" DisplayChangeEventHandler%)

(JR.registerClass! DisplayChangeEventHandler% BasicEventHandler% #f)

(define DisplayChangeEventHandler.jcell_SINGLETON 'jnone)
(define (DisplayChangeEventHandler.jstatic_SINGLETON)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? DisplayChangeEventHandler.jcell_SINGLETON 'jnone) (set! DisplayChangeEventHandler.jcell_SINGLETON (DisplayChangeEventHandler.jnew_0)))
  DisplayChangeEventHandler.jcell_SINGLETON)
(define (DisplayChangeEventHandler.jsetstatic_SINGLETON value)
  (JR.clinitChain BasicEventHandler%) (set! DisplayChangeEventHandler.jcell_SINGLETON value))

(define (DisplayChangeEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DisplayChangeEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new DisplayChangeEventHandler% [jclass "DisplayChangeEventHandler"]))
  (DisplayChangeEventHandler.jinit_0 this)
  this)

(define (DisplayChangeEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (DisplayChangeEventHandler.jstatic_SINGLETON)))))



