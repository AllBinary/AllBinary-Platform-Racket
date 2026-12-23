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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "./ProfileActionScriptOutputInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ProfileActionScriptOutputInterface.rkt"))

(define ImageActionScriptOutputInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface")
    (define/public (jm_getImageTypes_0)
      (raise (JR.newException "AbstractMethodError" "getImageTypes")))
    (define/public (jm_setImageTypes_1 _imageTypes)
      (raise (JR.newException "AbstractMethodError" "setImageTypes")))
    (define/public (jm_isSaved_0)
      (raise (JR.newException "AbstractMethodError" "isSaved")))
    (define/public (jm_setSaved_1 _saved)
      (raise (JR.newException "AbstractMethodError" "setSaved")))
    (define/public (jm_isDisplay_0)
      (raise (JR.newException "AbstractMethodError" "isDisplay")))
    (define/public (jm_setDisplay_1 _display)
      (raise (JR.newException "AbstractMethodError" "setDisplay")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (ImageActionScriptOutputInterface.jclassValue) ImageActionScriptOutputInterface%)
(JR.registerType "ImageActionScriptOutputInterface" ImageActionScriptOutputInterface%)

(define (ImageActionScriptOutputInterface.jinit_0 this)
  (void))
(define (ImageActionScriptOutputInterface.jnew_0)
  (define this (new ImageActionScriptOutputInterface% [jclass "ImageActionScriptOutputInterface"]))
  (ImageActionScriptOutputInterface.jinit_0 this)
  this)



