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
;; package org.allbinary.business.category

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "./CategoryFactoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/business/category/properties/CategoryPropertiesFactory.rkt" (CategoryPropertiesFactory.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./Category.rkt" (Category.jnew_1 Category.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryFactoryInterface.rkt"))

(define CategoryAbstractFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.CategoryAbstractFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getRootInstance_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getRootInstance_1 _categoryAbPath)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getRootInstanceFromNode_1 _node)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getInstance_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_categoryName)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(String, int)" _e)))
            (jreturn JR.null)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getInstance(String)")))
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _categoryName))
            (jreturn (Category.jnew_1 _categoryPropertiesFactoryInterface)))))) jp1)]
        [else
         ((lambda (_node)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(Node, int)" _e)))
            (jreturn JR.null)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getInstance(Node)")))
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _node))
            (jreturn (Category.jnew_1 _categoryPropertiesFactoryInterface)))))) jp1)]))
    (define/public (jm_getInstance_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "CategoryInterface") (JR.namedInstance? jp2 "CategoryInterface") (or (JR.null? jp3) (string? jp3)))
         ((lambda (_rootCategoryInterface _parentCategoryInterface _categoryName)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface , String, int)" _e)))
            (jreturn JR.null)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface, String)")))
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _categoryName))
            (jreturn (Category.jnew_3 _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)))))) jp1 jp2 jp3)]
        [(and (JR.namedInstance? jp1 "CategoryInterface") (JR.namedInstance? jp2 "CategoryInterface") (JR.namedInstance? jp3 "Node"))
         ((lambda (_rootCategoryInterface _parentCategoryInterface _node)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface, Node, int)" _e)))
            (jreturn JR.null)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface, Node)")))
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _node))
            (jreturn (Category.jnew_3 _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)))))) jp1 jp2 jp3)]
        [else
         ((lambda (_rootCategoryInterface _parentCategoryInterface _categoryPropertiesHashMap)
    (let ([_categoryPropertiesFactoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface, HashMap)" _e)))
            (jreturn JR.null)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getInstance(CategoryInterface, CategoryInterface, HashMap)")))
            (set! _categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 _categoryPropertiesHashMap))
            (jreturn (Category.jnew_3 _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)))))) jp1 jp2 jp3)]))))
(define (CategoryAbstractFactory.jclassValue) CategoryAbstractFactory%)
(JR.registerType "CategoryAbstractFactory" CategoryAbstractFactory%)

(define (CategoryAbstractFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (CategoryAbstractFactory.jnew_0)
  (define this (new CategoryAbstractFactory% [jclass "CategoryAbstractFactory"]))
  (CategoryAbstractFactory.jinit_0 this)
  this)



