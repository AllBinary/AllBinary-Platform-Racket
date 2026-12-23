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
  "../../../../../../org/allbinary/business/category/Category.rkt"
  "../../../../../../java/lang/Boolean.rkt"
  "./StoreThemeCategoryInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/theme/ThemeData.rkt" (ThemeData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/theme/ThemeValidation.rkt" (ThemeValidation.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/theme/ThemesData.rkt" (ThemesData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/business/category/Category.rkt"))
(provide (all-from-out "./StoreThemeCategoryInterface.rkt"))

(define StoreThemeCategory%
  (class Category%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.StoreThemeCategory")
    (field [f_transformInfoInterface JR.null])
    (field [f_themeVector JR.null])
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformInfoInterface this)))))
    (define/public (jm_addThemes_1 _node)
    (let ([_themesNode JR.null][_nodeList JR.null][_themeNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _themesNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (ThemesData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (set! _nodeList (JR.send _themesNode jm_getChildNodes_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _themeNode (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send (JR.send _themeNode jm_getNodeName_0) jm_compareTo_1 (JR.get-field f_NAME (ThemeData.jm_getInstance_0))) 0)
                (begin
                (JR.send (JR.get-field f_themeVector this) jm_add_1 (ThemeValidation.jnew_2 this _themeNode)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_addTheme_1 _themeValidation)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_themeVector this) jm_add_1 _themeValidation))))
    (define/public (jm_getThemes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_themeVector this)))))
    (define/override (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (when (not (JR.valueCall (super jm_isValid_0) 'jm_booleanValue_0))
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/override (jm_toHashMap_0)
    (let ([_categoryHashMap JR.null])
      (let/ec jreturn
        (set! _categoryHashMap (super jm_toHashMap_0))
        (JR.send _categoryHashMap jm_put_2 (JR.get-field f_NAME (ThemesData.jm_getInstance_0)) (JR.get-field f_themeVector this))
        (jreturn _categoryHashMap))))
    (define/override (jm_toVector_0)
    (let ([_categoryVector JR.null])
      (let/ec jreturn
        (set! _categoryVector (super jm_toVector_0))
        (jreturn _categoryVector))))))
(define (StoreThemeCategory.jclassValue) StoreThemeCategory%)
(JR.registerType "StoreThemeCategory" StoreThemeCategory%)

(JR.registerClass! StoreThemeCategory% Category% #f)

(define (StoreThemeCategory.jinit_3 this _transformInfoInterface _categoryPropertiesFactoryInterface _level)
  (Category.jinit_2 this _categoryPropertiesFactoryInterface _level)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_themeVector this (BasicArrayListD.jnew_0)))))
(define (StoreThemeCategory.jnew_3 _transformInfoInterface _categoryPropertiesFactoryInterface _level)
  (JR.clinitChain Category%)
  (define this (new StoreThemeCategory% [jclass "StoreThemeCategory"]))
  (StoreThemeCategory.jinit_3 this _transformInfoInterface _categoryPropertiesFactoryInterface _level)
  this)

(define (StoreThemeCategory.jinit_4 this jp1 jp2 jp3 jp4)
      (cond
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "Node") (JR.namedInstance? jp3 "CategoryPropertiesFactoryInterface") (exact-integer? jp4))
         ((lambda (_transformInfoInterface _node _categoryPropertiesFactoryInterface _level)
  (Category.jinit_2 this _categoryPropertiesFactoryInterface _level)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_themeVector this (BasicArrayListD.jnew_0))
        (JR.send this jm_addThemes_1 _node)))) jp1 jp2 jp3 jp4)]
        [else
         ((lambda (_transformInfoInterface _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
  (Category.jinit_3 this _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_themeVector this (BasicArrayListD.jnew_0))))) jp1 jp2 jp3 jp4)]))

(define (StoreThemeCategory.jnew_4 jp1 jp2 jp3 jp4)
  (JR.clinitChain Category%)
  (define this (new StoreThemeCategory% [jclass "StoreThemeCategory"]))
  (StoreThemeCategory.jinit_4 this jp1 jp2 jp3 jp4)
  this)

(define (StoreThemeCategory.jinit_5 this _transformInfoInterface _node _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
  (Category.jinit_3 this _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_themeVector this (BasicArrayListD.jnew_0))
        (JR.send this jm_addThemes_1 _node))))
(define (StoreThemeCategory.jnew_5 _transformInfoInterface _node _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
  (JR.clinitChain Category%)
  (define this (new StoreThemeCategory% [jclass "StoreThemeCategory"]))
  (StoreThemeCategory.jinit_5 this _transformInfoInterface _node _rootCategoryInterface _parentCategoryInterface _categoryPropertiesFactoryInterface)
  this)



