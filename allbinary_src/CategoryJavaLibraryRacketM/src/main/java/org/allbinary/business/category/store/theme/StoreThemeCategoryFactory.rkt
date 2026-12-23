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
;; package org.allbinary.business.category.store.theme

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/business/category/CategoryFactoryInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/category/CategoryUtil.rkt" (CategoryUtil.jm_getNameFromNode_1 CategoryUtil.jm_getPathLevel_1)])
(lazy-require ["../../../../../../org/allbinary/business/category/properties/CategoryPropertiesFactory.rkt" (CategoryPropertiesFactory.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/business/category/properties/root/store/theme/RootStoreThemeCategoryPropertiesFactory.rkt" (RootStoreThemeCategoryPropertiesFactory.jnew_1 RootStoreThemeCategoryPropertiesFactory.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StoreThemeCategory.rkt" (StoreThemeCategory.jnew_3 StoreThemeCategory.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/business/category/CategoryFactoryInterface.rkt"))

(define StoreThemeCategoryFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_transformInfoInterface JR.null])
    (define/public (jm_getRootInstance_0)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getRootInstance()" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.jnew_1 (JR.get-field f_transformInfoInterface this)))
            (jreturn (StoreThemeCategory.jnew_3 (JR.get-field f_transformInfoInterface this) _categoryPropertiesFactoryInterface 0))))))
    (define/public (jm_getRootInstance_1 _categoryAbPath)
    (let ([_level JR.null][_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getRootInstance(String)" _e)))
            (jreturn JR.null)))])
            (set! _level (CategoryUtil.jm_getPathLevel_1 _categoryAbPath))
            (set! _categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.jnew_2 (JR.get-field f_transformInfoInterface this) _categoryAbPath))
            (jreturn (StoreThemeCategory.jnew_3 (JR.get-field f_transformInfoInterface this) _categoryPropertiesFactoryInterface _level))))))
    (define/public (jm_getRootInstanceFromNode_1 _node)
    (let ([_categoryPropertiesFactoryInterface JR.null][_categoryPath JR.null][_level JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getRootInstance(node)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.jnew_2 (JR.get-field f_transformInfoInterface this) _node))
            (set! _categoryPath (AbPath.jnew_2 (CategoryUtil.jm_getNameFromNode_1 _node) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (set! _level (CategoryUtil.jm_getPathLevel_1 _categoryPath))
            (jreturn (StoreThemeCategory.jnew_4 (JR.get-field f_transformInfoInterface this) _node _categoryPropertiesFactoryInterface _level))))))
    (define/public (jm_getInstance_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (exact-integer? jp2))
         ((lambda (_categoryPath _level)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(String, int)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _categoryPath))
            (jreturn (StoreThemeCategory.jnew_3 (JR.get-field f_transformInfoInterface this) _categoryPropertiesFactoryInterface _level)))))) jp1 jp2)]
        [(and (JR.namedInstance? jp1 "Node") (exact-integer? jp2))
         ((lambda (_node _level)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(Node, int)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _node))
            (jreturn (StoreThemeCategory.jnew_3 (JR.get-field f_transformInfoInterface this) _categoryPropertiesFactoryInterface _level)))))) jp1 jp2)]
        [else
         ((lambda (_categoryPropertiesHashMap _level)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(HashMap)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _categoryPropertiesHashMap))
            (jreturn (StoreThemeCategory.jnew_3 (JR.get-field f_transformInfoInterface this) _categoryPropertiesFactoryInterface _level)))))) jp1 jp2)]))
    (define/public (jm_getInstance_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "CategoryInterface") (JR.namedInstance? jp2 "CategoryInterface") (or (JR.null? jp3) (string? jp3)))
         ((lambda (_rootCategoryInterface _parentCategoryInterface _categoryPath)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface , String, int)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _categoryPath))
            (jreturn (StoreThemeCategory.jnew_4 (JR.get-field f_transformInfoInterface this) _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)))))) jp1 jp2 jp3)]
        [(and (JR.namedInstance? jp1 "CategoryInterface") (JR.namedInstance? jp2 "CategoryInterface") (JR.namedInstance? jp3 "Node"))
         ((lambda (_rootCategoryInterface _parentCategoryInterface _node)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface, Node, int)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _node))
            (jreturn (StoreThemeCategory.jnew_4 (JR.get-field f_transformInfoInterface this) _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)))))) jp1 jp2 jp3)]
        [else
         ((lambda (_rootCategoryInterface _parentCategoryInterface _categoryPropertiesHashMap)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface, HashMap)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _categoryPropertiesHashMap))
            (jreturn (StoreThemeCategory.jnew_4 (JR.get-field f_transformInfoInterface this) _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)))))) jp1 jp2 jp3)]))))
(define (StoreThemeCategoryFactory.jclassValue) StoreThemeCategoryFactory%)
(JR.registerType "StoreThemeCategoryFactory" StoreThemeCategoryFactory%)

(define (StoreThemeCategoryFactory.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")))
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface))))
(define (StoreThemeCategoryFactory.jnew_1 _transformInfoInterface)
  (define this (new StoreThemeCategoryFactory% [jclass "StoreThemeCategoryFactory"]))
  (StoreThemeCategoryFactory.jinit_1 this _transformInfoInterface)
  this)



