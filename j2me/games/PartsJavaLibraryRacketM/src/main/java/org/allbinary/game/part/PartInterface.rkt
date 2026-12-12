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
;; package org.allbinary.game.part

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/AnimationInterfaceCompositeInterface.rkt"
  "../../../../org/allbinary/graphics/paint/PaintableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/PaintableInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceCompositeInterface.rkt"))

(define PartInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.part.PartInterface")))
(define (PartInterface.jclassValue) PartInterface%)
(JR.registerType "PartInterface" PartInterface%)

(define (PartInterface.jinit_0 this)
  (void))
(define (PartInterface.jnew_0)
  (define this (new PartInterface% [jclass "PartInterface"]))
  (PartInterface.jinit_0 this)
  this)



