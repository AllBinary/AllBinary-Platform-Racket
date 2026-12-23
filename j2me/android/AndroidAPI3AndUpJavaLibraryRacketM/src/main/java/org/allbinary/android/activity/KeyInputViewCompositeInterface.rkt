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
  "./ViewCompositeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ViewCompositeInterface.rkt"))

(define KeyInputViewCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.activity.KeyInputViewCompositeInterface")
    (define/public (jm_setKeyInputView_1 _keyInputView)
      (raise (JR.newException "AbstractMethodError" "setKeyInputView")))))
(define (KeyInputViewCompositeInterface.jclassValue) KeyInputViewCompositeInterface%)
(JR.registerType "KeyInputViewCompositeInterface" KeyInputViewCompositeInterface%)

(define (KeyInputViewCompositeInterface.jinit_0 this)
  (void))
(define (KeyInputViewCompositeInterface.jnew_0)
  (define this (new KeyInputViewCompositeInterface% [jclass "KeyInputViewCompositeInterface"]))
  (KeyInputViewCompositeInterface.jinit_0 this)
  this)



