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

(define ViewCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.activity.ViewCompositeInterface")
    (define/public (jm_getRootView_0)
      (raise (JR.newException "AbstractMethodError" "getRootView")))
    (define/public (jm_getView_0)
      (raise (JR.newException "AbstractMethodError" "getView")))
    (define/public (jm_runOnUiThread_1 _action)
      (raise (JR.newException "AbstractMethodError" "runOnUiThread")))))
(define (ViewCompositeInterface.jclassValue) ViewCompositeInterface%)
(JR.registerType "ViewCompositeInterface" ViewCompositeInterface%)

(define (ViewCompositeInterface.jinit_0 this)
  (void))
(define (ViewCompositeInterface.jnew_0)
  (define this (new ViewCompositeInterface% [jclass "ViewCompositeInterface"]))
  (ViewCompositeInterface.jinit_0 this)
  this)



