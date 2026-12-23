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

(define ProgressActivityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.activity.ProgressActivityInterface")
    (define/public (jm_runOnUiThread_1 _action)
      (raise (JR.newException "AbstractMethodError" "runOnUiThread")))
    (define/public (jm_onDismissTitleProgressBar_0)
      (raise (JR.newException "AbstractMethodError" "onDismissTitleProgressBar")))
    (define/public (jm_onShowTitleProgressBar_2 _value _indeterminate)
      (raise (JR.newException "AbstractMethodError" "onShowTitleProgressBar")))
    (define/public (jm_onTitleProgressBarSetProgress_1 _value)
      (raise (JR.newException "AbstractMethodError" "onTitleProgressBarSetProgress")))))
(define (ProgressActivityInterface.jclassValue) ProgressActivityInterface%)
(JR.registerType "ProgressActivityInterface" ProgressActivityInterface%)

(define (ProgressActivityInterface.jinit_0 this)
  (void))
(define (ProgressActivityInterface.jnew_0)
  (define this (new ProgressActivityInterface% [jclass "ProgressActivityInterface"]))
  (ProgressActivityInterface.jinit_0 this)
  this)



