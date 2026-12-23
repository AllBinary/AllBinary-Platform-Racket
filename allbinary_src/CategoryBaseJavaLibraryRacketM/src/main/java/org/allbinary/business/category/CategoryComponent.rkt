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
  "../../../../org/allbinary/logic/visual/transform/TransformInterface.rkt"
  "./CategoryView.rkt")
(lazy-require ["../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/visual/transform/TransformInterface.rkt"))

(define CategoryComponent%
  (class CategoryView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.CategoryComponent")
    (field [f_NO_TYPE 0])
    (define/public (jm_getTypeId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NO_TYPE this)))))
    (define/public (jm_getTransformDocumentInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_setTransformDocumentInterface_1 _viewDocumentInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_toXmlDoc_0)
    (let ([_document JR.null])
      (let/ec jreturn
        (set! _document (DomDocumentHelper.jm_create_0))
        (JR.send _document jm_appendChild_1 (JR.send (CategoryView.jnew_1 (JR.send this jm_getCategoryInterface_0)) jm_toXmlNode_1 _document))
        (jreturn _document))))
    (define/public (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (CategoryComponent.jclassValue) CategoryComponent%)
(JR.registerType "CategoryComponent" CategoryComponent%)

(JR.registerClass! CategoryComponent% CategoryView% #f)

(define (CategoryComponent.jinit_1 this _categoryInterface)
  (CategoryView.jinit_1 this _categoryInterface)
    (set-field! f_NO_TYPE this 0)
    (let ()
      (let/ec jreturn
        (void))))
(define (CategoryComponent.jnew_1 _categoryInterface)
  (JR.clinitChain CategoryView%)
  (define this (new CategoryComponent% [jclass "CategoryComponent"]))
  (CategoryComponent.jinit_1 this _categoryInterface)
  this)



