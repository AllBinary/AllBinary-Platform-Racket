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
;; package org.allbinary.graphics.j2me.workarea.color

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/BorderLayout.rkt")
(provide (all-defined-out))

(define ColorChooser%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.color.ColorChooser")
    (field [f_jColorChooser1 JR.null])
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jColorChooser1 this (JColorChooser.jnew_0))
        (JR.send this jm_setLayout_1 (BorderLayout.jnew_0))
        (JR.send this jm_add_2 (JR.get-field f_jColorChooser1 this) (BorderLayout.jstatic_CENTER)))))))
(define (ColorChooser.jclassValue) ColorChooser%)
(JR.registerType "ColorChooser" ColorChooser%)

(define (ColorChooser.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (ColorChooser.jnew_0)
  (define this (new ColorChooser% [jclass "ColorChooser"]))
  (ColorChooser.jinit_0 this)
  this)



