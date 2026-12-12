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
;; package org.allbinary.game.tick

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/NamedInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/NamedInterface.rkt"))

(define TickableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.tick.TickableInterface")
    (define/public (jm_processTick_1 _allBinaryLayerManager)
      (raise (JR.newException "AbstractMethodError" "processTick")))))
(define (TickableInterface.jclassValue) TickableInterface%)
(JR.registerType "TickableInterface" TickableInterface%)

(define (TickableInterface.jinit_0 this)
  (void))
(define (TickableInterface.jnew_0)
  (define this (new TickableInterface% [jclass "TickableInterface"]))
  (TickableInterface.jinit_0 this)
  this)



