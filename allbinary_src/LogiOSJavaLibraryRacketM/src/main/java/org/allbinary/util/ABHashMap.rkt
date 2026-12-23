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
  "../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define ABHashMap%
  (class HashMap%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.ABHashMap")))
(define (ABHashMap.jclassValue) ABHashMap%)
(JR.registerType "ABHashMap" ABHashMap%)

(define (ABHashMap.jinit_0 this)
  (void))
(define (ABHashMap.jnew_0)
  (define this (new ABHashMap% [jclass "ABHashMap"]))
  (ABHashMap.jinit_0 this)
  this)



