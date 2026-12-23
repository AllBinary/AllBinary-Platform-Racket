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
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["./StoreThemeCategoryView.rkt" (StoreThemeCategoryView.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StoreThemeCategoriesView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.StoreThemeCategoriesView")
    (field [f_categoryInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_childArray JR.null][_size JR.null][_childCategoryInterface JR.null][_childCategoryNode JR.null][_i JR.null])
      (let/ec jreturn
        (set! _node (JR.send (StoreThemeCategoryView.jnew_1 (JR.get-field f_categoryInterface this)) jm_toXmlNode_1 _document))
        (set! _childArray (JR.send (JR.send (JR.get-field f_categoryInterface this) jm_getChildNodes_0) jm_toArray_0))
        (set! _size (JR.length _childArray))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _childCategoryInterface (vector-ref _childArray _i))
            (set! _childCategoryNode (JR.send (StoreThemeCategoriesView.jnew_1 _childCategoryInterface) jm_toXmlNode_1 _document))
            (JR.send _node jm_appendChild_1 _childCategoryNode))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (StoreThemeCategoriesView.jclassValue) StoreThemeCategoriesView%)
(JR.registerType "StoreThemeCategoriesView" StoreThemeCategoriesView%)

(define (StoreThemeCategoriesView.jinit_1 this _categoryInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryInterface this _categoryInterface))))
(define (StoreThemeCategoriesView.jnew_1 _categoryInterface)
  (define this (new StoreThemeCategoriesView% [jclass "StoreThemeCategoriesView"]))
  (StoreThemeCategoriesView.jinit_1 this _categoryInterface)
  this)



