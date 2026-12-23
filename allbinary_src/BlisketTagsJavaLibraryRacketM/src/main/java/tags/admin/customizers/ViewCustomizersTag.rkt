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
;; package tags.admin.customizers

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../tags/StoreValidationTransformTag.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../tags/StoreValidationTransformTag.rkt"))

(define ViewCustomizersTag%
  (class StoreValidationTransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.admin.customizers.ViewCustomizersTag")
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))])
            (JR.send this jm_setName_1 "Add Validation Customizers View")
            (JR.send this jm_setObjectFile_1 "views.admin.customizers.CustomizersValidationView")
            (jreturn (super jm_doStartTag_0))))))))
(define (ViewCustomizersTag.jclassValue) ViewCustomizersTag%)
(JR.registerType "ViewCustomizersTag" ViewCustomizersTag%)

(JR.registerClass! ViewCustomizersTag% StoreValidationTransformTag% #f)

(define (ViewCustomizersTag.jinit_0 this)
  (StoreValidationTransformTag.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ViewCustomizersTag.jnew_0)
  (JR.clinitChain StoreValidationTransformTag%)
  (define this (new ViewCustomizersTag% [jclass "ViewCustomizersTag"]))
  (ViewCustomizersTag.jinit_0 this)
  this)



