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
;; package views.business.context.modules.storefront.customizer.template.objectConfig

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig.rkt")
(lazy-require ["../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil.rkt" (TransformTemplateCustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig.rkt"))

(define NoTemplateTransformInfoObjectConfig%
  (class TransformInfoObjectConfig%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig")
    (define/public (jm_generate_1 _objectConfigDocument)
    (let ([_docString JR.null][_storeName JR.null][_viewName JR.null][_hashMap JR.null][_VARKEY JR.null][_pageName JR.null][_replace JR.null][_newObjectConfigDocument JR.null])
      (let/ec jreturn
        (set! _docString (XmlDocumentHelper.jm_toString_1 _objectConfigDocument))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Initial ObjectConfig: " _docString) this "generate()")))
        (set! _storeName (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0))
        (set! _viewName (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _VARKEY (JR.get-field f_VARKEY (TransformInfoObjectConfigData.jm_getInstance_0)))
        (JR.send _hashMap jm_put_2 (JR.concat _VARKEY (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) _storeName)
        (JR.send _hashMap jm_put_2 (JR.concat _VARKEY (JR.get-field f_OWNER (TransformInfoData.jm_getInstance_0))) _viewName)
        (set! _pageName (JR.send (TransformTemplateCustomizerUtil.jm_getInstance_0) jm_getPageNameHack_2 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0) (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0)))
        (JR.send _hashMap jm_put_2 (JR.concat _VARKEY (JR.get-field f_PARTIAL (TransformInfoData.jm_getInstance_0))) _pageName)
        (set! _replace (Replace.jnew_1 _hashMap))
        (set! _newObjectConfigDocument (DomDocumentHelper.jm_create_1 (JR.send _replace jm_all_1 _docString)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Final ObjectConfig: " (XmlDocumentHelper.jm_toString_1 _newObjectConfigDocument)) this "generate()")))
        (jreturn _newObjectConfigDocument))))))
(define (NoTemplateTransformInfoObjectConfig.jclassValue) NoTemplateTransformInfoObjectConfig%)
(JR.registerType "NoTemplateTransformInfoObjectConfig" NoTemplateTransformInfoObjectConfig%)

(JR.registerClass! NoTemplateTransformInfoObjectConfig% TransformInfoObjectConfig% #f)

(define (NoTemplateTransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
  (TransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (NoTemplateTransformInfoObjectConfig.jnew_1 _transformInfoInterface)
  (JR.clinitChain TransformInfoObjectConfig%)
  (define this (new NoTemplateTransformInfoObjectConfig% [jclass "NoTemplateTransformInfoObjectConfig"]))
  (NoTemplateTransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
  this)

(define (NoTemplateTransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
  (TransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (NoTemplateTransformInfoObjectConfig.jnew_2 _transformInfoInterface _document)
  (JR.clinitChain TransformInfoObjectConfig%)
  (define this (new NoTemplateTransformInfoObjectConfig% [jclass "NoTemplateTransformInfoObjectConfig"]))
  (NoTemplateTransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
  this)

(define (NoTemplateTransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
  (TransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (NoTemplateTransformInfoObjectConfig.jnew_3 _transformInfoInterface _name _type)
  (JR.clinitChain TransformInfoObjectConfig%)
  (define this (new NoTemplateTransformInfoObjectConfig% [jclass "NoTemplateTransformInfoObjectConfig"]))
  (NoTemplateTransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
  this)



