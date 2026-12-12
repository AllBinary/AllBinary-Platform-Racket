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
  "./InitUpdatePaintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./InitUpdatePaintable.rkt"))

(define NullInitUpdatePaintable%
  (class InitUpdatePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.NullInitUpdatePaintable")))
(define (NullInitUpdatePaintable.jclassValue) NullInitUpdatePaintable%)
(JR.registerType "NullInitUpdatePaintable" NullInitUpdatePaintable%)

(JR.registerClass! NullInitUpdatePaintable% InitUpdatePaintable% #f)

(define NullInitUpdatePaintable.jcell_SINGLETON 'jnone)
(define (NullInitUpdatePaintable.jstatic_SINGLETON)
  (JR.clinitChain InitUpdatePaintable%)
  (when (eq? NullInitUpdatePaintable.jcell_SINGLETON 'jnone) (set! NullInitUpdatePaintable.jcell_SINGLETON (NullInitUpdatePaintable.jnew_0)))
  NullInitUpdatePaintable.jcell_SINGLETON)
(define (NullInitUpdatePaintable.jsetstatic_SINGLETON value)
  (JR.clinitChain InitUpdatePaintable%) (set! NullInitUpdatePaintable.jcell_SINGLETON value))

(define (NullInitUpdatePaintable.jinit_0 this)
  (InitUpdatePaintable.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NullInitUpdatePaintable.jnew_0)
  (JR.clinitChain InitUpdatePaintable%)
  (define this (new NullInitUpdatePaintable% [jclass "NullInitUpdatePaintable"]))
  (NullInitUpdatePaintable.jinit_0 this)
  this)

(define (NullInitUpdatePaintable.jm_getInstance_0)
  (JR.clinitChain InitUpdatePaintable%)
    (let ()
      (let/ec jreturn
        (jreturn (NullInitUpdatePaintable.jstatic_SINGLETON)))))



