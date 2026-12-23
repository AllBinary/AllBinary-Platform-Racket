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
;; package views.admin.inventory.listings

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/HashSet.rkt"
  "../../../../java/util/Set.rkt"
  "../../../../java/lang/Integer.rkt"
  "./ProductListingInterface.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntity.rkt" (StoreFrontsEntity.jnew_0)])
(lazy-require ["../../../../org/allbinary/data/tables/staticpages/StaticPagesEntity.rkt" (StaticPagesEntity.jnew_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity.rkt" (InventoryEntity.jnew_0)])
(lazy-require ["../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_GENERATEALLSTORES)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/InputOutputTypeData.rkt" (InputOutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/SpecialCharacterUtil.rkt" (SpecialCharacterUtil.jm_getHashMap_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/string/tokens/UniqueTokens.rkt" (UniqueTokens.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../views/generic/inventory/InventoryColumnUtil.rkt" (InventoryColumnUtil.jm_getInstance_0)])
(lazy-require ["../../../../views/generic/inventory/InventorySearchUtil.rkt" (InventorySearchUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ProductListingInterface.rkt"))

(define ProductListing%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.listings.ProductListing")
    (field [f_logUtil JR.null])
    (field [f_directory JR.null])
    (field [f_basicItemData JR.null])
    (field [f_storeFronts JR.null])
    (field [f_staticPages JR.null])
    (field [f_inventory JR.null])
    (field [f_searchRequest JR.null])
    (field [f_INVENTORY JR.null])
    (define/public (jm_getHashSet_1 _storeFront)
    (let ([_inventoryColumnUtil JR.null][_keywords JR.null][_subStoreVector JR.null][_size JR.null][_subStore JR.null][_substoreKeywords JR.null][_index JR.null][_uniqueTokens JR.null][_keywordHashSet JR.null])
      (let/ec jreturn
        (set! _inventoryColumnUtil (InventoryColumnUtil.jm_getInstance_0))
        (set! _keywords (JR.send _inventoryColumnUtil jm_getColumnWhereLike_3 (JR.get-field f_inventory this) (JR.send _storeFront jm_getCategoryPath_0) (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this))))
        (set! _subStoreVector (JR.send _storeFront jm_getSubStores_0))
        (set! _size (JR.send _subStoreVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _subStore (JR.send _subStoreVector jm_get_1 _index))
            (set! _substoreKeywords (JR.send _inventoryColumnUtil jm_getColumnWhereLike_3 (JR.get-field f_inventory this) (JR.concat (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)) _subStore) (JR.get-field f_CATEGORY (JR.get-field f_basicItemData this))))
            (JR.send _keywords jm_addAllList_1 _substoreKeywords))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _uniqueTokens (UniqueTokens.jnew_0))
        (set! _keywordHashSet (JR.send _uniqueTokens jm_getWhithoutDashesAndSkipNumberOnlyTokens_1 _keywords))
        (jreturn _keywordHashSet))))
    (define/public (jm_savePage_2 _file _data)
    (let ([_newFile JR.null][_idOutData JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_STATICPAGEGENERATIONLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Creating File: " _file) this "generateAll()")))
        (set! _newFile (AbFile.jm_createAbFile_1 _file))
        (when (JR.send _newFile jm_exists_0)
            (begin
            (JR.send _newFile jm_delete_0)))
        (JR.send _newFile jm_createNewFile_0)
        (if (JR.send _newFile jm_exists_0)
            (begin
            (set! _idOutData (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _newFile))
            (JR.send _idOutData jm_writeBytes_1 _data)
            (JR.send _idOutData jm_flush_0)
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _idOutData)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_STATICPAGEGENERATIONLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Wrote Total Bytes: " (JR.str (JR.valueCall _newFile 'jm_length_0))) this "generateAll()"))))
            (begin
            (raise (JR.newException "Exception" (JR.concat "Could Not Create: " _file))))))))
    (define/public (jm_create_4 _keywordData _keywordFilenameHashMap _vector _staticPath)
    (let ([_stringBuffer JR.null][_hashMap JR.null][_pageName JR.null][_searchParams JR.null][_abeClientInformation JR.null][_inventorySearchUtil JR.null][_productListingPages JR.null][_indexStr JR.null][_file JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _hashMap (SpecialCharacterUtil.jm_getHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (set! _pageName (JR.send (Replace.jnew_1 _hashMap) jm_all_1 _keywordData))
        (set! _searchParams (JR.send (JR.get-field f_searchRequest this) jm_getParams_0))
        (JR.send _searchParams jm_add_2 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this)) _keywordData)
        (JR.send _searchParams jm_setStartPage_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_searchRequest this) jm_setParams_1 _searchParams)
        (JR.send (JR.get-field f_searchRequest this) jm_setFileBaseName_1 _pageName)
        (set! _abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (set! _inventorySearchUtil (InventorySearchUtil.jm_getInstance_0))
        (set! _productListingPages (JR.send _inventorySearchUtil jm_search_3 _abeClientInformation (JR.get-field f_searchRequest this) _vector))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _productListingPages))
                (let/ec jcontinue
            (when (JR.null? (vector-ref _productListingPages _index))
                (begin
                (jbreak (void))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_STATICPAGEGENERATIONLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Saving Listing: " (JR.str _index)) this "generateAll()")))
            (set! _indexStr (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (when (> _index 0)
                (begin
                (set! _indexStr (JR.str _index))))
            (JR.send _keywordFilenameHashMap jm_put_2 _keywordData (JR.concat _pageName _indexStr))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 (JR.send _staticPath jm_toString_0))
            (JR.send _stringBuffer jm_append_1 _pageName)
            (JR.send _stringBuffer jm_append_1 _indexStr)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_DEFAULT (InputOutputTypeData.jm_getInstance_0)))
            (set! _file (JR.send _stringBuffer jm_toString_0))
            (when (not (JR.send (JR.get-field f_directory this) jm_create_1 _staticPath))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Could Not Create Directory: " (JR.str _staticPath))))))
            (JR.send this jm_savePage_2 _file (vector-ref _productListingPages _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_addStaticPageInfoToDatabase_2 _storeFront _keywordFilenameHashMap)
    (let ([_keywordHashSet JR.null][_keywordArray JR.null][_size JR.null][_insertVector JR.null][_keywordData JR.null][_fileName JR.null][_index JR.null])
      (let/ec jreturn
        (set! _keywordHashSet (JR.send _keywordFilenameHashMap jm_keySet_0))
        (set! _keywordArray (JR.send _keywordHashSet jm_toArray_0))
        (set! _size (JR.length _keywordArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _insertVector (BasicArrayListD.jnew_0))
            (set! _keywordData (vector-ref _keywordArray _index))
            (set! _fileName (JR.send _keywordFilenameHashMap jm_get_1 _keywordData))
            (JR.send _insertVector jm_add_1 (JR.send _storeFront jm_getName_0))
            (JR.send _insertVector jm_add_1 _keywordData)
            (JR.send _insertVector jm_add_1 _fileName)
            (JR.send (JR.get-field f_staticPages this) jm_insert_1 _insertVector))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_generateAll_0)
    (let ([_storeFront JR.null][_stringBuffer JR.null][_staticPath JR.null][_keywordHashSet JR.null][_keywordArray JR.null][_size JR.null][_keywordFilenameHashMap JR.null][_inventorySearchUtil JR.null][_vector JR.null][_keywordData JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _storeFront (JR.send (JR.get-field f_searchRequest this) jm_getStoreFront_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
            (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getName_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getStaticPath_0))
            (set! _staticPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_STATICPAGEGENERATIONLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Store Static Pages Path: " (JR.str _staticPath)) this "generateAll()")))
            (set! _keywordHashSet (JR.send this jm_getHashSet_1 _storeFront))
            (set! _keywordArray (JR.send _keywordHashSet jm_toArray_0))
            (set! _size (JR.length _keywordArray))
            (set! _keywordFilenameHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (when (= _size 0)
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 "Products For ")
                (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getName_0))
                (JR.send _stringBuffer jm_append_1 " Store Not Found")
                (jreturn (JR.send _stringBuffer jm_toString_0))))
            (set! _inventorySearchUtil (InventorySearchUtil.jm_getInstance_0))
            (set! _vector (JR.send _inventorySearchUtil jm_getBasicItemIdColumn_1 (JR.get-field f_searchRequest this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _keywordData (vector-ref _keywordArray _index))
                (when (> (string-length _keywordData) 1)
                    (begin
                    (JR.send this jm_create_4 _keywordData _keywordFilenameHashMap _vector _staticPath))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send this jm_addStaticPageInfoToDatabase_2 _storeFront _keywordFilenameHashMap)
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 "Static Files Generated Successfully For ")
            (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getName_0))
            (JR.send _stringBuffer jm_append_1 " it used packages ")
            (JR.send _stringBuffer jm_append_1 (JR.send _storeFront jm_getPackageLocation_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INVENTORY this))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_generateAll_1 _storeName)
    (let ([_stringBuffer JR.null][_storeFrontVector JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (if (not (JR.null? _storeName))
                (begin
                (if (not (= (JR.compareTo _storeName (GLOBALS2.jstatic_GENERATEALLSTORES)) 0))
                    (begin
                    (JR.send (JR.get-field f_searchRequest this) jm_setStoreFront_1 (JR.send (JR.get-field f_storeFronts this) jm_getStoreFrontInterface_1 _storeName))
                    (JR.send _stringBuffer jm_append_1 (JR.send this jm_generateAll_0))
                    (JR.send _stringBuffer jm_append_1 "<br />"))
                    (begin
                    (set! _storeFrontVector (JR.send (JR.get-field f_storeFronts this) jm_getStoreFrontNames_0))
                    (set! _size (JR.send _storeFrontVector jm_size_0))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index _size)
                            (let/ec jcontinue
                        (set! _storeName (JR.send _storeFrontVector jm_get_1 _index))
                        (JR.send (JR.get-field f_searchRequest this) jm_setStoreFront_1 (JR.send (JR.get-field f_storeFronts this) jm_getStoreFrontInterface_1 _storeName))
                        (JR.send _stringBuffer jm_append_1 (JR.send this jm_generateAll_0))
                        (JR.send _stringBuffer jm_append_1 "<br />"))
                            (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
                (begin
                (jreturn "Generation Failed No Store Specified<br/>")))
            (JR.send _stringBuffer jm_append_1 "All Static Pages Generated<br/>")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))))
(define (ProductListing.jclassValue) ProductListing%)
(JR.registerType "ProductListing" ProductListing%)

(define (ProductListing.jinit_1 this _searchRequest)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    (set-field! f_INVENTORY this ".InventoryView")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_searchRequest this _searchRequest)
        (JR.set-field! f_storeFronts this (StoreFrontsEntity.jnew_0))
        (JR.set-field! f_staticPages this (StaticPagesEntity.jnew_0))
        (JR.set-field! f_inventory this (InventoryEntity.jnew_0)))))
(define (ProductListing.jnew_1 _searchRequest)
  (define this (new ProductListing% [jclass "ProductListing"]))
  (ProductListing.jinit_1 this _searchRequest)
  this)



