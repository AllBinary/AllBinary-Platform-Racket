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
;; package org.allbinary.input.automation.actions.script.condition

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/awt/Point.rkt")
(provide (all-defined-out))

(define ColorAtActionScriptConditionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface")
    (define/public (jm_getPoint_0)
      (raise (JR.newException "AbstractMethodError" "getPoint")))
    (define/public (jm_setPoint_1 _point)
      (raise (JR.newException "AbstractMethodError" "setPoint")))
    (define/public (jm_getColorRangeInterface_0)
      (raise (JR.newException "AbstractMethodError" "getColorRangeInterface")))
    (define/public (jm_setColorRangeInterface_1 _colorRangeInterface)
      (raise (JR.newException "AbstractMethodError" "setColorRangeInterface")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (ColorAtActionScriptConditionInterface.jclassValue) ColorAtActionScriptConditionInterface%)
(JR.registerType "ColorAtActionScriptConditionInterface" ColorAtActionScriptConditionInterface%)

(define (ColorAtActionScriptConditionInterface.jinit_0 this)
  (void))
(define (ColorAtActionScriptConditionInterface.jnew_0)
  (define this (new ColorAtActionScriptConditionInterface% [jclass "ColorAtActionScriptConditionInterface"]))
  (ColorAtActionScriptConditionInterface.jinit_0 this)
  this)



