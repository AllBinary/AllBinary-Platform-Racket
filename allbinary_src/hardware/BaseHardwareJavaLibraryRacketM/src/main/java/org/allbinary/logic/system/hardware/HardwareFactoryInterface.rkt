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
;; package org.allbinary.logic.system.hardware

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define HardwareFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.HardwareFactoryInterface")))
(define (HardwareFactoryInterface.jclassValue) HardwareFactoryInterface%)
(JR.registerType "HardwareFactoryInterface" HardwareFactoryInterface%)

(define (HardwareFactoryInterface.jinit_0 this)
  (void))
(define (HardwareFactoryInterface.jnew_0)
  (define this (new HardwareFactoryInterface% [jclass "HardwareFactoryInterface"]))
  (HardwareFactoryInterface.jinit_0 this)
  this)



