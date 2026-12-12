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
;; package org.allbinary.debug

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DebugInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.debug.DebugInterface")
    (define/public (jm_start_0)
      (raise (JR.newException "AbstractMethodError" "start")))
    (define/public (jm_stop_0)
      (raise (JR.newException "AbstractMethodError" "stop")))
    (define/public (jm_getStartTime_0)
      (raise (JR.newException "AbstractMethodError" "getStartTime")))
    (define/public (jm_getMaxTime_0)
      (raise (JR.newException "AbstractMethodError" "getMaxTime")))
    (define/public (jm_isRunning_0)
      (raise (JR.newException "AbstractMethodError" "isRunning")))))
(define (DebugInterface.jclassValue) DebugInterface%)
(JR.registerType "DebugInterface" DebugInterface%)

(define (DebugInterface.jinit_0 this)
  (void))
(define (DebugInterface.jnew_0)
  (define this (new DebugInterface% [jclass "DebugInterface"]))
  (DebugInterface.jinit_0 this)
  this)



