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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../taghelpers/ValidationViewHelper.rkt" (ValidationViewHelper.jclassValue)])
(lazy-require ["../../views/admin/inventory/InventoryItemView.rkt" (InventoryItemView.jstatic_TYPE_ID)])
(lazy-require ["../../views/admin/inventory/download/DownloadableInventoryItemView.rkt" (DownloadableInventoryItemView.jstatic_TYPE_ID)])
(provide (all-defined-out))

(define InventoryItemViewParentTagHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.InventoryItemViewParentTagHelper")
    (define/public (jm_getInventoryItemView_1 _inventoryTag)
    (let ([_validationViewHelper JR.null][_viewObject JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (if (not (JR.null? _inventoryTag))
            (begin
            (JR.send this jm_checkForValidationViewHelper_1 (JR.send _inventoryTag jm_getHelper_0))
            (set! _validationViewHelper (JR.send _inventoryTag jm_getHelper_0))
            (set! _viewObject (JR.send _validationViewHelper jm_getViewObject_0))
            (when (not (= (JR.send _viewObject jm_getTypeId_0) (InventoryItemView.jstatic_TYPE_ID)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Must have ")
                (JR.send _stringBuffer jm_append_1 "InventoryItemView and not: ")
                (JR.send _stringBuffer jm_append_1 (JR.javaClass (JR.send _inventoryTag jm_getHelper_0)))
                (raise (JR.newException "Exception" (JR.send _stringBuffer jm_toString_0)))))
            (jreturn _viewObject))
            (begin
            (raise (JR.newException "Exception" "Must have parent tag.")))))))
    (define/public (jm_getDownloadableInventoryItemView_1 _inventoryTag)
    (let ([_validationViewHelper JR.null][_viewObject JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (if (not (JR.null? _inventoryTag))
            (begin
            (JR.send this jm_checkForValidationViewHelper_1 (JR.send _inventoryTag jm_getHelper_0))
            (set! _validationViewHelper (JR.send _inventoryTag jm_getHelper_0))
            (set! _viewObject (JR.send _validationViewHelper jm_getViewObject_0))
            (when (not (= (JR.send _viewObject jm_getTypeId_0) (DownloadableInventoryItemView.jstatic_TYPE_ID)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Must have ")
                (JR.send _stringBuffer jm_append_1 "DownloadableInventoryItemView and not: ")
                (JR.send _stringBuffer jm_append_1 (JR.javaClass (JR.send _inventoryTag jm_getHelper_0)))
                (raise (JR.newException "Exception" (JR.send _stringBuffer jm_toString_0)))))
            (jreturn _viewObject))
            (begin
            (raise (JR.newException "Exception" "Must have parent tag.")))))))
    (define/public (jm_getRequestMapInterface_1 _inventoryTag)
    (let ([_validationViewHelper JR.null][_viewObject JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (if (not (JR.null? _inventoryTag))
            (begin
            (JR.send this jm_checkForValidationViewHelper_1 (JR.send _inventoryTag jm_getHelper_0))
            (set! _validationViewHelper (JR.send _inventoryTag jm_getHelper_0))
            (set! _viewObject (JR.send _validationViewHelper jm_getViewObject_0))
            (when (and (not (= (JR.send _viewObject jm_getTypeId_0) (InventoryItemView.jstatic_TYPE_ID))) (not (= (JR.send _viewObject jm_getTypeId_0) (DownloadableInventoryItemView.jstatic_TYPE_ID))))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Must have ")
                (JR.send _stringBuffer jm_append_1 "specific TYPE_ID and not: ")
                (JR.send _stringBuffer jm_append_1 (JR.javaClass (JR.send _inventoryTag jm_getHelper_0)))
                (raise (JR.newException "Exception" (JR.send _stringBuffer jm_toString_0)))))
            (jreturn _viewObject))
            (begin
            (raise (JR.newException "Exception" "Must have parent tag.")))))))
    (define/public (jm_checkForValidationViewHelper_1 _helperObject)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (when (not (is-a? _helperObject (ValidationViewHelper.jclassValue)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Must have ")
            (JR.send _stringBuffer jm_append_1 "ValidationViewHelper")
            (JR.send _stringBuffer jm_append_1 "and not: ")
            (JR.send _stringBuffer jm_append_1 (JR.javaClass _helperObject))
            (raise (JR.newException "Exception" (JR.send _stringBuffer jm_toString_0))))))))))
(define (InventoryItemViewParentTagHelper.jclassValue) InventoryItemViewParentTagHelper%)
(JR.registerType "InventoryItemViewParentTagHelper" InventoryItemViewParentTagHelper%)

(define InventoryItemViewParentTagHelper.jcell_instance 'jnone)
(define (InventoryItemViewParentTagHelper.jstatic_instance)
  (when (eq? InventoryItemViewParentTagHelper.jcell_instance 'jnone) (set! InventoryItemViewParentTagHelper.jcell_instance (InventoryItemViewParentTagHelper.jnew_0)))
  InventoryItemViewParentTagHelper.jcell_instance)
(define (InventoryItemViewParentTagHelper.jsetstatic_instance value) (set! InventoryItemViewParentTagHelper.jcell_instance value))

(define (InventoryItemViewParentTagHelper.jinit_0 this)
  (void))
(define (InventoryItemViewParentTagHelper.jnew_0)
  (define this (new InventoryItemViewParentTagHelper% [jclass "InventoryItemViewParentTagHelper"]))
  (InventoryItemViewParentTagHelper.jinit_0 this)
  this)

(define (InventoryItemViewParentTagHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InventoryItemViewParentTagHelper.jstatic_instance)))))



