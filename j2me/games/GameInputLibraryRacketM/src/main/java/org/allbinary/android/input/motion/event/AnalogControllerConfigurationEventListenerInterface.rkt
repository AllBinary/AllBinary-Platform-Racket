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
;; package org.allbinary.android.input.motion.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define AnalogControllerConfigurationEventListenerInterface%
  (class JObject%
    (super-new)
    (define/public (jm_onAnalogControllerConfigurationEvent_1 _analogControllerConfigurationEvent)
      (raise (JR.newException "AbstractMethodError" "onAnalogControllerConfigurationEvent")))))
(define (AnalogControllerConfigurationEventListenerInterface.jclassValue) AnalogControllerConfigurationEventListenerInterface%)

(define (AnalogControllerConfigurationEventListenerInterface.jinit_0 this)
  (void))
(define (AnalogControllerConfigurationEventListenerInterface.jnew_0)
  (define this (new AnalogControllerConfigurationEventListenerInterface% [jclass "AnalogControllerConfigurationEventListenerInterface"]))
  (AnalogControllerConfigurationEventListenerInterface.jinit_0 this)
  this)



