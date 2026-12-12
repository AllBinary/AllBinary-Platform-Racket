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
  "../../../../org/allbinary/graphics/displayable/StateControlledInterface.rkt"
  "./Paintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Paintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/displayable/StateControlledInterface.rkt"))

(define StatePaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.StatePaintable")
    (define/public (jm_setState_1 _state)
    (let ()
      (let/ec jreturn (void))))))
(define (StatePaintable.jclassValue) StatePaintable%)
(JR.registerType "StatePaintable" StatePaintable%)

(JR.registerClass! StatePaintable% Paintable% #f)

(define (StatePaintable.jinit_0 this)
  (Paintable.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StatePaintable.jnew_0)
  (JR.clinitChain Paintable%)
  (define this (new StatePaintable% [jclass "StatePaintable"]))
  (StatePaintable.jinit_0 this)
  this)



