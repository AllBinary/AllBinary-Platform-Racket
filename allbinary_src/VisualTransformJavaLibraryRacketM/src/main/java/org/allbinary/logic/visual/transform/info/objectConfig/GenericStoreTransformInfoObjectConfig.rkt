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
;; package org.allbinary.logic.visual.transform.info.objectConfig

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "./TransformInfoObjectConfig.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/RootTransformInfoData.rkt" (RootTransformInfoData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/template/TransformTemplateFactory.rkt" (TransformTemplateFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil.rkt" (TransformTemplateCustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfig.rkt"))

(define GenericStoreTransformInfoObjectConfig%
  (class TransformInfoObjectConfig%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig")
    (field [f_abeClientInformation JR.null])
    (define/public (jm_generate_1 _objectConfigDocument)
    (let ([_stringBuffer JR.null][_transformInfoHttpStoreInterface JR.null][_objectConfigDocumentString JR.null][_replaceHashMap JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "TransformInfo: ")
            (if (not (JR.null? (JR.send this jm_getTransformInfoInterface_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 "No Owner!?#@")))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "generate()")))
        (set! _transformInfoHttpStoreInterface (JR.send this jm_getTransformInfoInterface_0))
        (set! _objectConfigDocumentString (XmlDocumentHelper.jm_toString_1 _objectConfigDocument))
        (set! _replaceHashMap (JR.send this jm_createReplaceHashMap_2 _transformInfoHttpStoreInterface _objectConfigDocumentString))
        (jreturn (JR.send this jm_generate_2 _objectConfigDocumentString _replaceHashMap)))))
    (define/public (jm_createReplaceHashMap_2 _transformInfoHttpStoreInterface _objectConfigDocumentString)
    (let ([_storeName JR.null][_hashMap JR.null][_transformInfoObjectConfigData JR.null][_pageName JR.null])
      (let/ec jreturn
        (set! _storeName (JR.send _transformInfoHttpStoreInterface jm_getStoreName_0))
        (set! _hashMap (JR.send this jm_createHashMap_2 _transformInfoHttpStoreInterface _objectConfigDocumentString))
        (set! _transformInfoObjectConfigData (TransformInfoObjectConfigData.jm_getInstance_0))
        (JR.send _hashMap jm_put_2 (JR.concat (JR.get-field f_VARKEY _transformInfoObjectConfigData) (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) _storeName)
        (set! _pageName (JR.send (TransformTemplateCustomizerUtil.jm_getInstance_0) jm_getPageNameHack_2 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0) _storeName))
        (JR.send _hashMap jm_put_2 (JR.concat (JR.get-field f_VARKEY _transformInfoObjectConfigData) (JR.get-field f_PARTIAL (TransformInfoData.jm_getInstance_0))) _pageName)
        (jreturn _hashMap))))
    (define/public (jm_createHashMap_2 _transformInfoHttpStoreInterface _objectConfigDocumentString)
    (let ([_hashMap JR.null][_storeName JR.null][_propertiesHashMap JR.null][_templateNameOverride JR.null][_templateNameStringBuffer JR.null][_templateNameKey JR.null][_templateInterface JR.null][_selectedTemplate JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _storeName (JR.send _transformInfoHttpStoreInterface jm_getStoreName_0))
        (set! _propertiesHashMap (JR.send _transformInfoHttpStoreInterface jm_getPropertiesHashMap_0))
        (set! _templateNameOverride (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_PARTIAL (TransformInfoData.jm_getInstance_0)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TemplateNameOverride: " _templateNameOverride) this "generate()")))
        (set! _templateNameStringBuffer (StringMaker.jnew_0))
        (JR.send _templateNameStringBuffer jm_append_1 _storeName)
        (JR.send _templateNameStringBuffer jm_append_1 _templateNameOverride)
        (JR.send _templateNameStringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (JR.send _templateNameStringBuffer jm_append_1 (RootTransformInfoData.jstatic_NAME))
        (set! _templateNameKey (JR.concat (JR.get-field f_VARKEY (TransformInfoObjectConfigData.jm_getInstance_0)) (JR.get-field f_OWNER (TransformInfoData.jm_getInstance_0))))
        (when (not (= (JR.indexOf _objectConfigDocumentString _templateNameKey) (JR.i32 (- 1))))
            (begin
            (set! _templateInterface (JR.send (TransformTemplateFactory.jm_getInstance_0) jm_getInstance_4 (JR.get-field f_abeClientInformation this) (JR.send _templateNameStringBuffer jm_toString_0) (JR.send _transformInfoHttpStoreInterface jm_getPropertiesHashMap_0) (JR.send _transformInfoHttpStoreInterface jm_getPageContext_0)))
            (set! _selectedTemplate (JR.send _templateInterface jm_getName_0))
            (JR.send _hashMap jm_put_2 _templateNameKey _selectedTemplate)))
        (jreturn _hashMap))))
    (define/public (jm_generate_2 _objectConfigDocumentString _hashMap)
    (let ([_replace JR.null][_newObjectConfigDocument JR.null])
      (let/ec jreturn
        (set! _replace (Replace.jnew_1 _hashMap))
        (set! _newObjectConfigDocument (DomDocumentHelper.jm_create_1 (JR.send _replace jm_all_1 _objectConfigDocumentString)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Final ObjectConfig: " (XmlDocumentHelper.jm_toString_1 _newObjectConfigDocument)) this "generate()")))
        (jreturn _newObjectConfigDocument))))))
(define (GenericStoreTransformInfoObjectConfig.jclassValue) GenericStoreTransformInfoObjectConfig%)
(JR.registerType "GenericStoreTransformInfoObjectConfig" GenericStoreTransformInfoObjectConfig%)

(JR.registerClass! GenericStoreTransformInfoObjectConfig% TransformInfoObjectConfig% #f)

(define (GenericStoreTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
  (TransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abeClientInformation this _abeClientInformation))))
(define (GenericStoreTransformInfoObjectConfig.jnew_2 _abeClientInformation _transformInfoInterface)
  (JR.clinitChain TransformInfoObjectConfig%)
  (define this (new GenericStoreTransformInfoObjectConfig% [jclass "GenericStoreTransformInfoObjectConfig"]))
  (GenericStoreTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
  this)

(define (GenericStoreTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
  (TransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (GenericStoreTransformInfoObjectConfig.jnew_3 _abeClientInformation _transformInfoInterface _document)
  (JR.clinitChain TransformInfoObjectConfig%)
  (define this (new GenericStoreTransformInfoObjectConfig% [jclass "GenericStoreTransformInfoObjectConfig"]))
  (GenericStoreTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
  this)

(define (GenericStoreTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
  (TransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (GenericStoreTransformInfoObjectConfig.jnew_4 _abeClientInformation _transformInfoInterface _name _type)
  (JR.clinitChain TransformInfoObjectConfig%)
  (define this (new GenericStoreTransformInfoObjectConfig% [jclass "GenericStoreTransformInfoObjectConfig"]))
  (GenericStoreTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
  this)



