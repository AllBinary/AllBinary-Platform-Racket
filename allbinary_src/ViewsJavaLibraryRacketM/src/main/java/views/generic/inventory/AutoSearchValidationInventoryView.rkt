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
;; package views.generic.inventory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Boolean.rkt"
  "./InventorySearch.rkt")
(provide (all-defined-out))
(provide (all-from-out "./InventorySearch.rkt"))

(define AutoSearchValidationInventoryView%
  (class InventorySearch%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.AutoSearchValidationInventoryView")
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
        (jreturn JR.null))))))
(define (AutoSearchValidationInventoryView.jclassValue) AutoSearchValidationInventoryView%)
(JR.registerType "AutoSearchValidationInventoryView" AutoSearchValidationInventoryView%)

(JR.registerClass! AutoSearchValidationInventoryView% InventorySearch% #f)

(define (AutoSearchValidationInventoryView.jinit_1 this _searchRequest)
  (InventorySearch.jinit_1 this _searchRequest)
    (let ()
      (let/ec jreturn
        (void))))
(define (AutoSearchValidationInventoryView.jnew_1 _searchRequest)
  (JR.clinitChain InventorySearch%)
  (define this (new AutoSearchValidationInventoryView% [jclass "AutoSearchValidationInventoryView"]))
  (AutoSearchValidationInventoryView.jinit_1 this _searchRequest)
  this)



