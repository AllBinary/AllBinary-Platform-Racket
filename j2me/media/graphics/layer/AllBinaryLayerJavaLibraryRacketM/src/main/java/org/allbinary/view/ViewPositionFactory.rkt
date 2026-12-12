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
;; package org.allbinary.view

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./ViewPositionFactoryInterface.rkt")
(lazy-require ["./ViewPosition.rkt" (ViewPosition.jm_getInstanceD_0)])
(provide (all-defined-out))
(provide (all-from-out "./ViewPositionFactoryInterface.rkt"))

(define ViewPositionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.view.ViewPositionFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ViewPosition.jm_getInstanceD_0)))))))
(define (ViewPositionFactory.jclassValue) ViewPositionFactory%)
(JR.registerType "ViewPositionFactory" ViewPositionFactory%)

(define (ViewPositionFactory.jinit_0 this)
  (void))
(define (ViewPositionFactory.jnew_0)
  (define this (new ViewPositionFactory% [jclass "ViewPositionFactory"]))
  (ViewPositionFactory.jinit_0 this)
  this)



