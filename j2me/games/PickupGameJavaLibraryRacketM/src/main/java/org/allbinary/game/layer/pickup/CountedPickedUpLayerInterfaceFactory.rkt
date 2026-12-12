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
  "../../../../../allbinary_java.rkt"
  "./PickedUpLayerInterfaceFactory.rkt"
  "./CountedPickedUpLayerInterfaceFactoryInterface.rkt")
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./PickedUpLayerTypeFactory.rkt" (PickedUpLayerTypeFactory.jm_getInstance_0)])
(lazy-require ["./IconLayer.rkt" (IconLayer.jstatic_NULL_ICON_LAYER)])
(lazy-require ["./CountedPickedUpLayerInterfaceFactoryPool.rkt" (CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./PickedUpLayerInterfaceFactory.rkt"))
(provide (all-from-out "./CountedPickedUpLayerInterfaceFactoryInterface.rkt"))

(define CountedPickedUpLayerInterfaceFactory%
  (class PickedUpLayerInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory")
    (field [f_id 0])
    (define/public (jm_getNextInstance_4 _hashtable _x _y _z)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (CommonStrings.jm_getInstance_0)))))))
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))))
(define (CountedPickedUpLayerInterfaceFactory.jclassValue) CountedPickedUpLayerInterfaceFactory%)
(JR.registerType "CountedPickedUpLayerInterfaceFactory" CountedPickedUpLayerInterfaceFactory%)

(JR.registerClass! CountedPickedUpLayerInterfaceFactory% PickedUpLayerInterfaceFactory% #f)

(define CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY 'jnone)
(define (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (when (eq? CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY 'jnone) (set! CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY (CountedPickedUpLayerInterfaceFactory.jnew_3 (JR.get-field f_NONE (PickedUpLayerTypeFactory.jm_getInstance_0)) (IconLayer.jstatic_NULL_ICON_LAYER) (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))))
  CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY)
(define (CountedPickedUpLayerInterfaceFactory.jsetstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY value)
  (JR.clinitChain PickedUpLayerInterfaceFactory%) (set! CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY value))

(define (CountedPickedUpLayerInterfaceFactory.jinit_3 this _pickeUpLayerType _iconLayer _animationInterface)
  (PickedUpLayerInterfaceFactory.jinit_3 this _pickeUpLayerType _iconLayer _animationInterface)
    
    (let ([_list JR.null])
      (let/ec jreturn
        (void)
        (set! _list (JR.send (CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0) jm_getList_0))
        (JR.set-field! f_id this (JR.send _list jm_size_0))
        (JR.send _list jm_add_1 this))))
(define (CountedPickedUpLayerInterfaceFactory.jnew_3 _pickeUpLayerType _iconLayer _animationInterface)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (define this (new CountedPickedUpLayerInterfaceFactory% [jclass "CountedPickedUpLayerInterfaceFactory"]))
  (CountedPickedUpLayerInterfaceFactory.jinit_3 this _pickeUpLayerType _iconLayer _animationInterface)
  this)



