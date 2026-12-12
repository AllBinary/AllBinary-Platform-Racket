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
;; package org.allbinary.game.combat.damage

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DamageFloaters.rkt")
(lazy-require ["../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorArrayIndexer.rkt" (BasicColorArrayIndexer.jnew_1)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorSetUtil.rkt" (BasicColorSetUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/character/CharArrayFactory.rkt" (CharArrayFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/PrimitiveLongUtil.rkt" (PrimitiveLongUtil.jm_createPowerOfTen_1)])
(lazy-require ["../../../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "./DamageFloaters.rkt"))

(define PtsDamageFloaters%
  (class DamageFloaters%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.combat.damage.PtsDamageFloaters")
    (field [f_basicSetColorUtil JR.null])
    (field [f_layerInterface JR.null])
    (field [f_lastDamage JR.null])
    (field [f_lastDamageString JR.null])
    (field [f_lastDamageStringSizeArray JR.null])
    (field [f_circularIndexUtil JR.null])
    (field [f_primitiveLongUtil JR.null])
    (field [f_myRandomFactory JR.null])
    (define/override (jm_add_1 _damage)
    (let ([_index JR.null])
      (let/ec jreturn
        (set! _index (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0))
        (vector-set! (JR.get-field f_lastDamage this) _index _damage)
        (vector-set! (JR.get-field f_lastDamageString this) _index (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCharArray_1 (vector-ref (JR.get-field f_lastDamage this) _index)))
        (vector-set! (JR.get-field f_lastDamageStringSizeArray this) _index (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCurrentTotalDigits_0))
        (JR.send (JR.get-field f_circularIndexUtil this) jm_next_0))))
    (define/override (jm_paint_1 _graphics)
    (let ([_viewPosition JR.null][_x JR.null][_y JR.null][_delta JR.null][_index JR.null])
      (let/ec jreturn
        (set! _viewPosition (JR.send (JR.get-field f_layerInterface this) jm_getViewPosition_0))
        (set! _x (JR.send _viewPosition jm_getX_0))
        (set! _y (JR.send _viewPosition jm_getY_0))
        (begin
            (set! _index (JR.i32 (- (JR.length (JR.get-field f_lastDamage this)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (when (not (= (vector-ref (JR.get-field f_lastDamage this) _index) 0))
                (begin
                (set! _delta (JR.i32 (* 10 (JR.i32 (+ _index 2)))))
                (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP_2 _graphics (JR.send (PtsDamageFloaters.jstatic_basicColorArrayIndexer) jm_get_0))
                (JR.send _graphics jm_drawChars_6 (vector-ref (JR.get-field f_lastDamageString this) _index) 0 (vector-ref (JR.get-field f_lastDamageStringSizeArray this) _index) (JR.i32 (- _x (JR.send (JR.get-field f_myRandomFactory this) jm_getNextInt_1 _delta))) (JR.i32 (- _y _delta)) 0)
                (JR.send (PtsDamageFloaters.jstatic_basicColorArrayIndexer) jm_next_0)))
            (vector-set! (JR.get-field f_lastDamage this) _index 0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
(define (PtsDamageFloaters.jclassValue) PtsDamageFloaters%)
(JR.registerType "PtsDamageFloaters" PtsDamageFloaters%)

(JR.registerClass! PtsDamageFloaters% DamageFloaters% #f)

(define PtsDamageFloaters.jcell_basicColorArrayIndexer 'jnone)
(define (PtsDamageFloaters.jstatic_basicColorArrayIndexer)
  (JR.clinitChain DamageFloaters%)
  (when (eq? PtsDamageFloaters.jcell_basicColorArrayIndexer 'jnone) (set! PtsDamageFloaters.jcell_basicColorArrayIndexer (BasicColorArrayIndexer.jnew_1 (vector (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_BLUE (BasicColorFactory.jm_getInstance_0))))))
  PtsDamageFloaters.jcell_basicColorArrayIndexer)
(define (PtsDamageFloaters.jsetstatic_basicColorArrayIndexer value)
  (JR.clinitChain DamageFloaters%) (set! PtsDamageFloaters.jcell_basicColorArrayIndexer value))

(define (PtsDamageFloaters.jinit_1 this _layerInterface)
  (DamageFloaters.jinit_0 this)
    (JR.set-field! f_basicSetColorUtil this (BasicColorSetUtil.jm_getInstance_0))
    
    (JR.set-field! f_lastDamage this (JR.newTypedArray #\I 0 5))
    (JR.set-field! f_lastDamageString this (JR.newTypedArray #\C 0 5 0))
    (JR.set-field! f_lastDamageStringSizeArray this (JR.newTypedArray #\I 0 5))
    (JR.set-field! f_circularIndexUtil this (CircularIndexUtil.jm_createInstance_1 5))
    
    (JR.set-field! f_myRandomFactory this (MyRandomFactory.jm_getInstance_0))
    (let ([_CHAR_ARRAY JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_primitiveLongUtil this (PrimitiveLongUtil.jm_createPowerOfTen_1 100000))
        (JR.set-field! f_layerInterface this _layerInterface)
        (set! _CHAR_ARRAY (JR.send (CharArrayFactory.jm_getInstance_0) jm_getZeroCharArray_0))
        (begin
            (set! _index (JR.i32 (- (JR.length (JR.get-field f_lastDamageString this)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_lastDamageString this) _index _CHAR_ARRAY))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
(define (PtsDamageFloaters.jnew_1 _layerInterface)
  (JR.clinitChain DamageFloaters%)
  (define this (new PtsDamageFloaters% [jclass "PtsDamageFloaters"]))
  (PtsDamageFloaters.jinit_1 this _layerInterface)
  this)



