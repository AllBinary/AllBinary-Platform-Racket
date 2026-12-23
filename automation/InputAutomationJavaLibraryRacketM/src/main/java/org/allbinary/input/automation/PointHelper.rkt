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
;; package org.allbinary.input.automation

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Point.rkt"
  "../../../../java/awt/Rectangle.rkt")
(lazy-require ["./PointFactory.rkt" (PointFactory.jm_getInstance_2)])
(provide (all-defined-out))

(define PointHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.PointHelper")))
(define (PointHelper.jclassValue) PointHelper%)
(JR.registerType "PointHelper" PointHelper%)

(define PointHelper.jcell_two 'jnone)
(define (PointHelper.jstatic_two)
  (when (eq? PointHelper.jcell_two 'jnone) (set! PointHelper.jcell_two 2.0))
  PointHelper.jcell_two)
(define (PointHelper.jsetstatic_two value) (set! PointHelper.jcell_two value))

(define (PointHelper.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PointHelper.jnew_0)
  (define this (new PointHelper% [jclass "PointHelper"]))
  (PointHelper.jinit_0 this)
  this)

(define (PointHelper.jm_getCenterPoint_1 _rectangle)
    (let ([_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _x (+ (JR.toDouble (JR.send _rectangle jm_getX_0)) (JR.fdiv (JR.toDouble (JR.send _rectangle jm_getWidth_0)) (PointHelper.jstatic_two))))
        (set! _y (+ (JR.toDouble (JR.send _rectangle jm_getY_0)) (JR.fdiv (JR.toDouble (JR.send _rectangle jm_getHeight_0)) (PointHelper.jstatic_two))))
        (jreturn (PointFactory.jm_getInstance_2 (JR.castIntegral 'INT _x) (JR.castIntegral 'INT _y))))))



