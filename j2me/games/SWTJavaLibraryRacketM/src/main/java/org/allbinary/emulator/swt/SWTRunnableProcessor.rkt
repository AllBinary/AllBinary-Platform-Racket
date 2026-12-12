#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.emulator.swt

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./SWTProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./SWTProcessor.rkt"))

(define SWTRunnableProcessor%
  (class SWTProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.emulator.swt.SWTRunnableProcessor")
    (define/override (jm_process_1 _display)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_runnable this) jm_run_0))))))
(define (SWTRunnableProcessor.jclassValue) SWTRunnableProcessor%)
(JR.registerType "SWTRunnableProcessor" SWTRunnableProcessor%)

(JR.registerClass! SWTRunnableProcessor% SWTProcessor% #f)

(define SWTRunnableProcessor.jcell_instanceR 'jnone)
(define (SWTRunnableProcessor.jstatic_instanceR)
  (JR.clinitChain SWTProcessor%)
  (when (eq? SWTRunnableProcessor.jcell_instanceR 'jnone) (set! SWTRunnableProcessor.jcell_instanceR (SWTRunnableProcessor.jnew_0)))
  SWTRunnableProcessor.jcell_instanceR)
(define (SWTRunnableProcessor.jsetstatic_instanceR value)
  (JR.clinitChain SWTProcessor%) (set! SWTRunnableProcessor.jcell_instanceR value))

(define (SWTRunnableProcessor.jinit_0 this)
  (SWTProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SWTRunnableProcessor.jnew_0)
  (JR.clinitChain SWTProcessor%)
  (define this (new SWTRunnableProcessor% [jclass "SWTRunnableProcessor"]))
  (SWTRunnableProcessor.jinit_0 this)
  this)

(define (SWTRunnableProcessor.jm_getInstance_0)
  (JR.clinitChain SWTProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (SWTRunnableProcessor.jstatic_instanceR)))))



