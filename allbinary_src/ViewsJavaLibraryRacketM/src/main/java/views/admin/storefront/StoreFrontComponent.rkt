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
;; package views.admin.storefront

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFront.rkt" (StoreFront.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))

(define StoreFrontComponent%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.storefront.StoreFrontComponent")
    (field [f_newStoreFrontInterface JR.null])
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view" _e)))
            (raise _e)))])
            (jreturn (super jm_view_0))))))))
(define (StoreFrontComponent.jclassValue) StoreFrontComponent%)
(JR.registerType "StoreFrontComponent" StoreFrontComponent%)

(JR.registerClass! StoreFrontComponent% HttpStoreComponentView% #f)

(define (StoreFrontComponent.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_newStoreFrontInterface this (StoreFront.jnew_1 (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0)))
        (when (JR.null? (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0))
            (begin
            (JR.send (JR.get-field f_newStoreFrontInterface this) jm_setName_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))))))
(define (StoreFrontComponent.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new StoreFrontComponent% [jclass "StoreFrontComponent"]))
  (StoreFrontComponent.jinit_1 this _transformInfoInterface)
  this)



