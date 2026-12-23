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
;; package views.admin.payment.gateways

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["./SelectExistingView.rkt" (SelectExistingView.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define SelectExistingValidationView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.payment.gateways.SelectExistingValidationView")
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
        (raise (JR.newException "Exception" "validationInfo")))))
    (define/override (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toXmlNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (SelectExistingView.jnew_1 (JR.send this jm_getTransformInfoInterface_0)) jm_view_0)))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (SelectExistingValidationView.jclassValue) SelectExistingValidationView%)
(JR.registerType "SelectExistingValidationView" SelectExistingValidationView%)

(JR.registerClass! SelectExistingValidationView% HttpStoreComponentView% #f)

(define (SelectExistingValidationView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (SelectExistingValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new SelectExistingValidationView% [jclass "SelectExistingValidationView"]))
  (SelectExistingValidationView.jinit_1 this _transformInfoInterface)
  this)



