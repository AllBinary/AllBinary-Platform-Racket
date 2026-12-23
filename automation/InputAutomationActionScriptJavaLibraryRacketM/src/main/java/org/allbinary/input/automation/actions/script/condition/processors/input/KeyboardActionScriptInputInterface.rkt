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
  "../../../../../../../../../java/lang/Integer.rkt"
  "./ProfileActionScriptInputInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ProfileActionScriptInputInterface.rkt"))

(define KeyboardActionScriptInputInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface")
    (define/public (jm_getDelayBetweenKeys_0)
      (raise (JR.newException "AbstractMethodError" "getDelayBetweenKeys")))
    (define/public (jm_getKeyArray_0)
      (raise (JR.newException "AbstractMethodError" "getKeyArray")))
    (define/public (jm_isPress_0)
      (raise (JR.newException "AbstractMethodError" "isPress")))
    (define/public (jm_isRelease_0)
      (raise (JR.newException "AbstractMethodError" "isRelease")))
    (define/public (jm_isNormal_0)
      (raise (JR.newException "AbstractMethodError" "isNormal")))
    (define/public (jm_setPress_1 _press)
      (raise (JR.newException "AbstractMethodError" "setPress")))
    (define/public (jm_setRelease_1 _release)
      (raise (JR.newException "AbstractMethodError" "setRelease")))
    (define/public (jm_setNormal_0)
      (raise (JR.newException "AbstractMethodError" "setNormal")))
    (define/public (jm_getText_0)
      (raise (JR.newException "AbstractMethodError" "getText")))
    (define/public (jm_setText_1 _text)
      (raise (JR.newException "AbstractMethodError" "setText")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (KeyboardActionScriptInputInterface.jclassValue) KeyboardActionScriptInputInterface%)
(JR.registerType "KeyboardActionScriptInputInterface" KeyboardActionScriptInputInterface%)

(define (KeyboardActionScriptInputInterface.jinit_0 this)
  (void))
(define (KeyboardActionScriptInputInterface.jnew_0)
  (define this (new KeyboardActionScriptInputInterface% [jclass "KeyboardActionScriptInputInterface"]))
  (KeyboardActionScriptInputInterface.jinit_0 this)
  this)



