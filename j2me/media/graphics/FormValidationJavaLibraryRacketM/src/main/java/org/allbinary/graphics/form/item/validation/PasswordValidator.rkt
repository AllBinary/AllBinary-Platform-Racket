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
;; package org.allbinary.graphics.form.item.validation

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./TextFieldItemValidator.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TextFieldItemValidator.rkt"))

(define PasswordValidator%
  (class TextFieldItemValidator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.validation.PasswordValidator")))
(define (PasswordValidator.jclassValue) PasswordValidator%)
(JR.registerType "PasswordValidator" PasswordValidator%)

(JR.registerClass! PasswordValidator% TextFieldItemValidator% #f)

(define (PasswordValidator.jinit_4 this _textFieldItem _min _max _allowOnEmpty)
  (TextFieldItemValidator.jinit_4 this _textFieldItem _min _max _allowOnEmpty)
    (let ()
      (let/ec jreturn
        (void))))
(define (PasswordValidator.jnew_4 _textFieldItem _min _max _allowOnEmpty)
  (JR.clinitChain TextFieldItemValidator%)
  (define this (new PasswordValidator% [jclass "PasswordValidator"]))
  (PasswordValidator.jinit_4 this _textFieldItem _min _max _allowOnEmpty)
  this)



