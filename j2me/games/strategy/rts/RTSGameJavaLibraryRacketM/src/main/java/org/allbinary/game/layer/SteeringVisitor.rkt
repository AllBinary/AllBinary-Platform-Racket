#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/visitor/Visitor.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/visitor/Visitor.rkt"))

(define SteeringVisitor%
  (class Visitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.SteeringVisitor")
    (field [f_list JR.null])
    (define/public (jm_getList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_list this)))))))
(define (SteeringVisitor.jclassValue) SteeringVisitor%)
(JR.registerType "SteeringVisitor" SteeringVisitor%)

(JR.registerClass! SteeringVisitor% Visitor% #f)

(define (SteeringVisitor.jinit_0 this)
  (Visitor.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
  (void))
(define (SteeringVisitor.jnew_0)
  (JR.clinitChain Visitor%)
  (define this (new SteeringVisitor% [jclass "SteeringVisitor"]))
  (SteeringVisitor.jinit_0 this)
  this)



