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
;; package views.business.context.modules.storefront.customizer.bodies.generic.title

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/business/page/PageData.rkt" (PageData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/StoreTransformer.rkt" (StoreTransformer.jnew_2)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil.rkt" (TransformTemplateCustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/apache/commons/lang3/StringEscapeUtils.rkt" (StringEscapeUtils.jm_unescapeHtml3_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define TitleBodyCustomizerView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.bodies.generic.title.TitleBodyCustomizerView")
    (field [f_titleBody JR.null])
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 (JR.get-field f_titleBody this))
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_pageName JR.null])
      (let/ec jreturn
        (set! _pageName (JR.send (TransformTemplateCustomizerUtil.jm_getInstance_0) jm_getPageNameHack_2 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0) (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _pageName)
            (begin
            (set! _pageName (TitleBodyCustomizerView.jstatic_NAME))))
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (PageData.jm_getInstance_0)) _pageName)))))
    (define/override (jm_view_0)
    (let ([_success JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (set! _success (XmlDocumentHelper.jm_toString_1 (JR.send this jm_getDoc_0)))
            (set! _result (JR.send (StoreTransformer.jnew_2 (JR.get-field f_abeClientInformation this) (JR.send this jm_getTransformInfoInterface_0)) jm_translate_1 _success))
            (jreturn (StringEscapeUtils.jm_unescapeHtml3_1 _result))))))))
(define (TitleBodyCustomizerView.jclassValue) TitleBodyCustomizerView%)
(JR.registerType "TitleBodyCustomizerView" TitleBodyCustomizerView%)

(JR.registerClass! TitleBodyCustomizerView% HttpStoreComponentView% #f)

(define TitleBodyCustomizerView.jcell_NAME 'jnone)
(define (TitleBodyCustomizerView.jstatic_NAME)
  (when (eq? TitleBodyCustomizerView.jcell_NAME 'jnone) (set! TitleBodyCustomizerView.jcell_NAME "None"))
  TitleBodyCustomizerView.jcell_NAME)
(define (TitleBodyCustomizerView.jsetstatic_NAME value)
  (JR.clinitChain HttpStoreComponentView%) (set! TitleBodyCustomizerView.jcell_NAME value))

(define (TitleBodyCustomizerView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void))))
(define (TitleBodyCustomizerView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new TitleBodyCustomizerView% [jclass "TitleBodyCustomizerView"]))
  (TitleBodyCustomizerView.jinit_1 this _transformInfoInterface)
  this)



