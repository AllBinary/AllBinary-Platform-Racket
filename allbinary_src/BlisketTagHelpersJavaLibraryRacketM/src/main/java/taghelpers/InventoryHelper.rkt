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
;; package taghelpers

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt"
  "../admin/taghelpers/TagHelper.rkt")
(lazy-require ["../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/http/AcceptableResponseGenerator.rkt" (AcceptableResponseGenerator.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/control/search/SearchParams.rkt" (SearchParams.jnew_1)])
(lazy-require ["../org/allbinary/logic/control/search/SearchRequest.rkt" (SearchRequest.jnew_6)])
(lazy-require ["../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../views/admin/inventory/listings/InventoryViewFactory.rkt" (InventoryViewFactory.jm_getInstance_1)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../admin/taghelpers/TagHelper.rkt"))

(define InventoryHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.InventoryHelper")
    (field [f_logUtil JR.null])
    (field [f_basicItemData JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_response JR.null])
    (field [f_request JR.null])
    (field [f_streetAddress JR.null])
    (field [f_id JR.null])
    (field [f_searchRequest JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_ID (JR.get-field f_basicItemData this)))))))
    (define/public (jm_viewSummary_0)
    (let ([_inventoryViewSearchInterface JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to View Summary")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "viewSummary()" _e)))
            (jreturn (JR.concat (JR.concat (JR.concat (JR.concat _error "<br>") "Exception: ") (JR.str _e)) "<br>"))))])
            (set! _inventoryViewSearchInterface (InventoryViewFactory.jm_getInstance_1 (JR.get-field f_searchRequest this)))
            (set! _result (JR.send _inventoryViewSearchInterface jm_getProduct_1 (JR.get-field f_id this)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Successfull Inventory View Summary" this "viewSummary()")))
            (jreturn _result)))))
    (define/public (jm_search_0)
    (let ([_stringUtil JR.null][_keywords JR.null][_inventoryViewSearchInterface JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to search Inventory by keyword")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "searchSingleDynamicPage()" _e)))
            (jreturn (JR.concat (JR.concat (JR.concat (JR.concat _error "<br>") "Exception: ") (JR.str _e)) "<br>"))))])
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (set! _keywords (JR.send (JR.send (JR.send (JR.get-field f_searchRequest this) jm_getParams_0) jm_get_0) jm_get_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this))))
            (when (or (JR.null? _keywords) (eq? (JR.compareTo _keywords (JR.get-field f_EMPTY_STRING _stringUtil)) 0))
                (begin
                (jreturn "Please enter a keyword in the search field above the Search button.")))
            (set! _inventoryViewSearchInterface (InventoryViewFactory.jm_getInstance_1 (JR.get-field f_searchRequest this)))
            (set! _result (JR.send _inventoryViewSearchInterface jm_searchSingleDynamicPage_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Successful Inventory Dynamic Search" this "searchSingleDynamicPage()")))
            (jreturn _result)))))))
(define (InventoryHelper.jclassValue) InventoryHelper%)
(JR.registerType "InventoryHelper" InventoryHelper%)

(JR.registerClass! InventoryHelper% TagHelper% #f)

(define (InventoryHelper.jinit_2 this _propertiesHashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_storeName JR.null][_xslFile JR.null][_storeFrontInterface JR.null][_contentType JR.null][_searchParams JR.null])
      (let/ec jreturn
        (JR.set-field! f_response this (JR.send _pageContext jm_getResponse_0))
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (set! _storeName (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (set! _xslFile (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_TEMPLATEFILENAME (TransformInfoData.jm_getInstance_0))))
        (when (not (JR.null? _storeName))
            (begin
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 _storeName))
            (set! _contentType (JR.send (AcceptableResponseGenerator.jm_getInstance_0) jm_get_1 (JR.get-field f_request this)))
            (set! _searchParams (SearchParams.jnew_1 (JR.get-field f_request this)))
            (JR.set-field! f_searchRequest this (SearchRequest.jnew_6 _storeFrontInterface _searchParams _xslFile _contentType _propertiesHashMap _pageContext))))
        (JR.send this jm_getFormData_0))))
(define (InventoryHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new InventoryHelper% [jclass "InventoryHelper"]))
  (InventoryHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



