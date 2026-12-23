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
  "../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../../../java/lang/Boolean.rkt"
  "./StoreThemeCategoryView.rkt")
(provide (all-defined-out))
(provide (all-from-out "./StoreThemeCategoryView.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))

(define StoreThemeCategoryValidationView%
  (class StoreThemeCategoryView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.StoreThemeCategoryValidationView")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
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
        (jreturn "Error"))))))
(define (StoreThemeCategoryValidationView.jclassValue) StoreThemeCategoryValidationView%)
(JR.registerType "StoreThemeCategoryValidationView" StoreThemeCategoryValidationView%)

(JR.registerClass! StoreThemeCategoryValidationView% StoreThemeCategoryView% #f)

(define (StoreThemeCategoryValidationView.jinit_1 this _categoryInterface)
  (StoreThemeCategoryView.jinit_1 this _categoryInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (StoreThemeCategoryValidationView.jnew_1 _categoryInterface)
  (JR.clinitChain StoreThemeCategoryView%)
  (define this (new StoreThemeCategoryValidationView% [jclass "StoreThemeCategoryValidationView"]))
  (StoreThemeCategoryValidationView.jinit_1 this _categoryInterface)
  this)



