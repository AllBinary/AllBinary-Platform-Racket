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

(define CanvasTreeLabel%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel")
    (field [f_label JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_label this)))))))
(define (CanvasTreeLabel.jclassValue) CanvasTreeLabel%)
(JR.registerType "CanvasTreeLabel" CanvasTreeLabel%)

(define (CanvasTreeLabel.jinit_1 this _str)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_label this _str))))
(define (CanvasTreeLabel.jnew_1 _str)
  (define this (new CanvasTreeLabel% [jclass "CanvasTreeLabel"]))
  (CanvasTreeLabel.jinit_1 this _str)
  this)



