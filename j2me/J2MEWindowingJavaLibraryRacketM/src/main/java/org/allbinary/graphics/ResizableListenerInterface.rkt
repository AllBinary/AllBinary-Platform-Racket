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
;; package org.allbinary.graphics

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ResizableListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.ResizableListenerInterface")
    (define/public (jm_onResizable_1 _isResizable)
      (raise (JR.newException "AbstractMethodError" "onResizable")))))
(define (ResizableListenerInterface.jclassValue) ResizableListenerInterface%)
(JR.registerType "ResizableListenerInterface" ResizableListenerInterface%)

(define (ResizableListenerInterface.jinit_0 this)
  (void))
(define (ResizableListenerInterface.jnew_0)
  (define this (new ResizableListenerInterface% [jclass "ResizableListenerInterface"]))
  (ResizableListenerInterface.jinit_0 this)
  this)



