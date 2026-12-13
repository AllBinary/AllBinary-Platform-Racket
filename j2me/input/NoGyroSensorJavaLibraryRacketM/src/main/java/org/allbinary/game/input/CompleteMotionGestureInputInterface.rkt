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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/NamedInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/NamedInterface.rkt"))

(define CompleteMotionGestureInputInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.CompleteMotionGestureInputInterface")))
(define (CompleteMotionGestureInputInterface.jclassValue) CompleteMotionGestureInputInterface%)
(JR.registerType "CompleteMotionGestureInputInterface" CompleteMotionGestureInputInterface%)

(define (CompleteMotionGestureInputInterface.jinit_0 this)
  (void))
(define (CompleteMotionGestureInputInterface.jnew_0)
  (define this (new CompleteMotionGestureInputInterface% [jclass "CompleteMotionGestureInputInterface"]))
  (CompleteMotionGestureInputInterface.jinit_0 this)
  this)



