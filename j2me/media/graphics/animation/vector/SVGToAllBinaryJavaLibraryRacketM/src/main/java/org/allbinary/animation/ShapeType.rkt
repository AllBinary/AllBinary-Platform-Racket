#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ShapeType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.ShapeType")
    (field [f_name JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (ShapeType.jclassValue) ShapeType%)
(JR.registerType "ShapeType" ShapeType%)

(define (ShapeType.jinit_1 this _name)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (ShapeType.jnew_1 _name)
  (define this (new ShapeType% [jclass "ShapeType"]))
  (ShapeType.jinit_1 this _name)
  this)



