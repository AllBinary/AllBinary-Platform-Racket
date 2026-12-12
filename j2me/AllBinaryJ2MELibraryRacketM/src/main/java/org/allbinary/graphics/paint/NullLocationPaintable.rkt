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
  "./LocationPaintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./LocationPaintable.rkt"))

(define NullLocationPaintable%
  (class LocationPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.NullLocationPaintable")))
(define (NullLocationPaintable.jclassValue) NullLocationPaintable%)
(JR.registerType "NullLocationPaintable" NullLocationPaintable%)

(JR.registerClass! NullLocationPaintable% LocationPaintable% #f)

(define NullLocationPaintable.jcell_instanceC 'jnone)
(define (NullLocationPaintable.jstatic_instanceC)
  (JR.clinitChain LocationPaintable%)
  (when (eq? NullLocationPaintable.jcell_instanceC 'jnone) (set! NullLocationPaintable.jcell_instanceC (NullLocationPaintable.jnew_0)))
  NullLocationPaintable.jcell_instanceC)
(define (NullLocationPaintable.jsetstatic_instanceC value)
  (JR.clinitChain LocationPaintable%) (set! NullLocationPaintable.jcell_instanceC value))

(define (NullLocationPaintable.jinit_0 this)
  (LocationPaintable.jinit_0 this)
  (void))
(define (NullLocationPaintable.jnew_0)
  (JR.clinitChain LocationPaintable%)
  (define this (new NullLocationPaintable% [jclass "NullLocationPaintable"]))
  (NullLocationPaintable.jinit_0 this)
  this)

(define (NullLocationPaintable.jm_getInstance_0)
  (JR.clinitChain LocationPaintable%)
    (let ()
      (let/ec jreturn
        (jreturn (NullLocationPaintable.jstatic_instanceC)))))



