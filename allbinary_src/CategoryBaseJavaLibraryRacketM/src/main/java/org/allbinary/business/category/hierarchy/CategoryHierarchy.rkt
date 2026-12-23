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
;; package org.allbinary.business.category.hierarchy

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./CategoryHierarchyInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryHierarchyInterface.rkt"))

(define CategoryHierarchy%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.hierarchy.CategoryHierarchy")
    (field [f_rootCategoryInterface JR.null])
    (field [f_parentCategoryInterface JR.null])
    (field [f_level 0])
    (define/public (jm_getLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_level this)))))
    (define/public (jm_getLevelString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.get-field f_level this))))))
    (define/public (jm_setLevel_1 _level)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_level this _level))))
    (define/public (jm_setParent_1 _categoryInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_parentCategoryInterface this _categoryInterface))))
    (define/public (jm_setRoot_1 _categoryInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rootCategoryInterface this _categoryInterface))))
    (define/public (jm_getRoot_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rootCategoryInterface this)))))
    (define/public (jm_getParent_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_parentCategoryInterface this)))))))
(define (CategoryHierarchy.jclassValue) CategoryHierarchy%)
(JR.registerType "CategoryHierarchy" CategoryHierarchy%)

(define (CategoryHierarchy.jinit_2 this _rootCategoryInterface _parentCategoryInterface)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_level this 0)
        (JR.send this jm_setRoot_1 _rootCategoryInterface)
        (JR.send this jm_setParent_1 _parentCategoryInterface))))
(define (CategoryHierarchy.jnew_2 _rootCategoryInterface _parentCategoryInterface)
  (define this (new CategoryHierarchy% [jclass "CategoryHierarchy"]))
  (CategoryHierarchy.jinit_2 this _rootCategoryInterface _parentCategoryInterface)
  this)

(define (CategoryHierarchy.jinit_3 this jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "CategoryInterface") (JR.namedInstance? jp2 "CategoryInterface") (exact-integer? jp3))
         ((lambda (_rootCategoryInterface _parentCategoryInterface _level)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_level this _level)
        (JR.send this jm_setRoot_1 _rootCategoryInterface)
        (JR.send this jm_setParent_1 _parentCategoryInterface)))) jp1 jp2 jp3)]
        [else
         ((lambda (_rootCategoryInterface _parentCategoryInterface _categoryPropertiesHashMap)
    
    
    
    (let ([_levelString JR.null])
      (let/ec jreturn
        (set! _levelString (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 (JR.send _categoryPropertiesHashMap jm_get_1 (JR.get-field f_LEVEL (CategoryData.jm_getInstance_0)))))
        (JR.set-field! f_level this (JR.valueCall (Integer.jm_valueOf_1 _levelString) 'jm_intValue_0))
        (JR.send this jm_setRoot_1 _rootCategoryInterface)
        (JR.send this jm_setParent_1 _parentCategoryInterface)))) jp1 jp2 jp3)]))

(define (CategoryHierarchy.jnew_3 jp1 jp2 jp3)
  (define this (new CategoryHierarchy% [jclass "CategoryHierarchy"]))
  (CategoryHierarchy.jinit_3 this jp1 jp2 jp3)
  this)



