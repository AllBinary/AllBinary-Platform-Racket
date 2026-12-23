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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./RTSFormInput.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./WaypointRTSFormInput.rkt" (WaypointRTSFormInput.jnew_2)])
(lazy-require ["./UnitRTSFormInput.rkt" (UnitRTSFormInput.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./RTSFormInput.rkt"))

(define CompositeRTSFormInput%
  (class RTSFormInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.CompositeRTSFormInput")
    (field [f_rtsFormInputArray JR.null])
    (field [f_itemIndex JR.null])
    (field [f_isPrimaryWaypointCreator #f])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _size (JR.length (JR.get-field f_rtsFormInputArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) _index) jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_processAtPoint_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
    (let ([_scrollSelectionForm JR.null][_index JR.null])
      (let/ec jreturn
        (set! _scrollSelectionForm (JR.send _rtsPlayerLayerInterface jm_getCurrentScrollSelectionForm_0))
        (set! _index (JR.send _scrollSelectionForm jm_getSelectedIndexForPoint_1 _point))
        (if (and (JR.send this jm_isStickyItemSelected_0) (eq? _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (when (<= (JR.send this jm_getSelectedStickyItemIndex_0) (vector-ref (JR.get-field f_itemIndex this) 0))
                (begin
                (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_processAtPoint_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point))))
            (when (> _index (vector-ref (JR.get-field f_itemIndex this) 0))
            (begin
            (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 1) jm_processAtPoint_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)))))))
    (define/override (jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.get-field f_INDEX_LABEL (CommonLabels.jm_getInstance_0)) (JR.str _index)) " > ") (JR.str (vector-ref (JR.get-field f_itemIndex this) 0))) this (JR.get-field f_PROCESS _commonStrings))
        (if (and (JR.send this jm_isStickyItemSelected_0) (eq? _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (when (<= (JR.send this jm_getSelectedStickyItemIndex_0) (vector-ref (JR.get-field f_itemIndex this) 0))
                (begin
                (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))))
            (when (> _index (vector-ref (JR.get-field f_itemIndex this) 0))
            (begin
            (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 1) jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)))))))
    (define/override (jm_processSticky_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_processSticky_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)))))
    (define/override (jm_processStickyGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_processStickyGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))))
    (define/override (jm_getSelectedStickyItemIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_getSelectedStickyItemIndex_0)))))
    (define/override (jm_isStickyItemSelected_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_isStickyItemSelected_0)))))
    (define/override (jm_setStickyItemSelected_1 _stickyItemSelected)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_setStickyItemSelected_1 _stickyItemSelected))))
    (define/override (jm_getSelectedStickyItem_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_getSelectedStickyItem_0)))))
    (define/override (jm_setSelectedStickyItem_1 _selectedStickyItem)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_rtsFormInputArray this) 0) jm_setSelectedStickyItem_1 _selectedStickyItem))))))
(define (CompositeRTSFormInput.jclassValue) CompositeRTSFormInput%)
(JR.registerType "CompositeRTSFormInput" CompositeRTSFormInput%)

(JR.registerClass! CompositeRTSFormInput% RTSFormInput% #f)

(define (CompositeRTSFormInput.jinit_3 this _groupInterface _isPrimaryWaypointCreator _itemIndex)
  (RTSFormInput.jinit_1 this _groupInterface)
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_itemIndex this _itemIndex)
        (JR.set-field! f_isPrimaryWaypointCreator this _isPrimaryWaypointCreator)
        (JR.set-field! f_rtsFormInputArray this (JR.newArray JR.null 2))
        (vector-set! (JR.get-field f_rtsFormInputArray this) 0 (WaypointRTSFormInput.jnew_2 (JR.get-field f_groupInterfaceArray this) _isPrimaryWaypointCreator))
        (vector-set! (JR.get-field f_rtsFormInputArray this) 1 (UnitRTSFormInput.jnew_1 (JR.get-field f_groupInterfaceArray this))))))
(define (CompositeRTSFormInput.jnew_3 _groupInterface _isPrimaryWaypointCreator _itemIndex)
  (JR.clinitChain RTSFormInput%)
  (define this (new CompositeRTSFormInput% [jclass "CompositeRTSFormInput"]))
  (CompositeRTSFormInput.jinit_3 this _groupInterface _isPrimaryWaypointCreator _itemIndex)
  this)



