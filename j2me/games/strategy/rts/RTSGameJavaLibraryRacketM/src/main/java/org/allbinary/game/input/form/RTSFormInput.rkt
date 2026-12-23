#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/identification/GroupCommonFactory.rkt" (GroupCommonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/form/item/ABCustomItem.rkt" (ABCustomItem.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jstatic_ID)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(provide (all-defined-out))

(define RTSFormInput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.RTSFormInput")
    (field [f_logUtil JR.null])
    (field [f_groupCommonFactory JR.null])
    (field [f_hashtable JR.null])
    (field [f_newUnconstructedRTSLayerInterfaceArray JR.null])
    (field [f_groupInterfaceArray JR.null])
    (field [f_selectedGeographicCellPosition JR.null])
    (field [f_stickyItemSelected #f])
    (field [f_selectedStickyItemIndex 0])
    (field [f_selectedStickyItem JR.null])
    (define/public (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processAtPoint_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
    (let ([_index JR.null][_scrollSelectionForm JR.null][_item JR.null])
      (let/ec jreturn
        (set! _index (JR.send this jm_getIndexAt_2 _rtsPlayerLayerInterface _point))
        (when (< _index 0)
            (begin
            (jreturn (void))))
        (set! _scrollSelectionForm (JR.send _rtsPlayerLayerInterface jm_getCurrentScrollSelectionForm_0))
        (set! _item (JR.send _scrollSelectionForm jm_get_1 _index))
        (when (JR.null? _item)
            (begin
            (jreturn (void))))
        (JR.send this jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))))
    (define/public (jm_process_1 _layerManager)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setAllBinaryGameLayerManager_1 _layerManager))))
    (define/public (jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processSticky_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
    (let ([_index JR.null][_scrollSelectionForm JR.null][_item JR.null])
      (let/ec jreturn
        (set! _index (JR.send this jm_getIndexAt_2 _rtsPlayerLayerInterface _point))
        (when (< _index 0)
            (begin
            (jreturn #f)))
        (set! _scrollSelectionForm (JR.send _rtsPlayerLayerInterface jm_getCurrentScrollSelectionForm_0))
        (set! _item (JR.send _scrollSelectionForm jm_get_1 _index))
        (when (JR.null? _item)
            (begin
            (jreturn #f)))
        (JR.send this jm_processStickyGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
        (jreturn #t))))
    (define/public (jm_processStickyGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getItemAt_2 _rtsPlayerLayerInterface _point)
    (let ([_scrollSelectionForm JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Point: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _point)) jm_toString_0) this "getItemAt")
        (set! _scrollSelectionForm (JR.send _rtsPlayerLayerInterface jm_getCurrentScrollSelectionForm_0))
        (jreturn (JR.send _scrollSelectionForm jm_getSelectedItem_1 _point)))))
    (define/public (jm_getIndexAt_2 _rtsPlayerLayerInterface _point)
    (let ([_scrollSelectionForm JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Point: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _point)) jm_toString_0) this "getItemAt")
        (set! _scrollSelectionForm (JR.send _rtsPlayerLayerInterface jm_getCurrentScrollSelectionForm_0))
        (jreturn (JR.send _scrollSelectionForm jm_getSelectedIndexForPoint_1 _point)))))
    (define/public (jm_getInstance_3 _layerManager _aItem _geographicMapCellPosition)
    (let ([_item JR.null][_layerInterfaceFactoryInterface JR.null][_cellPoint JR.null])
      (let/ec jreturn
        (set! _item _aItem)
        (set! _layerInterfaceFactoryInterface (JR.send _item jm_getLayerInterfaceFactoryInterface_0))
        (set! _cellPoint (JR.send _geographicMapCellPosition jm_getPoint_0))
        (when (not (JR.null? _layerInterfaceFactoryInterface))
            (begin
            (JR.send (JR.get-field f_hashtable this) jm_put_2 (AllBinaryGameLayerManager.jstatic_ID) _layerManager)
            (jreturn (JR.send _layerInterfaceFactoryInterface jm_getNextInstance_4 (JR.send this jm_getHashtable_0) (JR.send _cellPoint jm_getX_0) (JR.send _cellPoint jm_getY_0) (JR.send _cellPoint jm_getZ_0)))))
        (jreturn (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))
    (define/public (jm_getSelectedGeographicCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selectedGeographicCellPosition this)))))
    (define/public (jm_setSelectedGeographicCellPosition_1 _selectedGeographicCellPosition)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Selected GeographicMapCellPosition: ") jm_append_1 (JR.send _selectedGeographicCellPosition jm_toString_0)) jm_toString_0) this "setSelectedGeographicCellPosition")
        (JR.set-field! f_selectedGeographicCellPosition this _selectedGeographicCellPosition))))
    (define/public (jm_isStickyItemSelected_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_stickyItemSelected this)))))
    (define/public (jm_setStickyItemSelected_1 _stickyItemSelected)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_stickyItemSelected this _stickyItemSelected))))
    (define/public (jm_getSelectedStickyItem_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selectedStickyItem this)))))
    (define/public (jm_setSelectedStickyItem_1 _selectedStickyItem)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selectedStickyItem this _selectedStickyItem))))
    (define/public (jm_getSelectedStickyItemIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selectedStickyItemIndex this)))))
    (define/public (jm_setSelectedStickyItemIndex_1 _selectedStickyItemIndex)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selectedStickyItemIndex this _selectedStickyItemIndex))))
    (define/public (jm_getHashtable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hashtable this)))))))
(define (RTSFormInput.jclassValue) RTSFormInput%)
(JR.registerType "RTSFormInput" RTSFormInput%)

(define (RTSFormInput.jinit_1 this _groupInterfaceArray)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_groupCommonFactory this (GroupCommonFactory.jm_getInstance_0))
    (set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (set-field! f_newUnconstructedRTSLayerInterfaceArray this (JR.newArray JR.null 7))
    
    (set-field! f_selectedGeographicCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (set-field! f_selectedStickyItem this (ABCustomItem.jm_getNullInstance_0))
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _index (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_groupInterfaceArray this _groupInterfaceArray)
        (JR.send (JR.get-field f_hashtable this) jm_put_2 (JR.get-field f_NAME (DirectionFactory.jm_getInstance_0)) (JR.get-field f_DOWN (DirectionFactory.jm_getInstance_0)))
        (when (not (JR.null? _groupInterfaceArray))
            (begin
            (JR.send (JR.get-field f_hashtable this) jm_put_2 (JR.get-field f_ID (JR.get-field f_groupCommonFactory this)) _groupInterfaceArray))))))
(define (RTSFormInput.jnew_1 _groupInterfaceArray)
  (define this (new RTSFormInput% [jclass "RTSFormInput"]))
  (RTSFormInput.jinit_1 this _groupInterfaceArray)
  this)



