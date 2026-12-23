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
;; package org.allbinary.data.tree.category

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./CategoryModifierTree.rkt"
  "./CategoryLoaderInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/category/properties/CategoryProperties.rkt" (CategoryProperties.jnew_1)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryModifierTree.rkt"))
(provide (all-from-out "./CategoryLoaderInterface.rkt"))

(define CategoryLoader%
  (class CategoryModifierTree%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.category.CategoryLoader")
    (define/public (jm_getDoc_1 _categoryInterface)
    (let ([_rootAbFile JR.null][_fileAbPath JR.null][_cryptFileReader JR.null][_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 "Could Not Log Category" this "getDoc" _e)))])
                    (JR.send _categoryInterface jm_log_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "getDoc" _e)))
            (jreturn JR.null)))])
            (if (not (JR.null? (JR.send (JR.send _categoryInterface jm_getProperties_0) jm_getPath_1 (JR.send _categoryInterface jm_getHierarchy_0))))
                (begin
                (when (= (JR.send (JR.send _categoryInterface jm_getHierarchy_0) jm_getLevel_0) 1)
                    (begin
                    (set! _rootAbFile (AbFile.jm_createAbFileFromAbPath_1 (JR.send _categoryInterface jm_getRootFilePath_0)))
                    (when (not (JR.send _rootAbFile jm_isDirectory_0))
                        (begin
                        (JR.send _rootAbFile jm_mkdirs_0)
                        (when (not (JR.send _rootAbFile jm_isDirectory_0))
                            (begin
                            (raise (JR.newException "Exception" "Could Not Create Directory"))))
                        (JR.send this jm_save_1 _categoryInterface)))))
                (set! _fileAbPath (JR.send _categoryInterface jm_getFilePath_0))
                (set! _cryptFileReader (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (CategoryData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (CategoryData.jm_getInstance_0))))
                (set! _document (DomDocumentHelper.jm_create_1 (JR.send _cryptFileReader jm_get_1 _fileAbPath)))
                (jreturn _document))
                (begin
                (raise (JR.newException "Exception" "Null Category"))))))))
    (define/public (jm_get_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "CategoryInterface"))
         ((lambda (_categoryInterface)
    (let ([_document JR.null][_categoryNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (set! _document (JR.send this jm_getDoc_1 _categoryInterface))
            (set! _categoryNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) (JR.send _document jm_getChildNodes_0)))
            (jreturn (JR.send this jm_addProperties_2 _categoryInterface (JR.send _categoryNode jm_getChildNodes_0))))))) jp1)]
        [else
         ((lambda (_document)
    (let ([_categoryNode JR.null][_loadedCategoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (set! _categoryNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) (JR.send _document jm_getChildNodes_0)))
            (set! _loadedCategoryInterface (JR.send (JR.get-field f_categoryFactoryInterface this) jm_getRootInstanceFromNode_1 _categoryNode))
            (jreturn (JR.send this jm_addProperties_2 _loadedCategoryInterface (JR.send _categoryNode jm_getChildNodes_0))))))) jp1)]))
    (define/public (jm_getAll_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "CategoryInterface"))
         ((lambda (_categoryInterface)
    (let ([_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (set! _document (JR.send this jm_getDoc_1 _categoryInterface))
            (jreturn (JR.send this jm_getAll_1 _document)))))) jp1)]
        [else
         ((lambda (_document)
    (let ([_categoryNode JR.null][_loadedCategoryInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (set! _categoryNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) (JR.send _document jm_getChildNodes_0)))
            (set! _loadedCategoryInterface (JR.send (JR.get-field f_categoryFactoryInterface this) jm_getRootInstanceFromNode_1 _categoryNode))
            (jreturn (JR.send this jm_addProperties_2 _loadedCategoryInterface (JR.send _categoryNode jm_getChildNodes_0))))))) jp1)]))
    (define/public (jm_getAll_2 _parentCategoryInterface _categoryNodeList)
    (let ([_categoryNode JR.null][_categoryInterface JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (when (not (JR.null? _categoryNodeList))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.send _categoryNodeList jm_getLength_0))
                        (let/ec jcontinue
                    (set! _categoryNode (JR.send _categoryNodeList jm_item_1 _index))
                    (when (and (not (JR.null? _categoryNode)) (= (JR.send (JR.send _categoryNode jm_getNodeName_0) jm_compareTo_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0))) 0))
                        (begin
                        (set! _categoryInterface (JR.send (JR.get-field f_categoryFactoryInterface this) jm_getInstance_3 (JR.send (JR.send _parentCategoryInterface jm_getHierarchy_0) jm_getRoot_0) _parentCategoryInterface _categoryNode))
                        (JR.send _parentCategoryInterface jm_addChild_1 _categoryInterface))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (jreturn _parentCategoryInterface)))))
    (define/public (jm_addProperties_2 _loadedCategoryInterface _categoryNodeList)
    (let ([_categoryNode JR.null][_categoryPropertiesInterface JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (when (not (JR.null? _categoryNodeList))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.send _categoryNodeList jm_getLength_0))
                        (let/ec jcontinue
                    (set! _categoryNode (JR.send _categoryNodeList jm_item_1 _index))
                    (when (and (not (JR.null? _categoryNode)) (= (JR.send (JR.send _categoryNode jm_getNodeName_0) jm_compareTo_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0))) 0))
                        (begin
                        (set! _categoryPropertiesInterface (CategoryProperties.jnew_1 _categoryNode))
                        (JR.send _loadedCategoryInterface jm_addChildProperty_1 _categoryPropertiesInterface))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (jreturn _loadedCategoryInterface)))))))
(define (CategoryLoader.jclassValue) CategoryLoader%)
(JR.registerType "CategoryLoader" CategoryLoader%)

(JR.registerClass! CategoryLoader% CategoryModifierTree% #f)

(define (CategoryLoader.jinit_1 this _categoryFactoryInterface)
  (CategoryModifierTree.jinit_1 this _categoryFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)"))))))
(define (CategoryLoader.jnew_1 _categoryFactoryInterface)
  (JR.clinitChain CategoryModifierTree%)
  (define this (new CategoryLoader% [jclass "CategoryLoader"]))
  (CategoryLoader.jinit_1 this _categoryFactoryInterface)
  this)



