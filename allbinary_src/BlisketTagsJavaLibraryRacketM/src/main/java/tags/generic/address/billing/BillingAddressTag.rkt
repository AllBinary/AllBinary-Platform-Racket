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
;; package tags.generic.address.billing

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../tags/StoreValidationTransformTag.rkt")
(lazy-require ["../../../../org/allbinary/business/user/address/BillingAddressData.rkt" (BillingAddressData.jstatic_SELECT BillingAddressData.jstatic_SETTOSHIPPINGADDRESS)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_VIEW GLOBALS2.jstatic_EDIT GLOBALS2.jstatic_NEW)])
(provide (all-defined-out))
(provide (all-from-out "../../../../tags/StoreValidationTransformTag.rkt"))

(define BillingAddressTag%
  (class StoreValidationTransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.generic.address.billing.BillingAddressTag")
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))])
            (when (not (JR.null? (JR.send this jm_getCommand_0)))
                (begin
                (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_VIEW)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Billing Address View")
                    (JR.send this jm_setObjectFile_1 "views.generic.address.billing.ValidationView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_EDIT)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Billing Address View")
                    (JR.send this jm_setObjectFile_1 "views.generic.address.billing.EditValidationView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_NEW)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Billing Address View")
                    (JR.send this jm_setObjectFile_1 "views.generic.address.billing.NewValidationView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT (JR.get-field f_commonStrings this))) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Billing Address View")
                    (JR.send this jm_setObjectFile_1 "views.generic.address.billing.AddValidationView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DELETE (JR.get-field f_commonStrings this))) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Billing Address View")
                    (JR.send this jm_setObjectFile_1 "views.generic.address.billing.DeleteValidationView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (BillingAddressData.jstatic_SELECT)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Billing Address View")
                    (JR.send this jm_setObjectFile_1 "views.generic.address.billing.SelectValidationView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (BillingAddressData.jstatic_SETTOSHIPPINGADDRESS)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Billing Address View")
                    (JR.send this jm_setObjectFile_1 "views.generic.address.billing.SetValidationView"))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (JR.send this jm_getCommand_0)))))))))))))
                (jreturn (super jm_doStartTag_0))))
            (raise (JR.newException "Exception" "Command Null"))))))))
(define (BillingAddressTag.jclassValue) BillingAddressTag%)
(JR.registerType "BillingAddressTag" BillingAddressTag%)

(JR.registerClass! BillingAddressTag% StoreValidationTransformTag% #f)

(define (BillingAddressTag.jinit_0 this)
  (StoreValidationTransformTag.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BillingAddressTag.jnew_0)
  (JR.clinitChain StoreValidationTransformTag%)
  (define this (new BillingAddressTag% [jclass "BillingAddressTag"]))
  (BillingAddressTag.jinit_0 this)
  this)



