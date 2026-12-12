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
  "../../../allbinary_java.rkt"
  "./ResizableListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ResizableListenerInterface.rkt"))

(define ResizableEmptyListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.ResizableEmptyListener")
    (define/public (jm_onResizable_1 _isResizable)
    (let ()
      (let/ec jreturn (void))))))
(define (ResizableEmptyListener.jclassValue) ResizableEmptyListener%)
(JR.registerType "ResizableEmptyListener" ResizableEmptyListener%)

(define (ResizableEmptyListener.jinit_0 this)
  (void))
(define (ResizableEmptyListener.jnew_0)
  (define this (new ResizableEmptyListener% [jclass "ResizableEmptyListener"]))
  (ResizableEmptyListener.jinit_0 this)
  this)



