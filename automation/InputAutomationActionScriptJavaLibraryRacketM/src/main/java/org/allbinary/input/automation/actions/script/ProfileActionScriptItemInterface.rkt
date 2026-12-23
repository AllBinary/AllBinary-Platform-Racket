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
;; package org.allbinary.input.automation.actions.script

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))

(define ProfileActionScriptItemInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.ProfileActionScriptItemInterface")
    (define/public (jm_process_1 _frame)
      (raise (JR.newException "AbstractMethodError" "process")))))
(define (ProfileActionScriptItemInterface.jclassValue) ProfileActionScriptItemInterface%)
(JR.registerType "ProfileActionScriptItemInterface" ProfileActionScriptItemInterface%)

(define (ProfileActionScriptItemInterface.jinit_0 this)
  (void))
(define (ProfileActionScriptItemInterface.jnew_0)
  (define this (new ProfileActionScriptItemInterface% [jclass "ProfileActionScriptItemInterface"]))
  (ProfileActionScriptItemInterface.jinit_0 this)
  this)



