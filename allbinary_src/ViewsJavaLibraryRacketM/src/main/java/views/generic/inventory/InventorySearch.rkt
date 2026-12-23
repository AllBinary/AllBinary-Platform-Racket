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
  "../../../views/admin/inventory/listings/InventoryViewSearchInterface.rkt")
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tables/staticpages/StaticPagesEntity.rkt" (StaticPagesEntity.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/InputOutputTypeData.rkt" (InputOutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InventorySearchUtil.rkt" (InventorySearchUtil.jm_getInstance_0)])
(lazy-require ["./InventorySearchProductUtil.rkt" (InventorySearchProductUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/admin/inventory/listings/InventoryViewSearchInterface.rkt"))

(define InventorySearch%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.InventorySearch")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_basicItemData JR.null])
    (field [f_searchRequest JR.null])
    (define/public (jm_searchSingleStaticPage_0)
    (let ([_storeFront JR.null][_searchParams JR.null][_columnValueHashMap JR.null][_file JR.null][_stringBuffer JR.null][_filePath JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "searchSingleStaticPage" _e)))
            (raise (JR.newException "Exception" "Failed retrieve Single Product Page Static"))))])
            (set! _storeFront (JR.send (JR.get-field f_searchRequest this) jm_getStoreFront_0))
            (set! _searchParams (JR.send (JR.get-field f_searchRequest this) jm_getParams_0))
            (set! _columnValueHashMap (JR.send _searchParams jm_get_0))
            (set! _file (JR.send (StaticPagesEntity.jnew_0) jm_getFile_2 (JR.send _storeFront jm_getName_0) (JR.send (Replace.jnew_2 "-" (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_all_1 (JR.send _columnValueHashMap jm_get_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this))))))
            (if (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _file)
                (begin
                (jreturn JR.null))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getCurrentHostName_0))
                (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getCurrentHostNamePath_0))
                (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getStaticPath_0))
                (JR.send _stringBuffer jm_append_1 _file)
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (JR.get-field f_searchRequest this) jm_getParams_0) jm_getEndPage_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_DEFAULT (InputOutputTypeData.jm_getInstance_0)))
                (set! _filePath (JR.send (Replace.jnew_2 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)) "%20") jm_all_1 (JR.send _stringBuffer jm_toString_0)))
                (jreturn _filePath)))))))
    (define/public (jm_searchSingleDynamicPage_0)
    (let ([_str JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "searchSingleDynamicPage" _e)))
            (raise (JR.newException "Exception" "Failed retrieve Single Product Page Dynamically"))))])
            (set! _str (JR.send this jm_search_0))
            (jreturn (vector-ref _str (JR.valueCall (JR.send (JR.send (JR.get-field f_searchRequest this) jm_getParams_0) jm_getStartPageInt_0) 'jm_intValue_0)))))))
    (define/public (jm_search_0)
    (let ([_abeClientInformation JR.null][_inventorySearchUtil JR.null][_vector JR.null])
      (let/ec jreturn
        (set! _abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (set! _inventorySearchUtil (InventorySearchUtil.jm_getInstance_0))
        (set! _vector (JR.send _inventorySearchUtil jm_getBasicItemIdColumn_1 (JR.get-field f_searchRequest this)))
        (jreturn (JR.send _inventorySearchUtil jm_search_3 _abeClientInformation (JR.get-field f_searchRequest this) _vector)))))
    (define/public (jm_getProduct_1 _product)
    (let ([_abeClientInformation JR.null])
      (let/ec jreturn
        (set! _abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (jreturn (JR.send (InventorySearchProductUtil.jm_getInstance_0) jm_getProduct_3 _abeClientInformation (JR.get-field f_searchRequest this) _product)))))))
(define (InventorySearch.jclassValue) InventorySearch%)
(JR.registerType "InventorySearch" InventorySearch%)

(define (InventorySearch.jinit_1 this _searchRequest)
  (void)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_searchRequest this _searchRequest))))
(define (InventorySearch.jnew_1 _searchRequest)
  (define this (new InventorySearch% [jclass "InventorySearch"]))
  (InventorySearch.jinit_1 this _searchRequest)
  this)



