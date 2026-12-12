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
;; package org.allbinary.graphics.paint

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./Paintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Paintable.rkt"))

(define ProcessPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.ProcessPaintable")
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn (void))))))
(define (ProcessPaintable.jclassValue) ProcessPaintable%)
(JR.registerType "ProcessPaintable" ProcessPaintable%)

(JR.registerClass! ProcessPaintable% Paintable% #f)

(define (ProcessPaintable.jinit_0 this)
  (Paintable.jinit_0 this)
  (void))
(define (ProcessPaintable.jnew_0)
  (JR.clinitChain Paintable%)
  (define this (new ProcessPaintable% [jclass "ProcessPaintable"]))
  (ProcessPaintable.jinit_0 this)
  this)



