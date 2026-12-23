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
  "../../../../../org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/ImageItem.rkt" (ImageItem.jstatic_LAYOUT_DEFAULT)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSGameStrings.rkt" (RTSGameStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem.rkt" (LayerInterfaceFactoryImageItem.jnew_7)])
(lazy-require ["../../../../../org/allbinary/game/layer/item/RTSLayerTextAnimation.rkt" (RTSLayerTextAnimation.jnew_2)])
(lazy-require ["../../../../../org/allbinary/image/GameFeatureImageCacheFactory.rkt" (GameFeatureImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/form/item/CustomItemUtil.rkt" (CustomItemUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface.rkt"))

(define UnitItemArrayFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.unit.UnitItemArrayFactory")
    (field [f_commonSeps JR.null])
    (field [f_basicColor JR.null])
    (field [f_resources JR.null])
    (define/public (jm_createFlagItem_2 _flagResources _layerInterfaceFactoryInterface)
    (let ([_name JR.null][_index JR.null])
      (let/ec jreturn
        (set! _name (JR.get-field f_NAME _flagResources))
        (set! _index (JR.indexOf _name (JR.get-field f_SPACE (JR.get-field f_commonSeps this))))
        (when (>= _index 0)
            (begin
            (set! _name (JR.substring _name _index))))
        (jreturn (JR.send this jm_createNamedFlagItem_3 _flagResources _name _layerInterfaceFactoryInterface)))))
    (define/public (jm_createNamedFlagItem_3 _flagResources _name _layerInterfaceFactoryInterface)
    (let ([_IMAGE_CACHE JR.null][_image JR.null][_item JR.null])
      (let/ec jreturn
        (set! _IMAGE_CACHE (GameFeatureImageCacheFactory.jm_getInstance_0))
        (set! _image (JR.send _IMAGE_CACHE jm_getWithKey_1 (JR.get-field f_RESOURCE_ICON _flagResources)))
        (set! _item (LayerInterfaceFactoryImageItem.jnew_7 _name _image (ImageItem.jstatic_LAYOUT_DEFAULT) (JR.get-field f_NAME _flagResources) (JR.get-field f_basicColor this) (vector (RTSLayerTextAnimation.jnew_2 (JR.get-field f_DRAGGABLE (RTSGameStrings.jm_getInstance_0)) _image)) _layerInterfaceFactoryInterface))
        (jreturn _item))))
    (define/public (jm_getItems_0)
    (let ()
      (let/ec jreturn
        (jreturn (UnitItemArrayFactory.jstatic_ITEMS)))))
    (define/public (jm_getResources_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_resources this)))))
    (define/public (jm_indexOf_1 _basicGameResources)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.length (JR.get-field f_resources this)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (when (eq? (vector-ref (JR.get-field f_resources this) _index) _basicGameResources)
                (begin
                (jreturn _index))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn (JR.i32 (- 1))))))))
(define (UnitItemArrayFactory.jclassValue) UnitItemArrayFactory%)
(JR.registerType "UnitItemArrayFactory" UnitItemArrayFactory%)

(define UnitItemArrayFactory.jcell_ITEMS 'jnone)
(define (UnitItemArrayFactory.jstatic_ITEMS)
  (when (eq? UnitItemArrayFactory.jcell_ITEMS 'jnone) (set! UnitItemArrayFactory.jcell_ITEMS (JR.get-field f_CUSTOM_ITEM_ARRAY (CustomItemUtil.jm_getInstance_0))))
  UnitItemArrayFactory.jcell_ITEMS)
(define (UnitItemArrayFactory.jsetstatic_ITEMS value) (set! UnitItemArrayFactory.jcell_ITEMS value))

(define (UnitItemArrayFactory.jinit_1 this _resources)
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_basicColor this (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_resources this _resources))))
(define (UnitItemArrayFactory.jnew_1 _resources)
  (define this (new UnitItemArrayFactory% [jclass "UnitItemArrayFactory"]))
  (UnitItemArrayFactory.jinit_1 this _resources)
  this)



