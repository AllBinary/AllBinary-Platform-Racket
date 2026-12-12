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
;; package org.allbinary.logic.io

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/DataOutputStream.rkt"
  "../../../../java/io/OutputStream.rkt")
(provide (all-defined-out))

(define AbDataOutputStream%
  (class DataOutputStream%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.AbDataOutputStream")))
(define (AbDataOutputStream.jclassValue) AbDataOutputStream%)
(JR.registerType "AbDataOutputStream" AbDataOutputStream%)

(define (AbDataOutputStream.jinit_1 this _out)
  (JR.superInit this 'jsuper_1 _out)
    (let ()
      (let/ec jreturn
        (void))))
(define (AbDataOutputStream.jnew_1 _out)
  (define this (new AbDataOutputStream% [jclass "AbDataOutputStream"]))
  (AbDataOutputStream.jinit_1 this _out)
  this)



