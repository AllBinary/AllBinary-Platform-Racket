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
;; package org.allbinary.business.category.properties

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/lang/Boolean.rkt"
  "./CategoryPropertiesInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/category/CategoryUtil.rkt" (CategoryUtil.jm_getNameFromNode_1)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/sql/AbSqlData.rkt" (AbSqlData.jstatic_MAXSTRING)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryPropertiesInterface.rkt"))

(define CategoryProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.CategoryProperties")
    (field [f_logUtil JR.null])
    (field [f_category JR.null])
    (define/public (jm_isRealRoot_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_isRoot_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getValue_0)))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_category this)))))
    (define/public (jm_getPath_1 _categoryHierarchyInterface)
    (let ([_abPathData JR.null][_pathStringBuffer JR.null][_list JR.null][_nextParentCategoryInterface JR.null][_depthIndex JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _abPathData (AbPathData.jm_getInstance_0))
        (set! _pathStringBuffer (StringMaker.jnew_0))
        (set! _list (BasicArrayListD.jnew_0))
        (set! _nextParentCategoryInterface (JR.send _categoryHierarchyInterface jm_getParent_0))
        (when (not (eq? this (JR.send _nextParentCategoryInterface jm_getProperties_0)))
            (begin
            (set! _depthIndex 0)
            (let/ec jbreak (let jloop () (when (not (JR.null? _nextParentCategoryInterface))
                    (let/ec jcontinue
                (when (JR.send (JR.send _nextParentCategoryInterface jm_getProperties_0) jm_isRealRoot_0)
                    (begin
                    (jbreak (void))))
                (if (JR.send (JR.send _nextParentCategoryInterface jm_getProperties_0) jm_isRoot_0)
                    (begin
                    (JR.send _list jm_addAt_2 0 (JR.toString (JR.send _nextParentCategoryInterface jm_getPath_0))))
                    (begin
                    (JR.send _pathStringBuffer jm_delete_2 0 (JR.valueCall _pathStringBuffer 'jm_length_0))
                    (JR.send _list jm_addAt_2 0 (JR.send (JR.send (JR.send _pathStringBuffer jm_append_1 (JR.get-field f_SEPARATOR _abPathData)) jm_append_1 (JR.send (JR.send _nextParentCategoryInterface jm_getProperties_0) jm_getValue_0)) jm_toString_0))))
                (when (eq? _nextParentCategoryInterface (JR.send (JR.send _nextParentCategoryInterface jm_getHierarchy_0) jm_getParent_0))
                    (begin
                    (jbreak (void))))
                (set! _nextParentCategoryInterface (JR.send (JR.send _nextParentCategoryInterface jm_getHierarchy_0) jm_getParent_0))
                (set! _depthIndex (JR.i32 (+ _depthIndex 1)))
                (when (> _depthIndex (CategoryProperties.jstatic_MAXDEPTH))
                    (begin
                    (raise (JR.newException "Exception" "Probably Major Error"))))) (jloop))))))
        (JR.send _pathStringBuffer jm_delete_2 0 (JR.valueCall _pathStringBuffer 'jm_length_0))
        (JR.send (JR.send _pathStringBuffer jm_append_1 (JR.get-field f_SEPARATOR _abPathData)) jm_append_1 (JR.send this jm_getValue_0))
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _pathStringBuffer jm_append_1 (JR.send _list jm_get_1 _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _pathStringBuffer jm_append_1 (JR.get-field f_SEPARATOR _abPathData))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "path = " (JR.send _pathStringBuffer jm_toString_0)) this "getPath")))
        (jreturn (AbPath.jnew_2 (JR.send _pathStringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_getFileName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.concat (JR.str (JR.send this jm_getValue_0)) (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0))) (JR.get-field f_UNCRYPTED_EXTENSION (CategoryData.jm_getInstance_0)))))))
    (define/public (jm_getWebAppPath_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "Not Root")))))
    (define/public (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_category this _value))))
    (define/public (jm_isValid_0)
    (let ([_returnBoolean JR.null])
      (let/ec jreturn
        (set! _returnBoolean #f)
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.get-field f_category this) 1 (AbSqlData.jstatic_MAXSTRING))
            (begin
            (set! _returnBoolean #t)))
        (jreturn _returnBoolean))))
    (define/public (jm_toHashMap_0)
    (let ([_categoryHashMap JR.null])
      (let/ec jreturn
        (set! _categoryHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _categoryHashMap jm_put_2 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) (JR.get-field f_category this))
        (jreturn _categoryHashMap))))
    (define/public (jm_toVector_0)
    (let ([_categoryVector JR.null])
      (let/ec jreturn
        (set! _categoryVector (BasicArrayListD.jnew_0))
        (JR.send _categoryVector jm_add_1 (JR.get-field f_category this))
        (jreturn _categoryVector))))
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
        (jreturn JR.null))))))
(define (CategoryProperties.jclassValue) CategoryProperties%)
(JR.registerType "CategoryProperties" CategoryProperties%)

(define CategoryProperties.jcell_MAXDEPTH 'jnone)
(define (CategoryProperties.jstatic_MAXDEPTH)
  (when (eq? CategoryProperties.jcell_MAXDEPTH 'jnone) (set! CategoryProperties.jcell_MAXDEPTH 100))
  CategoryProperties.jcell_MAXDEPTH)
(define (CategoryProperties.jsetstatic_MAXDEPTH value) (set! CategoryProperties.jcell_MAXDEPTH value))

(define (CategoryProperties.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_category this _name)))) jp1)]
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_category this (CategoryUtil.jm_getNameFromNode_1 _node))))) jp1)]
        [else
         ((lambda (_categoryPropertiesHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_category this (JR.copyString (JR.send _categoryPropertiesHashMap jm_get_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)))))))) jp1)]))

(define (CategoryProperties.jnew_1 jp1)
  (define this (new CategoryProperties% [jclass "CategoryProperties"]))
  (CategoryProperties.jinit_1 this jp1)
  this)



