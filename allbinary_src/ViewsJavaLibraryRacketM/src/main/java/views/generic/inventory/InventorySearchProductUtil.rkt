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
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemView.rkt" (BasicItemView.jnew_2)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/StoreTransformer.rkt" (StoreTransformer.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/data/TransformStoreDocumentFactory.rkt" (TransformStoreDocumentFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/TransformInfoHttpSearch.rkt" (TransformInfoHttpSearch.jnew_1)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define InventorySearchProductUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.InventorySearchProductUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_ITEM_NOT_FOUND JR.null])
    (define/public (jm_getProduct_3 _abeClientInformation _searchRequest _product)
    (let ([_inventoryEntityInterface JR.null][_itemInterface JR.null][_viewDocumentInterface JR.null][_success JR.null][_outputStr JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "getProduct" _e)))
            (raise (JR.newException "Exception" "Failed to getProduct"))))])
            (set! _inventoryEntityInterface (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
            (set! _itemInterface (JR.send _inventoryEntityInterface jm_getItem_1 _product))
            (if (not (JR.null? _itemInterface))
                (begin
                (set! _viewDocumentInterface (TransformStoreDocumentFactory.jm_getInstance_1 _searchRequest))
                (JR.send (JR.send _viewDocumentInterface jm_getBaseNode_0) jm_appendChild_1 (JR.send (BasicItemView.jnew_2 _itemInterface (BasicArrayListD.jnew_0)) jm_toXmlNode_1 (JR.send _viewDocumentInterface jm_getDoc_0)))
                (set! _success (XmlDocumentHelper.jm_toString_1 (JR.send _viewDocumentInterface jm_getDoc_0)))
                (set! _outputStr (JR.send (StoreTransformer.jnew_2 _abeClientInformation (TransformInfoHttpSearch.jnew_1 _searchRequest)) jm_translate_1 _success))
                (jreturn _outputStr))
                (begin
                (jreturn (JR.get-field f_ITEM_NOT_FOUND this))))))))))
(define (InventorySearchProductUtil.jclassValue) InventorySearchProductUtil%)
(JR.registerType "InventorySearchProductUtil" InventorySearchProductUtil%)

(define InventorySearchProductUtil.jcell_instance 'jnone)
(define (InventorySearchProductUtil.jstatic_instance)
  (when (eq? InventorySearchProductUtil.jcell_instance 'jnone) (set! InventorySearchProductUtil.jcell_instance (InventorySearchProductUtil.jnew_0)))
  InventorySearchProductUtil.jcell_instance)
(define (InventorySearchProductUtil.jsetstatic_instance value) (set! InventorySearchProductUtil.jcell_instance value))

(define (InventorySearchProductUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_ITEM_NOT_FOUND this "Item Not Found.")
  (void))
(define (InventorySearchProductUtil.jnew_0)
  (define this (new InventorySearchProductUtil% [jclass "InventorySearchProductUtil"]))
  (InventorySearchProductUtil.jinit_0 this)
  this)

(define (InventorySearchProductUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InventorySearchProductUtil.jstatic_instance)))))



