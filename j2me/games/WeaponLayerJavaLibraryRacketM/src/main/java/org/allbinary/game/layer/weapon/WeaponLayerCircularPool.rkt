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
;; package org.allbinary.game.layer.weapon

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt"))

(define WeaponLayerCircularPool%
  (class AllBinaryLayerCircularPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.weapon.WeaponLayerCircularPool")
    (inherit/super jm_getNextInstance_0)
    (define/public (jm_getInstanceWeaponLayer_8 _sourceLayerInterface _x _y _z _angle _otherAngle _weaponProperties _scoreable)
    (let ([_weaponLayer JR.null])
      (let/ec jreturn
        (set! _weaponLayer (super jm_getNextInstance_0))
        (JR.send _weaponLayer jm_initXYZ_3 _x _y _z)
        (JR.send _weaponLayer jm_init_5 _sourceLayerInterface _angle _otherAngle _weaponProperties _scoreable)
        (jreturn _weaponLayer))))))
(define (WeaponLayerCircularPool.jclassValue) WeaponLayerCircularPool%)
(JR.registerType "WeaponLayerCircularPool" WeaponLayerCircularPool%)

(JR.registerClass! WeaponLayerCircularPool% AllBinaryLayerCircularPool% #f)

(define (WeaponLayerCircularPool.jinit_0 this)
  (AllBinaryLayerCircularPool.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (WeaponLayerCircularPool.jnew_0)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (define this (new WeaponLayerCircularPool% [jclass "WeaponLayerCircularPool"]))
  (WeaponLayerCircularPool.jinit_0 this)
  this)



