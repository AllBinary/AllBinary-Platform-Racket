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

(define NullPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.NullPaintable")))
(define (NullPaintable.jclassValue) NullPaintable%)
(JR.registerType "NullPaintable" NullPaintable%)

(JR.registerClass! NullPaintable% Paintable% #f)

(define NullPaintable.jcell_SINGLETON 'jnone)
(define (NullPaintable.jstatic_SINGLETON)
  (JR.clinitChain Paintable%)
  (when (eq? NullPaintable.jcell_SINGLETON 'jnone) (set! NullPaintable.jcell_SINGLETON (NullPaintable.jnew_0)))
  NullPaintable.jcell_SINGLETON)
(define (NullPaintable.jsetstatic_SINGLETON value)
  (JR.clinitChain Paintable%) (set! NullPaintable.jcell_SINGLETON value))

(define (NullPaintable.jinit_0 this)
  (Paintable.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NullPaintable.jnew_0)
  (JR.clinitChain Paintable%)
  (define this (new NullPaintable% [jclass "NullPaintable"]))
  (NullPaintable.jinit_0 this)
  this)

(define (NullPaintable.jm_getInstance_0)
  (JR.clinitChain Paintable%)
    (let ()
      (let/ec jreturn
        (jreturn (NullPaintable.jstatic_SINGLETON)))))



