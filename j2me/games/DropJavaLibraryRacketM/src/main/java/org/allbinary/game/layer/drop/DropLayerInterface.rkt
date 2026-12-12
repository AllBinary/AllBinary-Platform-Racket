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
;; package org.allbinary.game.layer.drop

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/layer/LayerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/LayerInterface.rkt"))

(define DropLayerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.drop.DropLayerInterface")
    (define/public (jm_getDroppedLayer_0)
      (raise (JR.newException "AbstractMethodError" "getDroppedLayer")))))
(define (DropLayerInterface.jclassValue) DropLayerInterface%)
(JR.registerType "DropLayerInterface" DropLayerInterface%)

(define (DropLayerInterface.jinit_0 this)
  (void))
(define (DropLayerInterface.jnew_0)
  (define this (new DropLayerInterface% [jclass "DropLayerInterface"]))
  (DropLayerInterface.jinit_0 this)
  this)



