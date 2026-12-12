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

(define StringLocationPaintable%
  (class LocationPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.StringLocationPaintable")
    (field [f_value JR.null])
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawString_4 (JR.get-field f_value this) _x _y 0))))))
(define (StringLocationPaintable.jclassValue) StringLocationPaintable%)
(JR.registerType "StringLocationPaintable" StringLocationPaintable%)

(JR.registerClass! StringLocationPaintable% LocationPaintable% #f)

(define (StringLocationPaintable.jinit_1 this _value)
  (LocationPaintable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_value this _value))))
(define (StringLocationPaintable.jnew_1 _value)
  (JR.clinitChain LocationPaintable%)
  (define this (new StringLocationPaintable% [jclass "StringLocationPaintable"]))
  (StringLocationPaintable.jinit_1 this _value)
  this)



