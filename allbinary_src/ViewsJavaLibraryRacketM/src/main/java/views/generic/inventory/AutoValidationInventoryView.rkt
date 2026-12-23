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
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./InventoryView.rkt")
(provide (all-defined-out))
(provide (all-from-out "./InventoryView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define AutoValidationInventoryView%
  (class InventoryView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.AutoValidationInventoryView")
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
        (jreturn JR.null))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (AutoValidationInventoryView.jclassValue) AutoValidationInventoryView%)
(JR.registerType "AutoValidationInventoryView" AutoValidationInventoryView%)

(JR.registerClass! AutoValidationInventoryView% InventoryView% #f)

(define (AutoValidationInventoryView.jinit_1 this _transformInfoInterface)
  (InventoryView.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (AutoValidationInventoryView.jnew_1 _transformInfoInterface)
  (JR.clinitChain InventoryView%)
  (define this (new AutoValidationInventoryView% [jclass "AutoValidationInventoryView"]))
  (AutoValidationInventoryView.jinit_1 this _transformInfoInterface)
  this)



