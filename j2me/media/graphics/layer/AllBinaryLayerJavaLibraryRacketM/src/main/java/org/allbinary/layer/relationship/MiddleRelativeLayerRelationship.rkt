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
;; package org.allbinary.layer.relationship

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./RelativeLayerRelationship.rkt")
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RelativeLayerRelationship.rkt"))

(define MiddleRelativeLayerRelationship%
  (class RelativeLayerRelationship%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.relationship.MiddleRelativeLayerRelationship")))
(define (MiddleRelativeLayerRelationship.jclassValue) MiddleRelativeLayerRelationship%)
(JR.registerType "MiddleRelativeLayerRelationship" MiddleRelativeLayerRelationship%)

(JR.registerClass! MiddleRelativeLayerRelationship% RelativeLayerRelationship% #f)

(define (MiddleRelativeLayerRelationship.jinit_1 this _layer)
  (RelativeLayerRelationship.jinit_3 this _layer (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send _layer jm_getHalfWidth_0) (JR.send _layer jm_getHalfHeight_0)) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (MiddleRelativeLayerRelationship.jnew_1 _layer)
  (JR.clinitChain RelativeLayerRelationship%)
  (define this (new MiddleRelativeLayerRelationship% [jclass "MiddleRelativeLayerRelationship"]))
  (MiddleRelativeLayerRelationship.jinit_1 this _layer)
  this)



