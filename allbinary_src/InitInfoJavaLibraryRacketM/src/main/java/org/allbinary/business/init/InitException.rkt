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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InitException%
  (class Exception%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InitException")))
(define (InitException.jclassValue) InitException%)
(JR.registerType "InitException" InitException%)

(define (InitException.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InitException.jnew_0)
  (define this (new InitException% [jclass "InitException"]))
  (InitException.jinit_0 this)
  this)

(define (InitException.jinit_1 this _msg)
  (JR.superInit this 'jsuper_1 _msg)
    (let ()
      (let/ec jreturn
        (void))))
(define (InitException.jnew_1 _msg)
  (define this (new InitException% [jclass "InitException"]))
  (InitException.jinit_1 this _msg)
  this)



