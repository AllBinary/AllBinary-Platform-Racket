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
  "../../../../../../org/allbinary/logic/util/visitor/Visitor.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/visitor/Visitor.rkt"))

(define AllCommandsVisitor%
  (class Visitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.validation.AllCommandsVisitor")
    (define/override (jm_visit_1 _anyType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_TRUE (BooleanFactory.jm_getInstance_0))))))))
(define (AllCommandsVisitor.jclassValue) AllCommandsVisitor%)
(JR.registerType "AllCommandsVisitor" AllCommandsVisitor%)

(JR.registerClass! AllCommandsVisitor% Visitor% #f)

(define (AllCommandsVisitor.jinit_0 this)
  (Visitor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AllCommandsVisitor.jnew_0)
  (JR.clinitChain Visitor%)
  (define this (new AllCommandsVisitor% [jclass "AllCommandsVisitor"]))
  (AllCommandsVisitor.jinit_0 this)
  this)



