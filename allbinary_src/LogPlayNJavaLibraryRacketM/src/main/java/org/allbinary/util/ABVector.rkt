#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
  "../../../java/util/Vector.rkt")
(provide (all-defined-out))

(define ABVector%
  (class Vector%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.ABVector")))
(define (ABVector.jclassValue) ABVector%)
(JR.registerType "ABVector" ABVector%)

(define (ABVector.jinit_0 this)
  (void))
(define (ABVector.jnew_0)
  (define this (new ABVector% [jclass "ABVector"]))
  (ABVector.jinit_0 this)
  this)



