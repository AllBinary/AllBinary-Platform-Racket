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
;; package org.allbinary.game.layer.capital.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define CapitalEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.capital.event.CapitalEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_capitalEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _capitalEventListenerInterface _eventListenerInterface)
        (JR.send _capitalEventListenerInterface jm_onCapitalChangeEvent_1 _eventObject))))))
(define (CapitalEventHandler.jclassValue) CapitalEventHandler%)
(JR.registerType "CapitalEventHandler" CapitalEventHandler%)

(JR.registerClass! CapitalEventHandler% BasicEventHandler% #f)

(define (CapitalEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CapitalEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new CapitalEventHandler% [jclass "CapitalEventHandler"]))
  (CapitalEventHandler.jinit_0 this)
  this)



