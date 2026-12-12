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
;; package org.allbinary.thread

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SynchObject%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.SynchObject")))
(define (SynchObject.jclassValue) SynchObject%)
(JR.registerType "SynchObject" SynchObject%)

(define (SynchObject.jinit_0 this)
  (void))
(define (SynchObject.jnew_0)
  (define this (new SynchObject% [jclass "SynchObject"]))
  (SynchObject.jinit_0 this)
  this)



