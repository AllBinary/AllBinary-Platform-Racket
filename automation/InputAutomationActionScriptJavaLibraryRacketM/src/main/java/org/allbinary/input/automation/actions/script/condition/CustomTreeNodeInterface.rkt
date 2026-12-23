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
;; package org.allbinary.input.automation.actions.script.condition

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CustomTreeNodeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface")
    (define/public (jm_getJPopupMenu_0)
      (raise (JR.newException "AbstractMethodError" "getJPopupMenu")))))
(define (CustomTreeNodeInterface.jclassValue) CustomTreeNodeInterface%)
(JR.registerType "CustomTreeNodeInterface" CustomTreeNodeInterface%)

(define (CustomTreeNodeInterface.jinit_0 this)
  (void))
(define (CustomTreeNodeInterface.jnew_0)
  (define this (new CustomTreeNodeInterface% [jclass "CustomTreeNodeInterface"]))
  (CustomTreeNodeInterface.jinit_0 this)
  this)



