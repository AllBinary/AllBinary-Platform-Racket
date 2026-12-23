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
  "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define CapitalEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.capital.event.CapitalEventListenerInterface")
    (define/public (jm_onCapitalChangeEvent_1 _event)
      (raise (JR.newException "AbstractMethodError" "onCapitalChangeEvent")))))
(define (CapitalEventListenerInterface.jclassValue) CapitalEventListenerInterface%)
(JR.registerType "CapitalEventListenerInterface" CapitalEventListenerInterface%)

(define (CapitalEventListenerInterface.jinit_0 this)
  (void))
(define (CapitalEventListenerInterface.jnew_0)
  (define this (new CapitalEventListenerInterface% [jclass "CapitalEventListenerInterface"]))
  (CapitalEventListenerInterface.jinit_0 this)
  this)



