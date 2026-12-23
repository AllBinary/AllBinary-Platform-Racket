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
;; package org.allbinary.graphics.j2me.workarea.canvas

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define IntegerDimension%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension")
    (field [f_width 0])
    (field [f_height 0])
    (define/public (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_setWidth_1 _width)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width))))
    (define/public (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_setHeight_1 _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_height this _height))))))
(define (IntegerDimension.jclassValue) IntegerDimension%)
(JR.registerType "IntegerDimension" IntegerDimension%)

(define (IntegerDimension.jinit_2 this _width _height)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setWidth_1 _width)
        (JR.send this jm_setHeight_1 _height))))
(define (IntegerDimension.jnew_2 _width _height)
  (define this (new IntegerDimension% [jclass "IntegerDimension"]))
  (IntegerDimension.jinit_2 this _width _height)
  this)



