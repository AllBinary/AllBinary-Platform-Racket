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
  "../../../../../../java/util/Arrays.rkt"
  "../../../../../../org/allbinary/business/category/CategoryView.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["./ThemeComparator.rkt" (ThemeComparator.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/business/category/CategoryView.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StoreThemeCategoryView%
  (class CategoryView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.StoreThemeCategoryView")
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_storeThemeCategoryInterface JR.null][_themeValidationArray JR.null][_size JR.null][_themeValidation JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (set! _storeThemeCategoryInterface (JR.send this jm_getCategoryInterface_0))
        (set! _themeValidationArray (JR.send (JR.send _storeThemeCategoryInterface jm_getThemes_0) jm_toArray_0))
        (Arrays.jm_sort_2 _themeValidationArray (ThemeComparator.jnew_0))
        (set! _size (JR.length _themeValidationArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _themeValidation (vector-ref _themeValidationArray _index))
            (JR.send _node jm_appendChild_1 (JR.send _themeValidation jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))))
(define (StoreThemeCategoryView.jclassValue) StoreThemeCategoryView%)
(JR.registerType "StoreThemeCategoryView" StoreThemeCategoryView%)

(JR.registerClass! StoreThemeCategoryView% CategoryView% #f)

(define (StoreThemeCategoryView.jinit_1 this _categoryInterface)
  (CategoryView.jinit_1 this _categoryInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (StoreThemeCategoryView.jnew_1 _categoryInterface)
  (JR.clinitChain CategoryView%)
  (define this (new StoreThemeCategoryView% [jclass "StoreThemeCategoryView"]))
  (StoreThemeCategoryView.jinit_1 this _categoryInterface)
  this)



