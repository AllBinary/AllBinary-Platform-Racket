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
;; package tags.admin.payment.gateway

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../tags/StoreValidationTransformTag.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_VIEW)])
(provide (all-defined-out))
(provide (all-from-out "../../../../tags/StoreValidationTransformTag.rkt"))

(define ViewTag%
  (class StoreValidationTransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.admin.payment.gateway.ViewTag")
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))])
            (when (not (JR.null? (JR.send this jm_getCommand_0)))
                (begin
                (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_VIEW)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Validation Gateway View")
                    (JR.send this jm_setObjectFile_1 "views.admin.payment.gateway.GatewayValidationView"))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (JR.send this jm_getCommand_0)))))))
                (jreturn (super jm_doStartTag_0))))
            (raise (JR.newException "Exception" "Command Null"))))))))
(define (ViewTag.jclassValue) ViewTag%)
(JR.registerType "ViewTag" ViewTag%)

(JR.registerClass! ViewTag% StoreValidationTransformTag% #f)

(define (ViewTag.jinit_0 this)
  (StoreValidationTransformTag.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ViewTag.jnew_0)
  (JR.clinitChain StoreValidationTransformTag%)
  (define this (new ViewTag% [jclass "ViewTag"]))
  (ViewTag.jinit_0 this)
  this)



