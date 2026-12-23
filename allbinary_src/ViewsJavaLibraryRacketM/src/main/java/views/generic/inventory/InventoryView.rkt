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
;; package views.generic.inventory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"
  "../../../java/lang/Integer.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/InventoryData.rkt" (InventoryData.jstatic_INVENTORY)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemView.rkt" (BasicItemView.jnew_2)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/control/search/SearchData.rkt" (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define InventoryView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.InventoryView")
    (define/public (jm_toXmlNode_1 _document)
    (let ([_inventoryEntityInterface JR.null][_inventoryNode JR.null][_itemVector JR.null][_size JR.null][_itemInterface JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "toXmlNode")))
            (set! _inventoryEntityInterface (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
            (set! _inventoryNode (JR.send _document jm_createElement_1 (InventoryData.jstatic_INVENTORY)))
            (set! _itemVector (JR.send _inventoryEntityInterface jm_getItems_1 (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0))))
            (JR.send _inventoryNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE) (JR.str (JR.send _itemVector jm_size_0))))
            (set! _size (JR.send _itemVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _itemInterface (JR.send _itemVector jm_get_1 _index))
                (if (not (JR.null? _itemInterface))
                    (begin
                    (set! _node (JR.send (BasicItemView.jnew_2 _itemInterface (BasicArrayListD.jnew_0)) jm_toXmlNode_1 _document))
                    (JR.send _inventoryNode jm_appendChild_1 _node))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Inventory" this "toXmlNode"))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _inventoryNode)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ([_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view Inventory")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (jreturn _error)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (InventoryView.jclassValue) InventoryView%)
(JR.registerType "InventoryView" InventoryView%)

(JR.registerClass! InventoryView% HttpStoreComponentView% #f)

(define (InventoryView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (InventoryView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new InventoryView% [jclass "InventoryView"]))
  (InventoryView.jinit_1 this _transformInfoInterface)
  this)



