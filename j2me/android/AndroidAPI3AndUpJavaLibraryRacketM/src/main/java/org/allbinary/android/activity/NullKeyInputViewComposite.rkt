#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "../../../../java/lang/Runnable.rkt"
  "./KeyInputViewCompositeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./KeyInputViewCompositeInterface.rkt"))

(define NullKeyInputViewComposite%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.activity.NullKeyInputViewComposite")
    (define/public (jm_setKeyInputView_1 _keyInputView)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getRootView_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getView_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_runOnUiThread_1 _action)
    (let ()
      (let/ec jreturn (void))))))
(define (NullKeyInputViewComposite.jclassValue) NullKeyInputViewComposite%)
(JR.registerType "NullKeyInputViewComposite" NullKeyInputViewComposite%)

(define NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE 'jnone)
(define (NullKeyInputViewComposite.jstatic_NULL_KEY_INPUT_VIEW_COMPOSITE)
  (when (eq? NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE 'jnone) (set! NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE (NullKeyInputViewComposite.jnew_0)))
  NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE)
(define (NullKeyInputViewComposite.jsetstatic_NULL_KEY_INPUT_VIEW_COMPOSITE value) (set! NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE value))

(define (NullKeyInputViewComposite.jinit_0 this)
  (void))
(define (NullKeyInputViewComposite.jnew_0)
  (define this (new NullKeyInputViewComposite% [jclass "NullKeyInputViewComposite"]))
  (NullKeyInputViewComposite.jinit_0 this)
  this)



