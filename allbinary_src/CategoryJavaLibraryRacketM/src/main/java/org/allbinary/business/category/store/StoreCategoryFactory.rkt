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
;; package org.allbinary.business.category.store

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/business/category/CategoryAbstractFactory.rkt"
  "../../../../../org/allbinary/business/category/CategoryFactoryInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/category/Category.rkt" (Category.jnew_1 Category.jnew_2)])
(lazy-require ["../../../../../org/allbinary/business/category/CategoryUtil.rkt" (CategoryUtil.jm_getNameFromNode_1 CategoryUtil.jm_getPathLevel_1)])
(lazy-require ["../../../../../org/allbinary/business/category/properties/root/store/RootStoreCategoryPropertiesFactory.rkt" (RootStoreCategoryPropertiesFactory.jnew_1 RootStoreCategoryPropertiesFactory.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/business/category/CategoryAbstractFactory.rkt"))
(provide (all-from-out "../../../../../org/allbinary/business/category/CategoryFactoryInterface.rkt"))

(define StoreCategoryFactory%
  (class CategoryAbstractFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.StoreCategoryFactory")
    (field [f_transformInfoInterface JR.null])
    (define/override (jm_getRootInstance_0)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(String, int)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory.jnew_1 (JR.get-field f_transformInfoInterface this)))
            (jreturn (Category.jnew_1 _categoryPropertiesFactoryInterface))))))
    (define/override (jm_getRootInstance_1 _categoryPath)
    (let ([_level JR.null][_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(String, int)" _e)))
            (jreturn JR.null)))])
            (set! _level (CategoryUtil.jm_getPathLevel_1 _categoryPath))
            (set! _categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory.jnew_2 (JR.get-field f_transformInfoInterface this) _categoryPath))
            (jreturn (Category.jnew_2 _categoryPropertiesFactoryInterface _level))))))
    (define/override (jm_getRootInstanceFromNode_1 _node)
    (let ([_categoryPropertiesFactoryInterface JR.null][_categoryPath JR.null][_level JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(String, int)" _e)))
            (jreturn JR.null)))])
            (set! _categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory.jnew_2 (JR.get-field f_transformInfoInterface this) _node))
            (set! _categoryPath (AbPath.jnew_2 (CategoryUtil.jm_getNameFromNode_1 _node) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (set! _level (CategoryUtil.jm_getPathLevel_1 _categoryPath))
            (jreturn (Category.jnew_2 _categoryPropertiesFactoryInterface _level))))))))
(define (StoreCategoryFactory.jclassValue) StoreCategoryFactory%)
(JR.registerType "StoreCategoryFactory" StoreCategoryFactory%)

(JR.registerClass! StoreCategoryFactory% CategoryAbstractFactory% #f)

(define (StoreCategoryFactory.jinit_1 this _transformInfoInterface)
  (CategoryAbstractFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")))
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface))))
(define (StoreCategoryFactory.jnew_1 _transformInfoInterface)
  (JR.clinitChain CategoryAbstractFactory%)
  (define this (new StoreCategoryFactory% [jclass "StoreCategoryFactory"]))
  (StoreCategoryFactory.jinit_1 this _transformInfoInterface)
  this)



