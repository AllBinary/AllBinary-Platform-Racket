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
  "../../../../../../org/allbinary/business/category/CategoryView.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/visual/theme/ThemePropertiesView.rkt" (ThemePropertiesView.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/business/category/CategoryView.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StoreThemeCategoryPathView%
  (class CategoryView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.StoreThemeCategoryPathView")
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_storeThemeCategoryInterface JR.null][_themeArray JR.null][_size JR.null][_themeValidation JR.null][_domNodeInterface JR.null][_i JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (set! _storeThemeCategoryInterface (JR.send this jm_getCategoryInterface_0))
        (set! _themeArray (JR.send (JR.send _storeThemeCategoryInterface jm_getThemes_0) jm_toArray_0))
        (set! _size (JR.length _themeArray))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _themeValidation (vector-ref _themeArray _i))
            (set! _domNodeInterface (ThemePropertiesView.jnew_1 _themeValidation))
            (JR.send _node jm_appendChild_1 (JR.send _domNodeInterface jm_toXmlNode_1 _document)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (StoreThemeCategoryPathView.jclassValue) StoreThemeCategoryPathView%)
(JR.registerType "StoreThemeCategoryPathView" StoreThemeCategoryPathView%)

(JR.registerClass! StoreThemeCategoryPathView% CategoryView% #f)

(define (StoreThemeCategoryPathView.jinit_1 this _categoryInterface)
  (CategoryView.jinit_1 this _categoryInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (StoreThemeCategoryPathView.jnew_1 _categoryInterface)
  (JR.clinitChain CategoryView%)
  (define this (new StoreThemeCategoryPathView% [jclass "StoreThemeCategoryPathView"]))
  (StoreThemeCategoryPathView.jinit_1 this _categoryInterface)
  this)



