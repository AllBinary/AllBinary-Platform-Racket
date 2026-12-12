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
;; package org.allbinary.midlet

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/canvas/Processor.rkt"
  "../../../java/lang/System.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/canvas/Processor.rkt"))

(define MidletExitProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.midlet.MidletExitProcessor")
    (field [f_midlet JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (System.jm_exit_1 0))))))
(define (MidletExitProcessor.jclassValue) MidletExitProcessor%)
(JR.registerType "MidletExitProcessor" MidletExitProcessor%)

(JR.registerClass! MidletExitProcessor% Processor% #f)

(define (MidletExitProcessor.jinit_1 this _midlet)
  (Processor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_midlet this _midlet))))
(define (MidletExitProcessor.jnew_1 _midlet)
  (JR.clinitChain Processor%)
  (define this (new MidletExitProcessor% [jclass "MidletExitProcessor"]))
  (MidletExitProcessor.jinit_1 this _midlet)
  this)



