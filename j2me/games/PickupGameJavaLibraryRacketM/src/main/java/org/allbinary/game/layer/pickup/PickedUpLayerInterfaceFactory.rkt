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
  "./PickedUpLayerInterfaceFactoryBase.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PickedUpLayerInterfaceFactoryBase.rkt"))

(define PickedUpLayerInterfaceFactory%
  (class PickedUpLayerInterfaceFactoryBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory")
    (field [f_pickedUpLayerType JR.null])
    (field [f_iconLayer JR.null])
    (field [f_animationInterface JR.null])
    (define/override (jm_getIconLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_iconLayer this)))))
    (define/override (jm_getAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationInterface this)))))
    (define/override (jm_getPickedUpLayerType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pickedUpLayerType this)))))))
(define (PickedUpLayerInterfaceFactory.jclassValue) PickedUpLayerInterfaceFactory%)
(JR.registerType "PickedUpLayerInterfaceFactory" PickedUpLayerInterfaceFactory%)

(JR.registerClass! PickedUpLayerInterfaceFactory% PickedUpLayerInterfaceFactoryBase% #f)

(define (PickedUpLayerInterfaceFactory.jinit_3 this _pickeUpLayerType _iconLayer _animationInterface)
  (PickedUpLayerInterfaceFactoryBase.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pickedUpLayerType this _pickeUpLayerType)
        (JR.set-field! f_animationInterface this _animationInterface)
        (JR.set-field! f_iconLayer this _iconLayer))))
(define (PickedUpLayerInterfaceFactory.jnew_3 _pickeUpLayerType _iconLayer _animationInterface)
  (JR.clinitChain PickedUpLayerInterfaceFactoryBase%)
  (define this (new PickedUpLayerInterfaceFactory% [jclass "PickedUpLayerInterfaceFactory"]))
  (PickedUpLayerInterfaceFactory.jinit_3 this _pickeUpLayerType _iconLayer _animationInterface)
  this)



