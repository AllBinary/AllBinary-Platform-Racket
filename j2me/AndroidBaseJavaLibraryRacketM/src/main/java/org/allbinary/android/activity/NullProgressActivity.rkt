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
  "./ProgressActivityInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ProgressActivityInterface.rkt"))

(define NullProgressActivity%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.activity.NullProgressActivity")
    (define/public (jm_runOnUiThread_1 _action)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onDismissTitleProgressBar_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onShowTitleProgressBar_2 _value _indeterminate)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onTitleProgressBarSetProgress_1 _value)
    (let ()
      (let/ec jreturn (void))))))
(define (NullProgressActivity.jclassValue) NullProgressActivity%)
(JR.registerType "NullProgressActivity" NullProgressActivity%)

(define NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY 'jnone)
(define (NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY)
  (when (eq? NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY 'jnone) (set! NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY (NullProgressActivity.jnew_0)))
  NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY)
(define (NullProgressActivity.jsetstatic_NULL_PROGRESS_ACTIVITY value) (set! NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY value))

(define (NullProgressActivity.jinit_0 this)
  (void))
(define (NullProgressActivity.jnew_0)
  (define this (new NullProgressActivity% [jclass "NullProgressActivity"]))
  (NullProgressActivity.jinit_0 this)
  this)



