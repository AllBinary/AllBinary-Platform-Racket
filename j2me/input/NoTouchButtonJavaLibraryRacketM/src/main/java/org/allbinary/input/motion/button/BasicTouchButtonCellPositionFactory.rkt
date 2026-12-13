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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicTouchButtonCellPositionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory")))
(define (BasicTouchButtonCellPositionFactory.jclassValue) BasicTouchButtonCellPositionFactory%)
(JR.registerType "BasicTouchButtonCellPositionFactory" BasicTouchButtonCellPositionFactory%)

(define (BasicTouchButtonCellPositionFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicTouchButtonCellPositionFactory.jnew_0)
  (define this (new BasicTouchButtonCellPositionFactory% [jclass "BasicTouchButtonCellPositionFactory"]))
  (BasicTouchButtonCellPositionFactory.jinit_0 this)
  this)

(define (BasicTouchButtonCellPositionFactory.jm_init_0)
    (let ()
      (let/ec jreturn (void))))



