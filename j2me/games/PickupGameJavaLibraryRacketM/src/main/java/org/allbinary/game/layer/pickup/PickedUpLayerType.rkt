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
;; package org.allbinary.game.layer.pickup

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PickedUpLayerType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickedUpLayerType")
    (field [f_name JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (PickedUpLayerType.jclassValue) PickedUpLayerType%)
(JR.registerType "PickedUpLayerType" PickedUpLayerType%)

(define (PickedUpLayerType.jinit_1 this _name)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (PickedUpLayerType.jnew_1 _name)
  (define this (new PickedUpLayerType% [jclass "PickedUpLayerType"]))
  (PickedUpLayerType.jinit_1 this _name)
  this)



