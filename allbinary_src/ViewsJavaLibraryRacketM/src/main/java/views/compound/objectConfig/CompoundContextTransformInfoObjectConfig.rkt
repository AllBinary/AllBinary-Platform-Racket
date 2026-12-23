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
;; package views.compound.objectConfig

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/ByteArrayInputStream.rkt"
  "../../../java/io/InputStream.rkt"
  "../../../org/allbinary/logic/visual/transform/info/objectConfig/GenericStoreTransformInfoObjectConfig.rkt")
(lazy-require ["../../../org/allbinary/data/tree/dom/document/DocumentToNode.rkt" (DocumentToNode.jm_convertDocumentToNodeString_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/TransformFactory.rkt" (TransformFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/RootTransformInfoData.rkt" (RootTransformInfoData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/logic/visual/transform/info/objectConfig/GenericStoreTransformInfoObjectConfig.rkt"))

(define CompoundContextTransformInfoObjectConfig%
  (class GenericStoreTransformInfoObjectConfig%
    (super-new)
    (define/override (jm_getClass_0) "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig")
    (define/public (jm_get_0)
    (let ([_storeName JR.null][_httpTransformInfoInterface JR.null][_templateNameOverride JR.null][_stringBuffer JR.null][_rootComponentInterface JR.null][_viewVector JR.null][_rootView JR.null][_startXMLHeader JR.null][_endXMLHeader JR.null][_size JR.null][_objectConfigTransformInfoDomNode JR.null][_templateKey JR.null][_componentInterface JR.null][_replacementViewString JR.null][_templateValue JR.null][_replace JR.null][_index JR.null])
      (let/ec jreturn
        (set! _storeName (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0))
        (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
        (set! _templateNameOverride (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_get_1 (JR.get-field f_PARTIAL (TransformInfoData.jm_getInstance_0)))))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 _storeName)
        (JR.send _stringBuffer jm_append_1 _templateNameOverride)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (RootTransformInfoData.jstatic_NAME))
        (set! _rootComponentInterface (JR.send (TransformFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) (JR.send _stringBuffer jm_toString_0) (JR.send this jm_getTransformInfoInterface_0)))
        (set! _viewVector (JR.send this jm_getTransformDomNodes_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Root View Called with: " (JR.str (JR.send _viewVector jm_size_0))) this "get(transformInfoInterface)")))
        (set! _rootView (JR.send _rootComponentInterface jm_view_0))
        (set! _startXMLHeader "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[")
        (set! _endXMLHeader "]]></xsl:text>")
        (set! _size (JR.send _viewVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _objectConfigTransformInfoDomNode (JR.send _viewVector jm_get_1 _index))
            (set! _templateKey (JR.send _objectConfigTransformInfoDomNode jm_getReplaceKey_0))
            (set! _componentInterface (JR.send (TransformFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) (JR.send (JR.send _objectConfigTransformInfoDomNode jm_getTransformInfoInterface_0) jm_getName_0) (JR.send this jm_getTransformInfoInterface_0)))
            (set! _replacementViewString (JR.send _componentInterface jm_view_0))
            (set! _replacementViewString (DocumentToNode.jm_convertDocumentToNodeString_1 _replacementViewString))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 _startXMLHeader)
            (JR.send _stringBuffer jm_append_1 _replacementViewString)
            (JR.send _stringBuffer jm_append_1 _endXMLHeader)
            (set! _templateValue (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 "Replacing: ")
                (JR.send _stringBuffer jm_append_1 _templateKey)
                (JR.send _stringBuffer jm_append_1 " with ")
                (JR.send _stringBuffer jm_append_1 _templateValue)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "get()")))
            (set! _replace (Replace.jnew_2 _templateKey _templateValue))
            (set! _rootView (JR.send _replace jm_all_1 _rootView)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "End: Result of a compound view: " _rootView) this "get()")))
        (jreturn _rootView))))
    (define/public (jm_createInputStream_0)
    (let ([_completeTemplateViewBytes JR.null][_bais JR.null])
      (let/ec jreturn
        (set! _completeTemplateViewBytes (JR.getBytes (JR.send this jm_get_0)))
        (set! _bais (ByteArrayInputStream.jnew_1 _completeTemplateViewBytes))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Template: " (JR.copyString _completeTemplateViewBytes)) this "createInputStream()")))
        (jreturn _bais))))))
(define (CompoundContextTransformInfoObjectConfig.jclassValue) CompoundContextTransformInfoObjectConfig%)
(JR.registerType "CompoundContextTransformInfoObjectConfig" CompoundContextTransformInfoObjectConfig%)

(JR.registerClass! CompoundContextTransformInfoObjectConfig% GenericStoreTransformInfoObjectConfig% #f)

(define (CompoundContextTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
  (GenericStoreTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (CompoundContextTransformInfoObjectConfig.jnew_2 _abeClientInformation _transformInfoInterface)
  (JR.clinitChain GenericStoreTransformInfoObjectConfig%)
  (define this (new CompoundContextTransformInfoObjectConfig% [jclass "CompoundContextTransformInfoObjectConfig"]))
  (CompoundContextTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
  this)

(define (CompoundContextTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
  (GenericStoreTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (CompoundContextTransformInfoObjectConfig.jnew_3 _abeClientInformation _transformInfoInterface _document)
  (JR.clinitChain GenericStoreTransformInfoObjectConfig%)
  (define this (new CompoundContextTransformInfoObjectConfig% [jclass "CompoundContextTransformInfoObjectConfig"]))
  (CompoundContextTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
  this)

(define (CompoundContextTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
  (GenericStoreTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (CompoundContextTransformInfoObjectConfig.jnew_4 _abeClientInformation _transformInfoInterface _name _type)
  (JR.clinitChain GenericStoreTransformInfoObjectConfig%)
  (define this (new CompoundContextTransformInfoObjectConfig% [jclass "CompoundContextTransformInfoObjectConfig"]))
  (CompoundContextTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
  this)



