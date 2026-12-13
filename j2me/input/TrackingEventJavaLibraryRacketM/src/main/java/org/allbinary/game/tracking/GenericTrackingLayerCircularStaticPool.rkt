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
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt"))

(define GenericTrackingLayerCircularStaticPool%
  (class AllBinaryLayerCircularPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.tracking.GenericTrackingLayerCircularStaticPool")))
(define (GenericTrackingLayerCircularStaticPool.jclassValue) GenericTrackingLayerCircularStaticPool%)
(JR.registerType "GenericTrackingLayerCircularStaticPool" GenericTrackingLayerCircularStaticPool%)

(JR.registerClass! GenericTrackingLayerCircularStaticPool% AllBinaryLayerCircularPool% #f)

(define GenericTrackingLayerCircularStaticPool.jcell_SINGLETON 'jnone)
(define (GenericTrackingLayerCircularStaticPool.jstatic_SINGLETON)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (when (eq? GenericTrackingLayerCircularStaticPool.jcell_SINGLETON 'jnone) (set! GenericTrackingLayerCircularStaticPool.jcell_SINGLETON (GenericTrackingLayerCircularStaticPool.jnew_0)))
  GenericTrackingLayerCircularStaticPool.jcell_SINGLETON)
(define (GenericTrackingLayerCircularStaticPool.jsetstatic_SINGLETON value)
  (JR.clinitChain AllBinaryLayerCircularPool%) (set! GenericTrackingLayerCircularStaticPool.jcell_SINGLETON value))

(define (GenericTrackingLayerCircularStaticPool.jinit_0 this)
  (AllBinaryLayerCircularPool.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericTrackingLayerCircularStaticPool.jnew_0)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (define this (new GenericTrackingLayerCircularStaticPool% [jclass "GenericTrackingLayerCircularStaticPool"]))
  (GenericTrackingLayerCircularStaticPool.jinit_0 this)
  this)

(define (GenericTrackingLayerCircularStaticPool.jm_getInstance_0)
  (JR.clinitChain AllBinaryLayerCircularPool%)
    (let ()
      (let/ec jreturn
        (jreturn (GenericTrackingLayerCircularStaticPool.jstatic_SINGLETON)))))



