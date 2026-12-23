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
;; package org.allbinary.android.activity

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Runnable.rkt")
(provide (all-defined-out))

(define SimpleProgressActivityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.activity.SimpleProgressActivityInterface")
    (define/public (jm_runOnUiThread_1 _action)
      (raise (JR.newException "AbstractMethodError" "runOnUiThread")))
    (define/public (jm_onSetProgress_2 _value _text)
      (raise (JR.newException "AbstractMethodError" "onSetProgress")))
    (define/public (jm_onDismissProgress_1 _animationSequence)
      (raise (JR.newException "AbstractMethodError" "onDismissProgress")))
    (define/public (jm_onShowProgress_2 _indeterminate _animationSequence)
      (raise (JR.newException "AbstractMethodError" "onShowProgress")))))
(define (SimpleProgressActivityInterface.jclassValue) SimpleProgressActivityInterface%)
(JR.registerType "SimpleProgressActivityInterface" SimpleProgressActivityInterface%)

(define (SimpleProgressActivityInterface.jinit_0 this)
  (void))
(define (SimpleProgressActivityInterface.jnew_0)
  (define this (new SimpleProgressActivityInterface% [jclass "SimpleProgressActivityInterface"]))
  (SimpleProgressActivityInterface.jinit_0 this)
  this)



