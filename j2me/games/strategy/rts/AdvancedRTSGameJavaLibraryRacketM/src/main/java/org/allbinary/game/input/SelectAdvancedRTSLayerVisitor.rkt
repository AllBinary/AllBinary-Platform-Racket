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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/visitor/Visitor.rkt")
(lazy-require ["../../../../org/allbinary/game/input/form/AssignWaypointsUtil.rkt" (AssignWaypointsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/building/BuildingLayer.rkt" (BuildingLayer.jm_getStaticType_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/unit/UnitLayer.rkt" (UnitLayer.jm_getStaticType_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/visitor/Visitor.rkt"))

(define SelectAdvancedRTSLayerVisitor%
  (class Visitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.SelectAdvancedRTSLayerVisitor")
    (field [f_selectedRTSLayersPlayerGameInput JR.null])
    (define/override (jm_visit_1 _anyType)
    (let ([_selectedLayer JR.null][_rtsGameLayer JR.null][_assignWaypointsUtil JR.null][_list JR.null][_currentRTSLayer JR.null][_unitLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _selectedLayer _anyType)
        (when (and (not (eq? _selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (= (JR.send _selectedLayer jm_getType_0) (BuildingLayer.jm_getStaticType_0)))
            (begin
            (set! _rtsGameLayer _selectedLayer)
            (set! _assignWaypointsUtil (AssignWaypointsUtil.jm_getInstance_0))
            (set! _list (JR.send (JR.get-field f_selectedRTSLayersPlayerGameInput this) jm_getSelectedBasicArrayList_0))
            (set! _currentRTSLayer JR.null)
            (set! _unitLayer JR.null)
            (begin
                (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _currentRTSLayer (JR.send _list jm_get_1 _index))
                (when (= (JR.send _currentRTSLayer jm_getType_0) (UnitLayer.jm_getStaticType_0))
                    (begin
                    (set! _unitLayer _currentRTSLayer)
                    (JR.send _unitLayer jm_setParentLayer_1 _rtsGameLayer)
                    (JR.send _assignWaypointsUtil jm_set_2 _unitLayer _rtsGameLayer))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))))
        (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))))
(define (SelectAdvancedRTSLayerVisitor.jclassValue) SelectAdvancedRTSLayerVisitor%)
(JR.registerType "SelectAdvancedRTSLayerVisitor" SelectAdvancedRTSLayerVisitor%)

(JR.registerClass! SelectAdvancedRTSLayerVisitor% Visitor% #f)

(define (SelectAdvancedRTSLayerVisitor.jinit_1 this _selectedRTSLayersPlayerGameInput)
  (Visitor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selectedRTSLayersPlayerGameInput this _selectedRTSLayersPlayerGameInput))))
(define (SelectAdvancedRTSLayerVisitor.jnew_1 _selectedRTSLayersPlayerGameInput)
  (JR.clinitChain Visitor%)
  (define this (new SelectAdvancedRTSLayerVisitor% [jclass "SelectAdvancedRTSLayerVisitor"]))
  (SelectAdvancedRTSLayerVisitor.jinit_1 this _selectedRTSLayersPlayerGameInput)
  this)



