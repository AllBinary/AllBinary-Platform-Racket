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
;; package org.allbinary.game.tracking

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Tracking%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.tracking.Tracking")
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (Tracking.jclassValue) Tracking%)
(JR.registerType "Tracking" Tracking%)

(define (Tracking.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (Tracking.jnew_0)
  (define this (new Tracking% [jclass "Tracking"]))
  (Tracking.jinit_0 this)
  this)



