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
  "../../../java/util/HashSet.rkt")
(provide (all-defined-out))

(define ABHashSet%
  (class HashSet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.ABHashSet")))
(define (ABHashSet.jclassValue) ABHashSet%)
(JR.registerType "ABHashSet" ABHashSet%)

(define (ABHashSet.jinit_0 this)
  (void))
(define (ABHashSet.jnew_0)
  (define this (new ABHashSet% [jclass "ABHashSet"]))
  (ABHashSet.jinit_0 this)
  this)



