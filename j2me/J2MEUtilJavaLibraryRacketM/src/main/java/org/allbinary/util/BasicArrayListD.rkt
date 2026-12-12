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
;; package org.allbinary.util

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./BasicArrayListS.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BasicArrayListS.rkt"))

(define BasicArrayListD%
  (class BasicArrayListS%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.BasicArrayListD")))
(define (BasicArrayListD.jclassValue) BasicArrayListD%)
(JR.registerType "BasicArrayListD" BasicArrayListD%)

(JR.registerClass! BasicArrayListD% BasicArrayListS% #f)

(define (BasicArrayListD.jinit_0 this)
  (BasicArrayListS.jinit_1 this 7)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicArrayListD.jnew_0)
  (JR.clinitChain BasicArrayListS%)
  (define this (new BasicArrayListD% [jclass "BasicArrayListD"]))
  (BasicArrayListD.jinit_0 this)
  this)



