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
;; package views.admin.inventory.download

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../java/lang/Boolean.rkt"
  "./DownloadableInventoryItemView.rkt")
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/BasicItem.rkt" (BasicItem.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem.rkt" (DownloadableItem.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./DownloadableInventoryItemView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define NewValidationView%
  (class DownloadableInventoryItemView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.download.NewValidationView")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (jreturn #t)))))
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
        (jreturn "Error Creating New Downloadable Item"))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (NewValidationView.jclassValue) NewValidationView%)
(JR.registerType "NewValidationView" NewValidationView%)

(JR.registerClass! NewValidationView% DownloadableInventoryItemView% #f)

(define (NewValidationView.jinit_1 this _transformInfoInterface)
  (DownloadableInventoryItemView.jinit_2 this _transformInfoInterface (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_itemInterface this (BasicItem.jnew_0))
        (JR.set-field! f_downloadableItem this (DownloadableItem.jnew_1 (JR.send (JR.get-field f_itemInterface this) jm_getId_0))))))
(define (NewValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain DownloadableInventoryItemView%)
  (define this (new NewValidationView% [jclass "NewValidationView"]))
  (NewValidationView.jinit_1 this _transformInfoInterface)
  this)



