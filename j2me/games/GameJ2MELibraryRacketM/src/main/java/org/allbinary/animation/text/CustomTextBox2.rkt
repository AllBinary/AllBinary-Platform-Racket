#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.animation.text

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/form/item/CustomTextBox.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/form/item/CustomTextBox.rkt"))

(define CustomTextBox2%
  (class CustomTextBox%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.text.CustomTextBox2")))
(define (CustomTextBox2.jclassValue) CustomTextBox2%)
(JR.registerType "CustomTextBox2" CustomTextBox2%)

(JR.registerClass! CustomTextBox2% CustomTextBox% #f)

(define (CustomTextBox2.jinit_8 this _cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor)
  (CustomTextBox.jinit_8 this _cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.send this jm_getTextFieldItem_0) jm_setFocus_1 #t))))
(define (CustomTextBox2.jnew_8 _cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain CustomTextBox%)
  (define this (new CustomTextBox2% [jclass "CustomTextBox2"]))
  (CustomTextBox2.jinit_8 this _cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor)
  this)



