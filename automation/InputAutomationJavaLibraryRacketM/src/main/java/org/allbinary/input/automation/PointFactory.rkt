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
  "../../../../java/awt/Point.rkt")
(provide (all-defined-out))

(define PointFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.PointFactory")))
(define (PointFactory.jclassValue) PointFactory%)
(JR.registerType "PointFactory" PointFactory%)

(define PointFactory.jcell_pointArray 'jnone)
(define (PointFactory.jstatic_pointArray)
  (when (eq? PointFactory.jcell_pointArray 'jnone) (set! PointFactory.jcell_pointArray (JR.newArray JR.null 3000 3000)))
  PointFactory.jcell_pointArray)
(define (PointFactory.jsetstatic_pointArray value) (set! PointFactory.jcell_pointArray value))

(define (PointFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PointFactory.jnew_0)
  (define this (new PointFactory% [jclass "PointFactory"]))
  (PointFactory.jinit_0 this)
  this)

(define (PointFactory.jm_getInstance_2 _x _y)
    (let ([_point JR.null])
      (let/ec jreturn
        (set! _point (vector-ref (vector-ref (PointFactory.jstatic_pointArray) _x) _y))
        (when (JR.null? _point)
            (begin
            (set! _point (JR.assign! (vector-ref (vector-ref (PointFactory.jstatic_pointArray) _x) _y) (Point.jnew_2 _x _y)))))
        (jreturn _point))))



