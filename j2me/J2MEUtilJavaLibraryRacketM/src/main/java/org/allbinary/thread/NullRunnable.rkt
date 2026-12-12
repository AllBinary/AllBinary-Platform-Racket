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
;; package org.allbinary.thread

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./ARunnable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ARunnable.rkt"))

(define NullRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.NullRunnable")))
(define (NullRunnable.jclassValue) NullRunnable%)
(JR.registerType "NullRunnable" NullRunnable%)

(JR.registerClass! NullRunnable% ARunnable% #f)

(define NullRunnable.jcell_instance 'jnone)
(define (NullRunnable.jstatic_instance)
  (JR.clinitChain ARunnable%)
  (when (eq? NullRunnable.jcell_instance 'jnone) (set! NullRunnable.jcell_instance (NullRunnable.jnew_0)))
  NullRunnable.jcell_instance)
(define (NullRunnable.jsetstatic_instance value)
  (JR.clinitChain ARunnable%) (set! NullRunnable.jcell_instance value))

(define (NullRunnable.jinit_0 this)
  (ARunnable.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NullRunnable.jnew_0)
  (JR.clinitChain ARunnable%)
  (define this (new NullRunnable% [jclass "NullRunnable"]))
  (NullRunnable.jinit_0 this)
  this)

(define (NullRunnable.jm_getInstance_0)
  (JR.clinitChain ARunnable%)
    (let ()
      (let/ec jreturn
        (jreturn (NullRunnable.jstatic_instance)))))



