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
;; package org.allbinary.canvas

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Processor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.canvas.Processor")
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processt_1 _timeDelta)
    (let ()
      (let/ec jreturn (void))))))
(define (Processor.jclassValue) Processor%)
(JR.registerType "Processor" Processor%)

(define Processor.jcell_SINGLETON 'jnone)
(define (Processor.jstatic_SINGLETON)
  (when (eq? Processor.jcell_SINGLETON 'jnone) (set! Processor.jcell_SINGLETON (Processor.jnew_0)))
  Processor.jcell_SINGLETON)
(define (Processor.jsetstatic_SINGLETON value) (set! Processor.jcell_SINGLETON value))

(define (Processor.jinit_0 this)
  (void))
(define (Processor.jnew_0)
  (define this (new Processor% [jclass "Processor"]))
  (Processor.jinit_0 this)
  this)

(define (Processor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (Processor.jstatic_SINGLETON)))))



