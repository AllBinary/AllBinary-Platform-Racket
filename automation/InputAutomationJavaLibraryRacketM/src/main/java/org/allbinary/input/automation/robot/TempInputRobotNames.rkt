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
;; package org.allbinary.input.automation.robot

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TempInputRobotNames%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.TempInputRobotNames")))
(define (TempInputRobotNames.jclassValue) TempInputRobotNames%)
(JR.registerType "TempInputRobotNames" TempInputRobotNames%)

(define TempInputRobotNames.jcell_LOW_NAME 'jnone)
(define (TempInputRobotNames.jstatic_LOW_NAME)
  (when (eq? TempInputRobotNames.jcell_LOW_NAME 'jnone) (set! TempInputRobotNames.jcell_LOW_NAME "Low Level"))
  TempInputRobotNames.jcell_LOW_NAME)
(define (TempInputRobotNames.jsetstatic_LOW_NAME value) (set! TempInputRobotNames.jcell_LOW_NAME value))

(define TempInputRobotNames.jcell_SYS_NAME 'jnone)
(define (TempInputRobotNames.jstatic_SYS_NAME)
  (when (eq? TempInputRobotNames.jcell_SYS_NAME 'jnone) (set! TempInputRobotNames.jcell_SYS_NAME "System Drivers"))
  TempInputRobotNames.jcell_SYS_NAME)
(define (TempInputRobotNames.jsetstatic_SYS_NAME value) (set! TempInputRobotNames.jcell_SYS_NAME value))

(define TempInputRobotNames.jcell_DX_NAME 'jnone)
(define (TempInputRobotNames.jstatic_DX_NAME)
  (when (eq? TempInputRobotNames.jcell_DX_NAME 'jnone) (set! TempInputRobotNames.jcell_DX_NAME "DirectX"))
  TempInputRobotNames.jcell_DX_NAME)
(define (TempInputRobotNames.jsetstatic_DX_NAME value) (set! TempInputRobotNames.jcell_DX_NAME value))

(define (TempInputRobotNames.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TempInputRobotNames.jnew_0)
  (define this (new TempInputRobotNames% [jclass "TempInputRobotNames"]))
  (TempInputRobotNames.jinit_0 this)
  this)



