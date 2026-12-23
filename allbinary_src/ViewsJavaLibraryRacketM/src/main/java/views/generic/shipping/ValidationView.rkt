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
;; package views.generic.shipping

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./ShippingMethodsView.rkt")
(lazy-require ["../../../org/allbinary/globals/MESSAGES.rkt" (MESSAGES.jstatic_CONTACTADMIN)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingMethodsView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define ValidationView%
  (class ShippingMethodsView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.shipping.ValidationView")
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
        (jreturn (MESSAGES.jstatic_CONTACTADMIN)))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (ValidationView.jclassValue) ValidationView%)
(JR.registerType "ValidationView" ValidationView%)

(JR.registerClass! ValidationView% ShippingMethodsView% #f)

(define (ValidationView.jinit_1 this _transformInfoInterface)
  (ShippingMethodsView.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (ValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ShippingMethodsView%)
  (define this (new ValidationView% [jclass "ValidationView"]))
  (ValidationView.jinit_1 this _transformInfoInterface)
  this)



