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
;; package org.allbinary.android.view

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BaseViewWrapper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.view.BaseViewWrapper")
    (define/public (jm_invalidate_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_postInvalidate_0)
    (let ()
      (let/ec jreturn (void))))))
(define (BaseViewWrapper.jclassValue) BaseViewWrapper%)
(JR.registerType "BaseViewWrapper" BaseViewWrapper%)

(define BaseViewWrapper.jcell_NULL_VIEW_WRAPPER 'jnone)
(define (BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER)
  (when (eq? BaseViewWrapper.jcell_NULL_VIEW_WRAPPER 'jnone) (set! BaseViewWrapper.jcell_NULL_VIEW_WRAPPER (BaseViewWrapper.jnew_0)))
  BaseViewWrapper.jcell_NULL_VIEW_WRAPPER)
(define (BaseViewWrapper.jsetstatic_NULL_VIEW_WRAPPER value) (set! BaseViewWrapper.jcell_NULL_VIEW_WRAPPER value))

(define (BaseViewWrapper.jinit_0 this)
  (void))
(define (BaseViewWrapper.jnew_0)
  (define this (new BaseViewWrapper% [jclass "BaseViewWrapper"]))
  (BaseViewWrapper.jinit_0 this)
  this)



