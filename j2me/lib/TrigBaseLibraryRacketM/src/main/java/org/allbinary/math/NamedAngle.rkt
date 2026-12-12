#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.math

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./Angle.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Angle.rkt"))

(define NamedAngle%
  (class Angle%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.math.NamedAngle")
    (field [f_name JR.null])))
(define (NamedAngle.jclassValue) NamedAngle%)
(JR.registerType "NamedAngle" NamedAngle%)

(JR.registerClass! NamedAngle% Angle% #f)

(define (NamedAngle.jinit_2 this _angle _name)
  (Angle.jinit_1 this _angle)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_name this _name))))
(define (NamedAngle.jnew_2 _angle _name)
  (JR.clinitChain Angle%)
  (define this (new NamedAngle% [jclass "NamedAngle"]))
  (NamedAngle.jinit_2 this _angle _name)
  this)



