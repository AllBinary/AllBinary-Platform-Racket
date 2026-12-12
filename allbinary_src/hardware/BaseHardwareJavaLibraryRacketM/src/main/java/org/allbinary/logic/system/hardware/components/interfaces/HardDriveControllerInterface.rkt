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
;; package org.allbinary.logic.system.hardware.components.interfaces

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define HardDriveControllerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface")))
(define (HardDriveControllerInterface.jclassValue) HardDriveControllerInterface%)
(JR.registerType "HardDriveControllerInterface" HardDriveControllerInterface%)

(define (HardDriveControllerInterface.jinit_0 this)
  (void))
(define (HardDriveControllerInterface.jnew_0)
  (define this (new HardDriveControllerInterface% [jclass "HardDriveControllerInterface"]))
  (HardDriveControllerInterface.jinit_0 this)
  this)



