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
;; package views.generic.basket

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../java/util/Set.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/basket/BasketData.rkt" (BasketData.jstatic_BASKET BasketData.jstatic_ITEMTOTALINBASKET BasketData.jstatic_ITEMTOTAL BasketData.jstatic_TOTALWEIGHT BasketData.jstatic_SUBTOTAL)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemView.rkt" (BasicItemView.jnew_2)])
(lazy-require ["../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_1)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/control/search/SearchData.rkt" (SearchData.jstatic_TOTAL_NUMBER_ITEMS)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define BasketView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.basket.BasketView")
    (field [f_request JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_inventoryEntity JR.null][_basketInterface JR.null][_basketNode JR.null][_itemsAndNumberInBasket JR.null][_numberOfResults JR.null][_items JR.null][_productArray JR.null][_size JR.null][_product JR.null][_itemInterface JR.null][_basicItemView JR.null][_node JR.null][_numberInBasket JR.null][_itemPrice JR.null][_itemTotal JR.null][_index JR.null][_totalNumberNode JR.null][_totalNumberTextNode JR.null][_totalWeightNode JR.null][_totalWeightTextNode JR.null][_subTotalNode JR.null][_subTotalTextNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (set! _inventoryEntity (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
            (set! _basketInterface (JR.send (JR.send (JR.send this jm_getWeblisketSession_0) jm_getOrder_0) jm_getBasket_0))
            (set! _basketNode (JR.send _document jm_createElement_1 (BasketData.jstatic_BASKET)))
            (set! _itemsAndNumberInBasket (JR.send _basketInterface jm_getItems_0))
            (set! _numberOfResults 1)
            (set! _items (JR.send _itemsAndNumberInBasket jm_keySet_0))
            (set! _productArray (JR.send _items jm_toArray_0))
            (set! _size (JR.length _productArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _product (JR.copyString (vector-ref _productArray _index)))
                (set! _itemInterface (JR.send _inventoryEntity jm_getItem_1 _product))
                (if (not (JR.null? _itemInterface))
                    (begin
                    (set! _basicItemView (BasicItemView.jnew_2 _itemInterface (BasicArrayListD.jnew_0)))
                    (set! _node (JR.send _basicItemView jm_toXmlNode_1 _document))
                    (set! _numberInBasket (JR.toString (JR.send _basketInterface jm_getNumberOf_1 _product)))
                    (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (BasketData.jstatic_ITEMTOTALINBASKET) _numberInBasket))
                    (set! _itemPrice (JR.send _itemInterface jm_getPrice_0))
                    (set! _itemTotal (Money.jnew_1 _itemPrice))
                    (JR.send _itemTotal jm_multiply_1 (JR.valueCall (JR.send _basketInterface jm_getNumberOf_1 _product) 'jm_intValue_0))
                    (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (BasketData.jstatic_ITEMTOTAL) (JR.send _itemTotal jm_toString_0)))
                    (JR.send _basketNode jm_appendChild_1 _node))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Product Failed: " _product) this "toXmlNode")))
                (set! _numberOfResults (JR.i32 (+ _numberOfResults 1))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _totalNumberNode (JR.send _document jm_createElement_1 (SearchData.jstatic_TOTAL_NUMBER_ITEMS)))
            (set! _totalNumberTextNode (JR.send _document jm_createTextNode_1 (JR.toString (JR.send _basketInterface jm_getNumberOfItems_0))))
            (JR.send _totalNumberNode jm_appendChild_1 _totalNumberTextNode)
            (set! _totalWeightNode (JR.send _document jm_createElement_1 (BasketData.jstatic_TOTALWEIGHT)))
            (set! _totalWeightTextNode (JR.send _document jm_createTextNode_1 (JR.toString (JR.send _basketInterface jm_getTotalWeight_0))))
            (JR.send _totalWeightNode jm_appendChild_1 _totalWeightTextNode)
            (set! _subTotalNode (JR.send _document jm_createElement_1 (BasketData.jstatic_SUBTOTAL)))
            (set! _subTotalTextNode (JR.send _document jm_createTextNode_1 (JR.toString (JR.send _basketInterface jm_getSubTotal_0))))
            (JR.send _subTotalNode jm_appendChild_1 _subTotalTextNode)
            (JR.send _basketNode jm_appendChild_1 _totalNumberNode)
            (JR.send _basketNode jm_appendChild_1 _totalWeightNode)
            (JR.send _basketNode jm_appendChild_1 _subTotalNode)
            (jreturn _basketNode)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (BasketView.jclassValue) BasketView%)
(JR.registerType "BasketView" BasketView%)

(JR.registerClass! BasketView% HttpStoreComponentView% #f)

(define (BasketView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0)))))
(define (BasketView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new BasketView% [jclass "BasketView"]))
  (BasketView.jinit_1 this _transformInfoInterface)
  this)



