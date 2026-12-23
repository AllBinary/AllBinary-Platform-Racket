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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullRotationAnimationFactory.rkt" (NullRotationAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define DecalAnimationInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory")
    (define/public (jm_getAnimationFactory_2 _basicGameResources _basicColor)
    (let ([_animationInterfaceFactoryInterface JR.null])
      (let/ec jreturn
        (set! _animationInterfaceFactoryInterface JR.null)
        (if (eq? _basicColor (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)))
            (begin
            (set! _animationInterfaceFactoryInterface (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE _basicGameResources))))
            (begin
            (set! _animationInterfaceFactoryInterface (NullRotationAnimationFactory.jm_getFactoryInstance_0))))
        (jreturn _animationInterfaceFactoryInterface))))))
(define (DecalAnimationInterfaceFactory.jclassValue) DecalAnimationInterfaceFactory%)
(JR.registerType "DecalAnimationInterfaceFactory" DecalAnimationInterfaceFactory%)

(define DecalAnimationInterfaceFactory.jcell_instance 'jnone)
(define (DecalAnimationInterfaceFactory.jstatic_instance)
  (when (eq? DecalAnimationInterfaceFactory.jcell_instance 'jnone) (set! DecalAnimationInterfaceFactory.jcell_instance (DecalAnimationInterfaceFactory.jnew_0)))
  DecalAnimationInterfaceFactory.jcell_instance)
(define (DecalAnimationInterfaceFactory.jsetstatic_instance value) (set! DecalAnimationInterfaceFactory.jcell_instance value))

(define (DecalAnimationInterfaceFactory.jinit_0 this)
  (void))
(define (DecalAnimationInterfaceFactory.jnew_0)
  (define this (new DecalAnimationInterfaceFactory% [jclass "DecalAnimationInterfaceFactory"]))
  (DecalAnimationInterfaceFactory.jinit_0 this)
  this)

(define (DecalAnimationInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DecalAnimationInterfaceFactory.jstatic_instance)))))



