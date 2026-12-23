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
  "../../../../allbinary_java.rkt"
  "./BaseViewWrapper.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BaseViewWrapper.rkt"))

(define ViewWrapper%
  (class BaseViewWrapper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.view.ViewWrapper")
    (field [f_view JR.null])
    (define/override (jm_invalidate_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_view this) jm_invalidate_0))))
    (define/override (jm_postInvalidate_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_view this) jm_postInvalidate_0))))))
(define (ViewWrapper.jclassValue) ViewWrapper%)
(JR.registerType "ViewWrapper" ViewWrapper%)

(JR.registerClass! ViewWrapper% BaseViewWrapper% #f)

(define (ViewWrapper.jinit_1 this _view)
  (BaseViewWrapper.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_view this _view))))
(define (ViewWrapper.jnew_1 _view)
  (JR.clinitChain BaseViewWrapper%)
  (define this (new ViewWrapper% [jclass "ViewWrapper"]))
  (ViewWrapper.jinit_1 this _view)
  this)



