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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./PCGameInputMapping.rkt")
(lazy-require ["./DesktopDefaultGameInputMapping.rkt" (DesktopDefaultGameInputMapping.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./PCGameInputMapping.rkt"))

(define DesktopGameInputMapping%
  (class PCGameInputMapping%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.DesktopGameInputMapping")
    (define/override (jm_getDefault_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (DesktopDefaultGameInputMapping.jnew_0) jm_getInputMapping_0)))))))
(define (DesktopGameInputMapping.jclassValue) DesktopGameInputMapping%)
(JR.registerType "DesktopGameInputMapping" DesktopGameInputMapping%)

(JR.registerClass! DesktopGameInputMapping% PCGameInputMapping% #f)

(define (DesktopGameInputMapping.jinit_0 this)
  (PCGameInputMapping.jinit_0 this)
  (void))
(define (DesktopGameInputMapping.jnew_0)
  (JR.clinitChain PCGameInputMapping%)
  (define this (new DesktopGameInputMapping% [jclass "DesktopGameInputMapping"]))
  (DesktopGameInputMapping.jinit_0 this)
  this)



