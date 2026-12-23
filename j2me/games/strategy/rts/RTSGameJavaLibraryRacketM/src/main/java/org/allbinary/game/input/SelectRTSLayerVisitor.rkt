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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/visitor/Visitor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/visitor/Visitor.rkt"))

(define SelectRTSLayerVisitor%
  (class Visitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.SelectRTSLayerVisitor")))
(define (SelectRTSLayerVisitor.jclassValue) SelectRTSLayerVisitor%)
(JR.registerType "SelectRTSLayerVisitor" SelectRTSLayerVisitor%)

(JR.registerClass! SelectRTSLayerVisitor% Visitor% #f)

(define (SelectRTSLayerVisitor.jinit_0 this)
  (Visitor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SelectRTSLayerVisitor.jnew_0)
  (JR.clinitChain Visitor%)
  (define this (new SelectRTSLayerVisitor% [jclass "SelectRTSLayerVisitor"]))
  (SelectRTSLayerVisitor.jinit_0 this)
  this)



