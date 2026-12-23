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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "../../java/util/Map.rkt"
  "../../java/util/Set.rkt"
  "./ModifyTable.rkt")
(lazy-require ["../../org/allbinary/business/category/CategoryComponent.rkt" (CategoryComponent.jnew_1)])
(lazy-require ["../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/category/store/StoreCategoryFactory.rkt" (StoreCategoryFactory.jnew_1)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/data/tree/category/CategoryLoaderFactory.rkt" (CategoryLoaderFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2 DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/visual/transform/info/TransformInfoBasic.rkt" (TransformInfoBasic.jnew_3)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

(define CategoryRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.CategoryRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_pageContext JR.null])
    (field [f_hashMap JR.null])
    (field [f_request JR.null])
    (field [f_categoryLoaderInterface JR.null])
    (field [f_categoryInterface JR.null])
    (field [f_childCategoryInterface JR.null])
    (field [f_transformInfoInterface JR.null])
    (define/public (jm_getXmlData_0)
    (let ([_map JR.null][_categoryData JR.null][_keys JR.null][_keyArray JR.null][_size JR.null][_xmlRequest JR.null][_index JR.null][_document JR.null][_requestNode JR.null][_parentCategoryNode JR.null][_categoryNode JR.null][_childCategoryNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getXmlData()" _e)))))])
            (set! _map (JR.send (JR.get-field f_request this) jm_getParameterMap_0))
            (set! _categoryData (CategoryData.jm_getInstance_0))
            (set! _keys (JR.send _map jm_keySet_0))
            (set! _keyArray (JR.send _keys jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (when (> _size 0)
                (begin
                (set! _xmlRequest (vector-ref _keyArray 0))
                (set! _index 1)
                (let/ec jbreak (let jloop () (when (and (< _index _size) (not (JR.startsWith _xmlRequest (CategoryRequestHelper.jstatic_categoryRequest))))
                        (let/ec jcontinue
                    (set! _xmlRequest (vector-ref _keyArray _index))
                    (when (JR.startsWith _xmlRequest (CategoryRequestHelper.jstatic_categoryRequest))
                        (begin
                        (jbreak (void))))) (jloop))))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 _xmlRequest this "getXmlData()")))
                (set! _document (DomDocumentHelper.jm_create_1 _xmlRequest))
                (set! _requestNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_REQUEST _categoryData) (JR.send _document jm_getChildNodes_0)))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (XmlDocumentHelper.jm_toString_1 _document) this "getXmlData()")))
                (JR.send this jm_setCategoryLoader_1 _requestNode)
                (set! _parentCategoryNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_PARENT _categoryData) (JR.send _requestNode jm_getChildNodes_0)))
                (set! _categoryNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME _categoryData) (JR.send _parentCategoryNode jm_getChildNodes_0)))
                (JR.set-field! f_categoryInterface this (JR.send (StoreCategoryFactory.jnew_1 (JR.get-field f_transformInfoInterface this)) jm_getRootInstanceFromNode_1 _categoryNode))
                (JR.set-field! f_categoryInterface this (JR.send (JR.get-field f_categoryLoaderInterface this) jm_get_1 (JR.get-field f_categoryInterface this)))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_categoryInterface this) jm_log_0)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Loaded Parent Category" this "getXmlData()")))
                (set! _childCategoryNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.get-field f_NAME _categoryData) (JR.send _requestNode jm_getChildNodes_0)))
                (if (not (JR.null? _childCategoryNode))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Loading Child Category" this "getXmlData()")))
                    (JR.set-field! f_childCategoryInterface this (JR.send (StoreCategoryFactory.jnew_1 (JR.get-field f_transformInfoInterface this)) jm_getInstance_1 _childCategoryNode))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_childCategoryInterface this) jm_log_0)
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Loaded Child Category" this "getXmlData()"))))
                    (begin
                    (JR.set-field! f_childCategoryInterface this (JR.get-field f_categoryInterface this))))))))))
    (define/public (jm_setCategoryLoader_1 _requestNode)
    (let ([_storeNameNode JR.null][_storeName JR.null][_storeFrontInterface JR.null][_storeCategoryFactory JR.null])
      (let/ec jreturn
        (set! _storeNameNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.send _requestNode jm_getChildNodes_0)))
        (when (not (JR.null? _storeNameNode))
            (begin
            (set! _storeName (DomNodeHelper.jm_getTextNodeValue_1 _storeNameNode))
            (if (not (JR.null? _storeName))
                (begin
                (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 _storeName))
                (JR.set-field! f_transformInfoInterface this (TransformInfoBasic.jnew_3 _storeFrontInterface (JR.get-field f_hashMap this) (JR.get-field f_pageContext this)))
                (when (JR.null? (JR.get-field f_transformInfoInterface this))
                    (begin
                    (raise (JR.newException "Exception" "TransformInfo null"))))
                (set! _storeCategoryFactory (StoreCategoryFactory.jnew_1 (JR.get-field f_transformInfoInterface this)))
                (JR.set-field! f_categoryLoaderInterface this (CategoryLoaderFactory.jm_getInstance_1 _storeCategoryFactory)))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Store Name Error: " _storeName))))))))))
    (define/override (jm_insert_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add item to Category")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Added the following to the Category table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "inserting" this "insert()")))
            (JR.send (JR.get-field f_categoryLoaderInterface this) jm_insert_2 (JR.get-field f_categoryInterface this) (JR.get-field f_childCategoryInterface this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (set! _error "Failed to remove category and show the path of the failed category")
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e2)))
                (jreturn _error)))])
                (set! _error (JR.concat "Failed to remove category: " (JR.str (JR.send (JR.get-field f_childCategoryInterface this) jm_getPath_0))))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
                (jreturn _error))))])
            (set! _success (JR.concat (JR.concat (JR.concat "Successfully Removed " (JR.get-field f_NAME (CategoryData.jm_getInstance_0))) "=") (JR.str (JR.send (JR.get-field f_childCategoryInterface this) jm_getPath_0))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Deleting" this "delete()")))
            (JR.send (JR.get-field f_categoryLoaderInterface this) jm_delete_2 (JR.get-field f_categoryInterface this) (JR.get-field f_childCategoryInterface this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn _success)))))
    (define/public (jm_viewCategory_0)
    (let ([_document JR.null][_xmlString JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to get Category")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "viewCategory()" _e)))
            (jreturn _error)))])
            (set! _document (JR.send (CategoryComponent.jnew_1 (JR.get-field f_childCategoryInterface this)) jm_toXmlDoc_0))
            (set! _xmlString (XmlDocumentHelper.jm_toString_1 _document))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _xmlString this "viewCategory()")))
            (jreturn _xmlString)))))
    (define/public (jm_viewCategories_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view Categories table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "viewCategories()" _e)))
            (jreturn _error)))])
            (set! _success (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "viewCategories()")))
            (jreturn _success)))))
    (define/override (jm_update_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add Item")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "New Item Successfully added")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))))
(define (CategoryRequestHelper.jclassValue) CategoryRequestHelper%)
(JR.registerType "CategoryRequestHelper" CategoryRequestHelper%)

(JR.registerClass! CategoryRequestHelper% ModifyTable% #f)

(define CategoryRequestHelper.jcell_categoryRequest 'jnone)
(define (CategoryRequestHelper.jstatic_categoryRequest)
  (JR.clinitChain ModifyTable%)
  (when (eq? CategoryRequestHelper.jcell_categoryRequest 'jnone) (set! CategoryRequestHelper.jcell_categoryRequest (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "<") jm_append_1 (JR.get-field f_REQUEST (CategoryData.jm_getInstance_0))) jm_append_1 ">") jm_toString_0)))
  CategoryRequestHelper.jcell_categoryRequest)
(define (CategoryRequestHelper.jsetstatic_categoryRequest value)
  (JR.clinitChain ModifyTable%) (set! CategoryRequestHelper.jcell_categoryRequest value))

(define (CategoryRequestHelper.jinit_2 this _hashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "CategoryRequestHelper()" _e)))))])
            (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
            (JR.set-field! f_pageContext this _pageContext)
            (JR.set-field! f_hashMap this _hashMap)
            (JR.send this jm_getXmlData_0)))))
(define (CategoryRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new CategoryRequestHelper% [jclass "CategoryRequestHelper"]))
  (CategoryRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



