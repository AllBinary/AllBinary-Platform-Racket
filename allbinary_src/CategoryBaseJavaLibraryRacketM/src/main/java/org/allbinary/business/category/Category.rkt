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
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Boolean.rkt"
  "./CategoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/category/hierarchy/CategoryHierarchy.rkt" (CategoryHierarchy.jnew_3 CategoryHierarchy.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryInterface.rkt"))

(define Category%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.Category")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_categoryHierarchyInterface JR.null])
    (field [f_categoryPropertiesInterface JR.null])
    (field [f_childCategoryVector JR.null])
    (field [f_typeVector JR.null])
    (field [f_PROPERTIES JR.null])
    (field [f_CATEGORY JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_getKey_0)))))
    (define/public (jm_getRootFilePath_0)
    (let ([_rootAbPath JR.null][_categoryInterface JR.null][_rootCategoryPropertiesInterface JR.null])
      (let/ec jreturn
        (set! _rootAbPath (AbPath.jnew_2 (Category.jstatic_NOT_ROOT) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _categoryInterface (JR.send (JR.get-field f_categoryHierarchyInterface this) jm_getRoot_0))
        (when (JR.send (JR.send _categoryInterface jm_getProperties_0) jm_isRoot_0)
            (begin
            (set! _rootCategoryPropertiesInterface (JR.send _categoryInterface jm_getProperties_0))
            (set! _rootAbPath (JR.send _rootCategoryPropertiesInterface jm_getRootFilePath_0))))
        (jreturn _rootAbPath))))
    (define/public (jm_getFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.concat (JR.send (JR.send this jm_getRootFilePath_0) jm_toString_0) (JR.toString (JR.send (JR.send this jm_getProperties_0) jm_getPath_1 (JR.send this jm_getHierarchy_0)))) (JR.send (JR.send this jm_getProperties_0) jm_getFileName_0))))))
    (define/public (jm_getWebAppPath_0)
    (let ([_categoryInterface JR.null])
      (let/ec jreturn
        (set! _categoryInterface (JR.send (JR.get-field f_categoryHierarchyInterface this) jm_getRoot_0))
        (jreturn (JR.send (JR.send _categoryInterface jm_getProperties_0) jm_getWebAppPath_0)))))
    (define/public (jm_getPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_getPath_1 (JR.get-field f_categoryHierarchyInterface this))))))
    (define/public (jm_addChildProperty_1 _categoryPropertiesInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_typeVector this) jm_add_1 (JR.get-field f_PROPERTIES this))
        (jreturn (JR.send (JR.get-field f_childCategoryVector this) jm_add_1 _categoryPropertiesInterface)))))
    (define/public (jm_addChild_1 _categoryInterface)
    (let ([_childCategoryHierarchyInterface JR.null])
      (let/ec jreturn
        (JR.send this jm_removeDuplicateChild_1 _categoryInterface)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "adding" this "addChild")))
        (set! _childCategoryHierarchyInterface (JR.send _categoryInterface jm_getHierarchy_0))
        (JR.send _childCategoryHierarchyInterface jm_setParent_1 this)
        (JR.send _childCategoryHierarchyInterface jm_setRoot_1 (JR.send (JR.send this jm_getHierarchy_0) jm_getRoot_0))
        (JR.send _categoryInterface jm_setHierarchy_1 _childCategoryHierarchyInterface)
        (JR.send (JR.get-field f_typeVector this) jm_add_1 (JR.get-field f_CATEGORY this))
        (jreturn (JR.send (JR.get-field f_childCategoryVector this) jm_add_1 _categoryInterface)))))
    (define/public (jm_getChildNodes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_childCategoryVector this)))))
    (define/public (jm_removeChild_1 _categoryInterface)
    (let ([_removalVector JR.null][_bool_return JR.null][_size JR.null][_anyType JR.null][_currentCategoryInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _removalVector (BasicArrayListD.jnew_0))
        (set! _bool_return #f)
        (set! _size (JR.send (JR.get-field f_childCategoryVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (eq? (JR.get-field f_CATEGORY this) (JR.send (JR.get-field f_typeVector this) jm_get_1 _index))
                (begin
                (set! _anyType (JR.send (JR.get-field f_childCategoryVector this) jm_get_1 _index))
                (set! _currentCategoryInterface _anyType)
                (when (eq? (JR.send (JR.send (JR.send _currentCategoryInterface jm_getProperties_0) jm_getValue_0) jm_compareTo_1 (JR.send (JR.send _categoryInterface jm_getProperties_0) jm_getValue_0)) 0)
                    (begin
                    (JR.send _removalVector jm_add_1 _currentCategoryInterface)
                    (set! _bool_return #t))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_removal_1 _removalVector)
        (jreturn _bool_return))))
    (define/public (jm_removal_1 _removalVector)
    (let ([_removalSize JR.null][_anyType JR.null][_objectIndex JR.null][_index JR.null])
      (let/ec jreturn
        (set! _removalSize (JR.send _removalVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _removalSize)
                (let/ec jcontinue
            (set! _anyType (JR.send _removalVector jm_get_1 _index))
            (set! _objectIndex (JR.send (JR.get-field f_childCategoryVector this) jm_indexOf_1 _anyType))
            (JR.send (JR.get-field f_typeVector this) jm_remove_1 _objectIndex)
            (JR.send (JR.get-field f_childCategoryVector this) jm_remove_1 _objectIndex))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_removeDuplicateChild_1 _categoryInterface)
    (let ([_removalVector JR.null][_bool_return JR.null][_size JR.null][_anyType JR.null][_existingCategoryInterface JR.null][_categoryPropertiesInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _removalVector (BasicArrayListD.jnew_0))
        (set! _bool_return #f)
        (set! _size (JR.send (JR.get-field f_childCategoryVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (JR.send (JR.get-field f_childCategoryVector this) jm_get_1 _index))
            (if (eq? (JR.get-field f_PROPERTIES this) (JR.send (JR.get-field f_typeVector this) jm_get_1 _index))
                (begin
                (set! _categoryPropertiesInterface _anyType)
                (when (eq? (JR.send (JR.send (JR.send _categoryInterface jm_getProperties_0) jm_getValue_0) jm_compareTo_1 (JR.send _categoryPropertiesInterface jm_getValue_0)) 0)
                    (begin
                    (JR.send _removalVector jm_add_1 _categoryPropertiesInterface)
                    (set! _bool_return #t)
                    (jbreak (void)))))
                (when (eq? (JR.get-field f_CATEGORY this) (JR.send (JR.get-field f_typeVector this) jm_get_1 _index))
                (begin
                (set! _existingCategoryInterface _anyType)
                (set! _categoryPropertiesInterface (JR.send _existingCategoryInterface jm_getProperties_0))
                (when (eq? (JR.send (JR.send (JR.send _categoryInterface jm_getProperties_0) jm_getValue_0) jm_compareTo_1 (JR.send _categoryPropertiesInterface jm_getValue_0)) 0)
                    (begin
                    (JR.send _removalVector jm_add_1 _existingCategoryInterface)
                    (set! _bool_return #t)
                    (jbreak (void))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_removal_1 _removalVector)
        (jreturn _bool_return))))
    (define/public (jm_isLeaf_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_childCategoryVector this))
            (begin
            (raise (JR.newException "Exception" "Category Error"))))
        (if (= (JR.send (JR.get-field f_childCategoryVector this) jm_size_0) 0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_getProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_categoryPropertiesInterface this)))))
    (define/public (jm_setProperties_1 _categoryPropertiesInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this _categoryPropertiesInterface))))
    (define/public (jm_getHierarchy_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_categoryHierarchyInterface this)))))
    (define/public (jm_setHierarchy_1 _categoryHierarchyInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryHierarchyInterface this _categoryHierarchyInterface))))
    (define/public (jm_isValid_0)
    (let ([_size JR.null][_anyType JR.null][_categoryInterface JR.null][_categoryPropertiesInterface JR.null][_index JR.null])
      (let/ec jreturn
        (when (not (JR.valueCall (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_isValid_0) 'jm_booleanValue_0))
            (begin
            (jreturn #f)))
        (set! _size (JR.send (JR.get-field f_childCategoryVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (JR.send (JR.get-field f_childCategoryVector this) jm_get_1 _index))
            (if (eq? (JR.get-field f_PROPERTIES this) (JR.send (JR.get-field f_typeVector this) jm_get_1 _index))
                (begin
                (set! _categoryPropertiesInterface _anyType)
                (when (not (JR.valueCall (JR.send _categoryPropertiesInterface jm_isValid_0) 'jm_booleanValue_0))
                    (begin
                    (jreturn #f))))
                (when (eq? (JR.get-field f_CATEGORY this) (JR.send (JR.get-field f_typeVector this) jm_get_1 _index))
                (begin
                (set! _categoryInterface _anyType)
                (when (not (JR.valueCall (JR.send _categoryInterface jm_isValid_0) 'jm_booleanValue_0))
                    (begin
                    (jreturn #f)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toHashMap_0)
    (let ([_categoryHashMap JR.null])
      (let/ec jreturn
        (set! _categoryHashMap (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_toHashMap_0))
        (jreturn _categoryHashMap))))
    (define/public (jm_toVector_0)
    (let ([_categoryVector JR.null])
      (let/ec jreturn
        (set! _categoryVector (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_toVector_0))
        (JR.send _categoryVector jm_add_1 (JR.get-field f_childCategoryVector this))
        (jreturn _categoryVector))))
    (define/public (jm_log_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Category Name: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_getValue_0))
            (JR.send _stringBuffer jm_append_1 "\nPath = ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getPath_0) jm_toString_0))
            (JR.send _stringBuffer jm_append_1 "\nFile Path: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getFilePath_0) jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "log()"))))))))
(define (Category.jclassValue) Category%)
(JR.registerType "Category" Category%)

(define Category.jcell_NOT_ROOT 'jnone)
(define (Category.jstatic_NOT_ROOT)
  (when (eq? Category.jcell_NOT_ROOT 'jnone) (set! Category.jcell_NOT_ROOT "This is not the root so it has no file path."))
  Category.jcell_NOT_ROOT)
(define (Category.jsetstatic_NOT_ROOT value) (set! Category.jcell_NOT_ROOT value))

(define (Category.jinit_1 this _categoryPropertiesFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (set-field! f_childCategoryVector this (BasicArrayListD.jnew_0))
    (set-field! f_typeVector this (BasicArrayListD.jnew_0))
    (set-field! f_PROPERTIES this 1)
    (set-field! f_CATEGORY this 0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this "Category(CategoryPropertiesFactoryInterface)")))
        (JR.set-field! f_categoryPropertiesInterface this (JR.send _categoryPropertiesFactoryInterface jm_getInstance_0))
        (JR.set-field! f_categoryHierarchyInterface this (CategoryHierarchy.jnew_2 this this))
        (JR.send this jm_log_0))))
(define (Category.jnew_1 _categoryPropertiesFactoryInterface)
  (define this (new Category% [jclass "Category"]))
  (Category.jinit_1 this _categoryPropertiesFactoryInterface)
  this)

(define (Category.jinit_2 this _categoryPropertiesFactoryInterface _level)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (set-field! f_childCategoryVector this (BasicArrayListD.jnew_0))
    (set-field! f_typeVector this (BasicArrayListD.jnew_0))
    (set-field! f_PROPERTIES this 1)
    (set-field! f_CATEGORY this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (JR.send _categoryPropertiesFactoryInterface jm_getInstance_0))
        (JR.set-field! f_categoryHierarchyInterface this (CategoryHierarchy.jnew_3 this this _level))
        (JR.send this jm_log_0))))
(define (Category.jnew_2 _categoryPropertiesFactoryInterface _level)
  (define this (new Category% [jclass "Category"]))
  (Category.jinit_2 this _categoryPropertiesFactoryInterface _level)
  this)

(define (Category.jinit_3 this _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (set-field! f_childCategoryVector this (BasicArrayListD.jnew_0))
    (set-field! f_typeVector this (BasicArrayListD.jnew_0))
    (set-field! f_PROPERTIES this 1)
    (set-field! f_CATEGORY this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (JR.send _categoryPropertiesFactoryInterface jm_getInstance_0))
        (JR.set-field! f_categoryHierarchyInterface this (CategoryHierarchy.jnew_2 _rootCategoryInterface _parentCategoryInterface))
        (JR.send this jm_log_0))))
(define (Category.jnew_3 _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
  (define this (new Category% [jclass "Category"]))
  (Category.jinit_3 this _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
  this)



