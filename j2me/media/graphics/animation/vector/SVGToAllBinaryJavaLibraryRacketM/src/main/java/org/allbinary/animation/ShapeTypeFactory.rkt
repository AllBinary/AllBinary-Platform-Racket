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
(lazy-require ["./ShapeType.rkt" (ShapeType.jnew_1)])
(provide (all-defined-out))

(define ShapeTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.ShapeTypeFactory")
    (field [f_KEY_LINE JR.null])
    (field [f_KEY_CIRCLE JR.null])
    (field [f_KEY_RECTANGLE JR.null])
    (field [f_KEY_RECT JR.null])
    (field [f_LINE JR.null])
    (field [f_CIRCLE JR.null])
    (field [f_RECTANGLE JR.null])))
(define (ShapeTypeFactory.jclassValue) ShapeTypeFactory%)
(JR.registerType "ShapeTypeFactory" ShapeTypeFactory%)

(define ShapeTypeFactory.jcell_instance 'jnone)
(define (ShapeTypeFactory.jstatic_instance)
  (when (eq? ShapeTypeFactory.jcell_instance 'jnone) (set! ShapeTypeFactory.jcell_instance (ShapeTypeFactory.jnew_0)))
  ShapeTypeFactory.jcell_instance)
(define (ShapeTypeFactory.jsetstatic_instance value) (set! ShapeTypeFactory.jcell_instance value))

(define (ShapeTypeFactory.jinit_0 this)
    (set-field! f_KEY_LINE this "line")
    (set-field! f_KEY_CIRCLE this "circle")
    (set-field! f_KEY_RECTANGLE this "rectangle")
    (set-field! f_KEY_RECT this "rect")
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_LINE this (ShapeType.jnew_1 (JR.get-field f_KEY_LINE this)))
        (JR.set-field! f_CIRCLE this (ShapeType.jnew_1 (JR.get-field f_KEY_CIRCLE this)))
        (JR.set-field! f_RECTANGLE this (ShapeType.jnew_1 (JR.get-field f_KEY_RECTANGLE this))))))
(define (ShapeTypeFactory.jnew_0)
  (define this (new ShapeTypeFactory% [jclass "ShapeTypeFactory"]))
  (ShapeTypeFactory.jinit_0 this)
  this)

(define (ShapeTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ShapeTypeFactory.jstatic_instance)))))



