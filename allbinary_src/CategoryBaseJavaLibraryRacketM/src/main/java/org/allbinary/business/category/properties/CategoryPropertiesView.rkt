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
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CategoryPropertiesView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.CategoryPropertiesView")
    (field [f_categoryPropertiesInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_categoryNode JR.null][_newCategoryNode JR.null])
      (let/ec jreturn
        (set! _categoryNode (JR.send _document jm_createElement_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0))))
        (set! _newCategoryNode _categoryNode)
        (JR.send _newCategoryNode jm_setAttribute_2 (JR.get-field f_LABEL (CategoryData.jm_getInstance_0)) (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_getValue_0))
        (jreturn _categoryNode))))))
(define (CategoryPropertiesView.jclassValue) CategoryPropertiesView%)
(JR.registerType "CategoryPropertiesView" CategoryPropertiesView%)

(define (CategoryPropertiesView.jinit_1 this _categoryPropertiesInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this _categoryPropertiesInterface))))
(define (CategoryPropertiesView.jnew_1 _categoryPropertiesInterface)
  (define this (new CategoryPropertiesView% [jclass "CategoryPropertiesView"]))
  (CategoryPropertiesView.jinit_1 this _categoryPropertiesInterface)
  this)



