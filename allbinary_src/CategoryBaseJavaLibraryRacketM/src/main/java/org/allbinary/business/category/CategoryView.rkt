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
  "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../org/allbinary/business/category/properties/CategoryPropertiesView.rkt" (CategoryPropertiesView.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/java/anyType/InterfaceUtil.rkt" (InterfaceUtil.jm_isImplemented_2 InterfaceUtil.jm_viewAll_2)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CategoryView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.CategoryView")
    (field [f_logUtil JR.null])
    (field [f_categoryInterface JR.null])
    (define/public (jm_getCategoryInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_categoryInterface this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_childCategoryVector JR.null][_size JR.null][_anyType JR.null][_categoryPropertiesInterface JR.null][_isImpl JR.null][_categoryInterface JR.null][_childCategoryNode JR.null][_i JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0))))
        (set! _childCategoryVector (JR.send (JR.get-field f_categoryInterface this) jm_getChildNodes_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Children: " (JR.str (JR.send _childCategoryVector jm_size_0))) this "toXmlNode")))
        (set! _size (JR.send _childCategoryVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _anyType (JR.send _childCategoryVector jm_get_1 _i))
            (set! _categoryPropertiesInterface JR.null)
            (if (InterfaceUtil.jm_isImplemented_2 "CategoryPropertiesInterface" _anyType)
                (begin
                (set! _categoryPropertiesInterface _anyType))
                (if (InterfaceUtil.jm_isImplemented_2 "CategoryInterface" _anyType)
                (begin
                (set! _categoryInterface _anyType)
                (set! _categoryPropertiesInterface (JR.send _categoryInterface jm_getProperties_0)))
                (begin
                (set! _isImpl (InterfaceUtil.jm_viewAll_2 (JR.javaClass _anyType) (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))
                (raise (JR.newException "Exception" (JR.concat (JR.concat "CategoryView found unknown object.\n" "Show Testing:") _isImpl))))))
            (set! _childCategoryNode (JR.send (CategoryPropertiesView.jnew_1 _categoryPropertiesInterface) jm_toXmlNode_1 _document))
            (JR.send _node jm_appendChild_1 _childCategoryNode))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (CategoryView.jclassValue) CategoryView%)
(JR.registerType "CategoryView" CategoryView%)

(define (CategoryView.jinit_1 this _categoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryInterface this _categoryInterface))))
(define (CategoryView.jnew_1 _categoryInterface)
  (define this (new CategoryView% [jclass "CategoryView"]))
  (CategoryView.jinit_1 this _categoryInterface)
  this)



