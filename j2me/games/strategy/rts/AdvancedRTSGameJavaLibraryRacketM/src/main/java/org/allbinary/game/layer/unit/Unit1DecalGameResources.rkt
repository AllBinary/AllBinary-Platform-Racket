#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.unit

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/resources/BasicGameResources.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/resources/GameGraphicsResourceUtil.rkt" (GameGraphicsResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jm_isAndroid_0)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/resources/BasicGameResources.rkt"))

(define Unit1DecalGameResources%
  (class BasicGameResources%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.unit.Unit1DecalGameResources")
    (define/override (jm_append_2 _ROOT _sizeString)
    (let ()
      (let/ec jreturn
        (super jm_append_2 _ROOT _sizeString))))
    (define/override (jm_getString_0)
    (let ()
      (let/ec jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (begin
            (jreturn (JR.send (GameGraphicsResourceUtil.jm_getInstance_0) jm_getStringForFeature_1 (JR.get-field f_SPRITE_QUARTER_ROTATION_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn (super jm_getString_0)))))))))
(define (Unit1DecalGameResources.jclassValue) Unit1DecalGameResources%)
(JR.registerType "Unit1DecalGameResources" Unit1DecalGameResources%)

(JR.registerClass! Unit1DecalGameResources% BasicGameResources% #f)

(define Unit1DecalGameResources.jcell_instance 'jnone)
(define (Unit1DecalGameResources.jstatic_instance)
  (JR.clinitChain BasicGameResources%)
  (when (eq? Unit1DecalGameResources.jcell_instance 'jnone) (set! Unit1DecalGameResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  Unit1DecalGameResources.jcell_instance)
(define (Unit1DecalGameResources.jsetstatic_instance value)
  (JR.clinitChain BasicGameResources%) (set! Unit1DecalGameResources.jcell_instance value))

(define (Unit1DecalGameResources.jinit_0 this)
  (BasicGameResources.jinit_0 this)
    (let ([_ROOT JR.null][_SMALL JR.null][_MEDIUM JR.null][_SIZE_FOUR JR.null][_SIZE_FIVE JR.null][_SIZE_SIX JR.null][_SIZE JR.null])
      (let/ec jreturn
        (set! _ROOT "/unit_decal")
        (set! _SMALL "_20_by_20.png")
        (set! _MEDIUM _SMALL)
        (set! _SIZE_FOUR _SMALL)
        (set! _SIZE_FIVE _SMALL)
        (set! _SIZE_SIX _SMALL)
        (set! _SIZE (vector _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX))
        (send this jm_init_2 _ROOT _SIZE))))
(define (Unit1DecalGameResources.jnew_0)
  (JR.clinitChain BasicGameResources%)
  (define this (new Unit1DecalGameResources% [jclass "Unit1DecalGameResources"]))
  (Unit1DecalGameResources.jinit_0 this)
  this)

(define (Unit1DecalGameResources.jm_getInstance_0)
  (JR.clinitChain BasicGameResources%)
    (let ()
      (let/ec jreturn
        (when (eq? (Unit1DecalGameResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! Unit1DecalGameResources.jcell_instance (Unit1DecalGameResources.jnew_0))))
        (jreturn (Unit1DecalGameResources.jstatic_instance)))))



