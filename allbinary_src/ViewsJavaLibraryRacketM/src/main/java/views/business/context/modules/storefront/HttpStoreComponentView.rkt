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
;; package views.business.context.modules.storefront

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../views/HttpComponentView.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/StoreTransformer.rkt" (StoreTransformer.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/data/TransformStoreDocumentFactory.rkt" (TransformStoreDocumentFactory.jm_getInstance_2)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../views/HttpComponentView.rkt"))

(define HttpStoreComponentView%
  (class HttpComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.HttpStoreComponentView")
    (define/override (jm_view_0)
    (let ([_success JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "view")))
            (JR.send this jm_toXmlDoc_0)
            (set! _success (XmlDocumentHelper.jm_toString_1 (JR.send this jm_getDoc_0)))
            (set! _result (JR.send (StoreTransformer.jnew_2 (JR.get-field f_abeClientInformation this) (JR.send this jm_getTransformInfoInterface_0)) jm_translate_1 _success))
            (jreturn _result)))))))
(define (HttpStoreComponentView.jclassValue) HttpStoreComponentView%)
(JR.registerType "HttpStoreComponentView" HttpStoreComponentView%)

(JR.registerClass! HttpStoreComponentView% HttpComponentView% #f)

(define (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
  (HttpComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.send this jm_setTransformDocumentInterface_1 (TransformStoreDocumentFactory.jm_getInstance_2 (JR.send this jm_getPageContext_0) (JR.send this jm_getWeblisketSession_0))))))
(define (HttpStoreComponentView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpComponentView%)
  (define this (new HttpStoreComponentView% [jclass "HttpStoreComponentView"]))
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
  this)



