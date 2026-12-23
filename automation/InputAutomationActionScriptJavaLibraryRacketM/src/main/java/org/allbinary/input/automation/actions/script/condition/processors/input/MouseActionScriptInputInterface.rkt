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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/awt/Point.rkt"
  "./ProfileActionScriptInputInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ProfileActionScriptInputInterface.rkt"))

(define MouseActionScriptInputInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface")
    (define/public (jm_setPoint_1 _point)
      (raise (JR.newException "AbstractMethodError" "setPoint")))
    (define/public (jm_getPoint_0)
      (raise (JR.newException "AbstractMethodError" "getPoint")))
    (define/public (jm_getButtonClicks_0)
      (raise (JR.newException "AbstractMethodError" "getButtonClicks")))
    (define/public (jm_setButtonClicks_1 _buttons)
      (raise (JR.newException "AbstractMethodError" "setButtonClicks")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (MouseActionScriptInputInterface.jclassValue) MouseActionScriptInputInterface%)
(JR.registerType "MouseActionScriptInputInterface" MouseActionScriptInputInterface%)

(define (MouseActionScriptInputInterface.jinit_0 this)
  (void))
(define (MouseActionScriptInputInterface.jnew_0)
  (define this (new MouseActionScriptInputInterface% [jclass "MouseActionScriptInputInterface"]))
  (MouseActionScriptInputInterface.jinit_0 this)
  this)



