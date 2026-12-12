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
  "../../../../org/allbinary/graphics/RelativeRelationship.rkt")
(lazy-require ["../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/RelativeRelationship.rkt"))

(define RelativeLayerRelationship%
  (class RelativeRelationship%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.relationship.RelativeLayerRelationship")
    (field [f_layer JR.null])
    (define/override (jm_getX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send (JR.get-field f_layer this) jm_getXP_0) (super jm_getX_0)))))))
    (define/override (jm_getY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send (JR.get-field f_layer this) jm_getYP_0) (super jm_getY_0)))))))
    (define/override (jm_getZ_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send (JR.get-field f_layer this) jm_getZP_0) (super jm_getZ_0)))))))))
(define (RelativeLayerRelationship.jclassValue) RelativeLayerRelationship%)
(JR.registerType "RelativeLayerRelationship" RelativeLayerRelationship%)

(JR.registerClass! RelativeLayerRelationship% RelativeRelationship% #f)

(define (RelativeLayerRelationship.jinit_3 this _layer _point _typesAllowedList)
  (RelativeRelationship.jinit_2 this _point _typesAllowedList)
    (set-field! f_layer this (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_layer this _layer))))
(define (RelativeLayerRelationship.jnew_3 _layer _point _typesAllowedList)
  (JR.clinitChain RelativeRelationship%)
  (define this (new RelativeLayerRelationship% [jclass "RelativeLayerRelationship"]))
  (RelativeLayerRelationship.jinit_3 this _layer _point _typesAllowedList)
  this)



