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
  "../../../java/util/HashMap.rkt"
  "../../../java/lang/Integer.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/InventoryData.rkt" (InventoryData.jstatic_INVENTORY)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/basket/BasketData.rkt" (BasketData.jstatic_ITEMTOTALINBASKET)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemView.rkt" (BasicItemView.jnew_2)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3 ModDomHelper.jm_createNameValueNodes_4)])
(lazy-require ["../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/control/search/SearchData.rkt" (SearchData.jstatic_DEFAULT_PAGE_LENGTH SearchData.jstatic_PAGE SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE SearchData.jstatic_TOTAL_NUMBER_PAGES SearchData.jstatic_TOTAL_NUMBER_ITEMS SearchData.jstatic_SEARCH SearchData.jstatic_PAGE_INFO)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/StoreTransformer.rkt" (StoreTransformer.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/data/TransformStoreDocumentFactory.rkt" (TransformStoreDocumentFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/TransformInfoHttpSearch.rkt" (TransformInfoHttpSearch.jnew_1)])
(lazy-require ["../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InventoryColumnUtil.rkt" (InventoryColumnUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define InventorySearchUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.InventorySearchUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonPhoneStrings JR.null])
    (field [f_basicItemData JR.null])
    (define/public (jm_getBasicItemIdColumn_1 _searchRequest)
    (let ([_inventoryEntityInterface JR.null][_storeFrontInterface JR.null][_inventorySearchUtil JR.null][_column JR.null][_subStoreVector JR.null][_size JR.null][_subStore JR.null][_substoreIdColumn JR.null][_index JR.null])
      (let/ec jreturn
        (set! _inventoryEntityInterface (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
        (set! _storeFrontInterface (JR.send _searchRequest jm_getStoreFront_0))
        (set! _inventorySearchUtil (InventoryColumnUtil.jm_getInstance_0))
        (set! _column (JR.send _inventorySearchUtil jm_getColumnWhereLike_3 _inventoryEntityInterface (JR.send _storeFrontInterface jm_getCategoryPath_0) (JR.get-field f_ID (JR.get-field f_basicItemData this))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Items Found: " (JR.str (JR.send _column jm_size_0))) this "search")))
        (set! _subStoreVector (JR.send _storeFrontInterface jm_getSubStores_0))
        (set! _size (JR.send _subStoreVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _subStore (JR.send _subStoreVector jm_get_1 _index))
            (set! _substoreIdColumn (JR.send _inventorySearchUtil jm_getColumnWhereLike_3 _inventoryEntityInterface _subStore (JR.get-field f_ID (JR.get-field f_basicItemData this))))
            (JR.send _column jm_addAllList_1 _substoreIdColumn))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Items Found Including SubStores: " (JR.str (JR.send _column jm_size_0))) this "search")))
        (jreturn _column))))
    (define/public (jm_getNoResults_2 _viewDocumentInterface _inventoryNode)
    (let ([_success JR.null])
      (let/ec jreturn
        (JR.send _inventoryNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 (JR.send _viewDocumentInterface jm_getDoc_0) (SearchData.jstatic_TOTAL_NUMBER_PAGES) (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this))))
        (JR.send _inventoryNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 (JR.send _viewDocumentInterface jm_getDoc_0) (SearchData.jstatic_TOTAL_NUMBER_ITEMS) (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this))))
        (set! _success (XmlDocumentHelper.jm_toString_1 (JR.send _viewDocumentInterface jm_getDoc_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "No Results Xml: " _success) this "search")))
        (jreturn _success))))
    (define/public (jm_search_3 _abeClientInformation _searchRequest _column)
    (let ([_inventoryEntityInterface JR.null][_searchParams JR.null][_startPage JR.null][_endPage JR.null][_pageLength JR.null][_savedPagesInRange JR.null][_columnValueHashMap JR.null][_keyword JR.null][_stringBuffer JR.null][_MAXPAGES JR.null][_productListingPages JR.null][_documents JR.null][_inventoryNodes JR.null][_lastPage JR.null][_numberOfResultsOnCurrentPage JR.null][_numberOfResults JR.null][_viewDocumentInterface JR.null][_inventoryNode JR.null][_currentPage JR.null][_size JR.null][_product JR.null][_itemInterface JR.null][_keywords JR.null][_itemNode JR.null][_index JR.null][_tempDocument JR.null][_pageIndex JR.null][_success JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "search" _e)))
            (jreturn JR.null)))])
            (set! _inventoryEntityInterface (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
            (set! _searchParams (JR.send _searchRequest jm_getParams_0))
            (set! _startPage (JR.valueCall (JR.send _searchParams jm_getStartPageInt_0) 'jm_intValue_0))
            (set! _endPage (JR.valueCall (JR.send _searchParams jm_getEndPageInt_0) 'jm_intValue_0))
            (set! _pageLength (JR.valueCall (JR.send _searchParams jm_getLengthInt_0) 'jm_intValue_0))
            (set! _savedPagesInRange 0)
            (set! _columnValueHashMap (JR.send _searchParams jm_get_0))
            (set! _keyword (JR.send (Replace.jnew_2 "-" (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_all_1 (JR.send _columnValueHashMap jm_get_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this)))))
            (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _keyword)
                (begin
                (jreturn JR.null)))
            (set! _stringBuffer (StringMaker.jnew_0))
            (if (>= _startPage 0)
                (begin
                (when (= _pageLength 0)
                    (begin
                    (set! _pageLength (SearchData.jstatic_DEFAULT_PAGE_LENGTH))))
                (set! _MAXPAGES 100)
                (set! _productListingPages (JR.newArray JR.null _MAXPAGES))
                (set! _documents (JR.newArray JR.null _MAXPAGES))
                (set! _inventoryNodes (JR.newArray JR.null _MAXPAGES))
                (set! _keyword (JR.toUpperCase _keyword))
                (set! _lastPage (JR.i32 (- 1)))
                (set! _numberOfResultsOnCurrentPage 0)
                (set! _numberOfResults 0)
                (set! _viewDocumentInterface (TransformStoreDocumentFactory.jm_getInstance_1 _searchRequest))
                (set! _inventoryNode (JR.send (JR.send _viewDocumentInterface jm_getDoc_0) jm_createElement_1 (InventoryData.jstatic_INVENTORY)))
                (JR.send (JR.send _viewDocumentInterface jm_getBaseNode_0) jm_appendChild_1 _inventoryNode)
                (JR.send _inventoryNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 (JR.send _viewDocumentInterface jm_getDoc_0) (SearchData.jstatic_PAGE) (JR.str _startPage)))
                (when (not (JR.null? (JR.send _searchRequest jm_getFileBaseName_0)))
                    (begin
                    (JR.send _inventoryNode jm_appendChild_1 (JR.send _searchRequest jm_getFileBaseNameNode_1 (JR.send _viewDocumentInterface jm_getDoc_0)))))
                (set! _currentPage (JR.i32 (- 1)))
                (set! _size (JR.send _column jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _product (JR.copyString (JR.send _column jm_get_1 _index)))
                    (set! _itemInterface (JR.send _inventoryEntityInterface jm_getItem_1 _product))
                    (set! _keywords (JR.send _itemInterface jm_getKeywords_0))
                    (set! _keywords (JR.toUpperCase _keywords))
                    (when (not (= (JR.indexOf _keywords _keyword) (JR.i32 (- 1))))
                        (begin
                        (when (and (>= (JR.i32 (+ _currentPage 1)) _startPage) (<= (JR.i32 (+ _currentPage 1)) _endPage))
                            (begin
                            (set! _itemNode (JR.send (BasicItemView.jnew_2 _itemInterface (BasicArrayListD.jnew_0)) jm_toXmlNode_1 (JR.send _viewDocumentInterface jm_getDoc_0)))
                            (JR.send _itemNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 (JR.send _viewDocumentInterface jm_getDoc_0) (BasketData.jstatic_ITEMTOTALINBASKET) (JR.get-field f_ONE (JR.get-field f_commonPhoneStrings this))))
                            (JR.send _inventoryNode jm_appendChild_1 (JR.send _itemNode jm_cloneNode_1 #t))))
                        (set! _currentPage (JR.i32 (- (JR.idiv (JR.i32 (+ _numberOfResults 1)) _pageLength) 1)))
                        (set! _numberOfResultsOnCurrentPage (JR.i32 (+ _numberOfResultsOnCurrentPage 1)))
                        (when (< _lastPage _currentPage)
                            (begin
                            (when (and (>= _currentPage _startPage) (<= _currentPage _endPage))
                                (begin
                                (JR.send _inventoryNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 (JR.send _viewDocumentInterface jm_getDoc_0) (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE) (JR.str _numberOfResultsOnCurrentPage)))
                                (vector-set! _documents _currentPage (JR.send _viewDocumentInterface jm_getDoc_0))
                                (vector-set! _inventoryNodes _currentPage _inventoryNode)
                                (set! _savedPagesInRange (JR.i32 (+ _savedPagesInRange 1)))
                                (set! _viewDocumentInterface (TransformStoreDocumentFactory.jm_getInstance_1 _searchRequest))
                                (set! _inventoryNode (JR.send (JR.send _viewDocumentInterface jm_getDoc_0) jm_createElement_1 (InventoryData.jstatic_INVENTORY)))
                                (JR.send (JR.send _viewDocumentInterface jm_getBaseNode_0) jm_appendChild_1 _inventoryNode)
                                (JR.send _inventoryNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 (JR.send _viewDocumentInterface jm_getDoc_0) (SearchData.jstatic_PAGE) (JR.str (JR.i32 (+ _currentPage 1)))))
                                (when (not (JR.null? (JR.send _searchRequest jm_getFileBaseName_0)))
                                    (begin
                                    (JR.send _inventoryNode jm_appendChild_1 (JR.send _searchRequest jm_getFileBaseNameNode_1 (JR.send _viewDocumentInterface jm_getDoc_0)))))))
                            (set! _lastPage _currentPage)
                            (set! _numberOfResultsOnCurrentPage 0)))
                        (set! _numberOfResults (JR.i32 (+ _numberOfResults 1)))
                        (when (>= _lastPage (JR.i32 (- _MAXPAGES 1)))
                            (begin
                            (jbreak (void)))))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (when (and (> _numberOfResultsOnCurrentPage 0) (and (>= (JR.i32 (+ _currentPage 1)) _startPage) (<= (JR.i32 (+ _currentPage 1)) _endPage)))
                    (begin
                    (JR.send _inventoryNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 (JR.send _viewDocumentInterface jm_getDoc_0) (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE) (JR.str (JR.i32 (- _numberOfResultsOnCurrentPage 1)))))
                    (vector-set! _documents (JR.i32 (+ _lastPage 1)) (JR.send _viewDocumentInterface jm_getDoc_0))
                    (vector-set! _inventoryNodes (JR.i32 (+ _lastPage 1)) _inventoryNode)
                    (set! _savedPagesInRange (JR.i32 (+ _savedPagesInRange 1)))))
                (when (> _numberOfResultsOnCurrentPage 0)
                    (begin
                    (set! _lastPage (JR.i32 (+ _lastPage 1)))))
                (when (> _endPage (JR.i32 (- _MAXPAGES 1)))
                    (begin
                    (set! _endPage (JR.i32 (- _MAXPAGES 1)))))
                (begin
                    (set! _index _startPage)
                    (let/ec jbreak (let jloop () (when (<= _index _endPage)
                        (let/ec jcontinue
                    (when (<= _index _lastPage)
                        (begin
                        (set! _tempDocument (vector-ref _documents _index))
                        (JR.send (vector-ref _inventoryNodes _index) jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _tempDocument (SearchData.jstatic_TOTAL_NUMBER_PAGES) (JR.str (JR.i32 (+ _lastPage 1)))))
                        (JR.send (vector-ref _inventoryNodes _index) jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _tempDocument (SearchData.jstatic_TOTAL_NUMBER_ITEMS) (JR.str _numberOfResults)))
                        (begin
                            (set! _pageIndex 0)
                            (let/ec jbreak (let jloop () (when (<= _pageIndex _lastPage)
                                (let/ec jcontinue
                            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                            (JR.send _stringBuffer jm_append_1 (JR.send _searchRequest jm_getFileBaseName_0))
                            (if (> (JR.valueCall _stringBuffer 'jm_length_0) 0)
                                (begin
                                (when (not (= _pageIndex 0))
                                    (begin
                                    (JR.send _stringBuffer jm_append_1 (JR.str _pageIndex))))
                                (JR.send (vector-ref _inventoryNodes _index) jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_4 _tempDocument (SearchData.jstatic_PAGE_INFO) (JR.str _pageIndex) (JR.send _stringBuffer jm_toString_0))))
                                (begin
                                (JR.send (vector-ref _inventoryNodes _index) jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_4 _tempDocument (SearchData.jstatic_PAGE_INFO) (JR.str _pageIndex) (SearchData.jstatic_SEARCH))))))
                                (set! _pageIndex (JR.i32 (+ _pageIndex 1))) (jloop)))))
                        (set! _success (XmlDocumentHelper.jm_toString_1 _tempDocument))
                        (vector-set! _productListingPages _index (JR.send (StoreTransformer.jnew_2 _abeClientInformation (TransformInfoHttpSearch.jnew_1 _searchRequest)) jm_translate_1 _success)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (when (= _savedPagesInRange 0)
                    (begin
                    (set! _result (JR.send this jm_getNoResults_2 _viewDocumentInterface _inventoryNode))
                    (vector-set! _productListingPages 0 (JR.send (StoreTransformer.jnew_2 _abeClientInformation (TransformInfoHttpSearch.jnew_1 _searchRequest)) jm_translate_1 _result))))
                (jreturn _productListingPages))
                (begin
                (jreturn JR.null)))))))))
(define (InventorySearchUtil.jclassValue) InventorySearchUtil%)
(JR.registerType "InventorySearchUtil" InventorySearchUtil%)

(define InventorySearchUtil.jcell_instance 'jnone)
(define (InventorySearchUtil.jstatic_instance)
  (when (eq? InventorySearchUtil.jcell_instance 'jnone) (set! InventorySearchUtil.jcell_instance (InventorySearchUtil.jnew_0)))
  InventorySearchUtil.jcell_instance)
(define (InventorySearchUtil.jsetstatic_instance value) (set! InventorySearchUtil.jcell_instance value))

(define (InventorySearchUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonPhoneStrings this (CommonPhoneStrings.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
  (void))
(define (InventorySearchUtil.jnew_0)
  (define this (new InventorySearchUtil% [jclass "InventorySearchUtil"]))
  (InventorySearchUtil.jinit_0 this)
  this)

(define (InventorySearchUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InventorySearchUtil.jstatic_instance)))))



