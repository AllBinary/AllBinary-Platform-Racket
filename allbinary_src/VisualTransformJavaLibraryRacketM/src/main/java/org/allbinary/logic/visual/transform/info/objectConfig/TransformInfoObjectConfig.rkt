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
  "./TransformInfoObjectConfigInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2 DomSearchHelper.jm_getAllNodes_2 DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/InputOutputTypeData.rkt" (InputOutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/OutputTypeData.rkt" (OutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoDomNode.rkt" (TransformInfoDomNode.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfosData.rkt" (TransformInfosData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/template/XslData.rkt" (XslData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfigInterface.rkt"))

(define TransformInfoObjectConfig%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_ownerTransformInfoInterface JR.null])
    (field [f_document JR.null])
    (field [f_outputTypeName JR.null])
    (define/public (jm_createDocument_0)
    (let ([_objectConfigNode JR.null])
      (let/ec jreturn
        (JR.set-field! f_document this (DomDocumentHelper.jm_create_0))
        (set! _objectConfigNode (JR.send (JR.get-field f_document this) jm_createElement_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))))
        (JR.send (JR.get-field f_document this) jm_appendChild_1 _objectConfigNode))))
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ownerTransformInfoInterface this)))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_document this)))))
    (define/public (jm_setDocument_1 _document)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_document this _document))))
    (define/public (jm_containsView_1 _transformInfoInterface)
    (let ([_objectConfigNode JR.null][_viewNodeList JR.null][_numberOfViews JR.null][_viewNode JR.null][_viewAttributes JR.null][_attrNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _objectConfigNode (JR.send (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))) jm_item_1 0))
        (set! _viewNodeList (JR.send _objectConfigNode jm_getChildNodes_0))
        (set! _numberOfViews (JR.send _viewNodeList jm_getLength_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfViews)
                (let/ec jcontinue
            (set! _viewNode (JR.send _viewNodeList jm_item_1 _index))
            (set! _viewAttributes (JR.send _viewNode jm_getAttributes_0))
            (set! _attrNode (JR.send _viewAttributes jm_getNamedItem_1 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0))))
            (when (eq? (JR.send (JR.send _transformInfoInterface jm_getName_0) jm_compareTo_1 (JR.send _attrNode jm_getValue_0)) 0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_getTemplateAttributes_0)
    (let ([_componentNode JR.null])
      (let/ec jreturn
        (set! _componentNode (JR.send (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))) jm_item_1 0))
        (jreturn (JR.send _componentNode jm_getAttributes_0)))))
    (define/public (jm_getName_0)
    (let ([_attrNode JR.null])
      (let/ec jreturn
        (set! _attrNode (JR.send (JR.send this jm_getTemplateAttributes_0) jm_getNamedItem_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))))
        (jreturn (JR.send _attrNode jm_getValue_0)))))
    (define/public (jm_setName_1 _name)
    (let ([_attrNode JR.null])
      (let/ec jreturn
        (set! _attrNode (JR.send (JR.send this jm_getTemplateAttributes_0) jm_getNamedItem_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))))
        (JR.send _attrNode jm_setValue_1 _name))))
    (define/public (jm_getNodeVector_1 _nodeName)
    (let ([_componentsNodeList JR.null][_viewNodeVector JR.null][_numberOfViews JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _componentsNodeList (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 _nodeName))
        (when (and (not (JR.null? _componentsNodeList)) (> (JR.send _componentsNodeList jm_getLength_0) 0))
            (begin
            (set! _viewNodeVector (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) (JR.send (JR.send _componentsNodeList jm_item_1 0) jm_getChildNodes_0)))
            (set! _numberOfViews (JR.send _viewNodeVector jm_size_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Number Of ")
                (JR.send _stringBuffer jm_append_1 _nodeName)
                (JR.send _stringBuffer jm_append_1 " Nodes: ")
                (JR.send _stringBuffer jm_appendint_1 _numberOfViews)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "getNodeVector(nodename)")))
            (jreturn _viewNodeVector)))
        (jreturn (BasicArrayListD.jnew_0)))))
    (define/public (jm_getTransformDomNodes_1 _nodeName)
    (let ([_viewVector JR.null][_viewNodeVector JR.null][_size JR.null][_viewNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _viewVector (BasicArrayListD.jnew_0))
        (set! _viewNodeVector (JR.send this jm_getNodeVector_1 _nodeName))
        (set! _size (JR.send _viewNodeVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _viewNode (JR.send _viewNodeVector jm_get_1 _index))
            (JR.send _viewVector jm_add_1 (TransformInfoDomNode.jnew_1 _viewNode)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _viewVector))))
    (define/public (jm_getTransforms_1 _nodeName)
    (let ([_viewVector JR.null][_viewNodeVector JR.null][_size JR.null][_viewNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _viewVector (BasicArrayListD.jnew_0))
        (set! _viewNodeVector (JR.send this jm_getNodeVector_1 _nodeName))
        (set! _size (JR.send _viewNodeVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _viewNode (JR.send _viewNodeVector jm_get_1 _index))
            (JR.send _viewVector jm_add_1 (JR.send (TransformInfoDomNode.jnew_1 _viewNode) jm_getTransformInfoInterface_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _viewVector))))
    (define/public (jm_getTransformsGroup_1 _group)
    (let ([_viewVector JR.null][_GROUP JR.null][_componentsNodeList JR.null][_componentsNode JR.null][_length JR.null][_node JR.null][_attributes JR.null][_attrNode JR.null][_value JR.null][_index JR.null][_viewNodeVector JR.null][_numberOfViews JR.null][_size JR.null][_viewNode JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Started: " _group) this "getTransformsGroup()")))
        (set! _viewVector (BasicArrayListD.jnew_0))
        (set! _GROUP (JR.get-field f_GROUP (TransformInfosData.jm_getInstance_0)))
        (set! _componentsNodeList (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 _GROUP))
        (if (and (not (JR.null? _componentsNodeList)) (> (JR.send _componentsNodeList jm_getLength_0) 0))
            (begin
            (set! _componentsNode (JR.send _componentsNodeList jm_item_1 0))
            (set! _length (JR.send _componentsNodeList jm_getLength_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _length)
                    (let/ec jcontinue
                (set! _node (JR.send _componentsNodeList jm_item_1 _index))
                (set! _attributes (JR.send _node jm_getAttributes_0))
                (set! _attrNode (JR.send _attributes jm_getNamedItem_1 _GROUP))
                (set! _value (JR.send _attrNode jm_getValue_0))
                (when (eq? (JR.compareTo _value _group) 0)
                    (begin
                    (set! _componentsNode _node)
                    (jbreak (void)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _viewNodeVector (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) (JR.send _componentsNode jm_getChildNodes_0)))
            (set! _numberOfViews (JR.send _viewNodeVector jm_size_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Nodes: " (JR.str _numberOfViews)) this "getTransformsGroup()")))
            (set! _size (JR.send _viewNodeVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _viewNode (JR.send _viewNodeVector jm_get_1 _index))
                (JR.send _viewVector jm_add_1 (TransformInfoDomNode.jnew_1 _viewNode)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (if (JR.null? _componentsNodeList)
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Number Of Nodes: NULL" this "getTransformsGroup()"))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Number Of Nodes: 0" this "getTransformsGroup()")))))))
        (jreturn _viewVector))))
    (define/public (jm_getTransformDomNodes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getTransformDomNodes_1 (JR.get-field f_GROUP (TransformInfosData.jm_getInstance_0)))))))
    (define/public (jm_getTransforms_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getTransforms_1 (JR.get-field f_NAME (TransformInfosData.jm_getInstance_0)))))))
    (define/public (jm_getGroupTransforms_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getTransforms_1 (JR.get-field f_GROUP (TransformInfosData.jm_getInstance_0)))))))
    (define/public (jm_getParentTransforms_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getTransforms_1 (JR.get-field f_PARENT (TransformInfoData.jm_getInstance_0)))))))
    (define/public (jm_getRootNode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))) jm_item_1 0)))))
    (define/public (jm_setOutputTypeName_1 _outputTypeName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_outputTypeName this _outputTypeName))))
    (define/public (jm_getOutputTypeName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_outputTypeName this)))))
    (define/public (jm_getInputOutputTypeName_0)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (InputOutputTypeData.jm_getInstance_0)) (JR.send (JR.send this jm_getRootNode_0) jm_getChildNodes_0)))
        (jreturn (DomNodeHelper.jm_getTextNodeValue_1 _node)))))
    (define/public (jm_getInputOutputTypeFile_0)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNode_2 (JR.get-field f_FILE (InputOutputTypeData.jm_getInstance_0)) (JR.send (JR.send this jm_getRootNode_0) jm_getChildNodes_0)))
        (jreturn (DomNodeHelper.jm_getTextNodeValue_1 _node)))))
    (define/public (jm_getImportUriPath_0)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNode_2 (JR.get-field f_ROOT_IMPORT_URI (XslData.jm_getInstance_0)) (JR.send (JR.send this jm_getRootNode_0) jm_getChildNodes_0)))
        (jreturn (DomNodeHelper.jm_getTextNodeValue_1 _node)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "DOM Document error" this (JR.get-field f_TOSTRING (JR.get-field f_commonStrings this)))))
            (jreturn JR.null)))])
            (if (not (JR.null? (JR.get-field f_document this)))
                (begin
                (jreturn (XmlDocumentHelper.jm_toString_1 (JR.get-field f_document this))))
                (begin
                (jreturn JR.null)))))))))
(define (TransformInfoObjectConfig.jclassValue) TransformInfoObjectConfig%)
(JR.registerType "TransformInfoObjectConfig" TransformInfoObjectConfig%)

(define (TransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (JR.set-field! f_ownerTransformInfoInterface this _transformInfoInterface)
        (JR.send this jm_createDocument_0)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "TransformInfo: ")
            (if (not (JR.null? (JR.get-field f_ownerTransformInfoInterface this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_ownerTransformInfoInterface this) jm_getName_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 "No Owner!?#@")))
            (JR.send _stringBuffer jm_append_1 "\nConstructed with document: ")
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "Constructor(TransformInfoInterface)"))))))
(define (TransformInfoObjectConfig.jnew_1 _transformInfoInterface)
  (define this (new TransformInfoObjectConfig% [jclass "TransformInfoObjectConfig"]))
  (TransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
  this)

(define (TransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ([_node JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (JR.set-field! f_ownerTransformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_document this _document)
        (set! _node (DomSearchHelper.jm_getNodeNoThrow_2 (JR.get-field f_NAME (OutputTypeData.jm_getInstance_0)) (JR.send (JR.send this jm_getRootNode_0) jm_getChildNodes_0)))
        (when (not (JR.null? _node))
            (begin
            (JR.send this jm_setOutputTypeName_1 (DomNodeHelper.jm_getTextNodeValue_1 _node))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "TransformInfo: ")
            (if (not (JR.null? (JR.get-field f_ownerTransformInfoInterface this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_ownerTransformInfoInterface this) jm_getName_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 "No Owner!?#@")))
            (JR.send _stringBuffer jm_append_1 "\nConstructed with document: ")
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "Constructor(TransformInfoInterface, Document)"))))))
(define (TransformInfoObjectConfig.jnew_2 _transformInfoInterface _document)
  (define this (new TransformInfoObjectConfig% [jclass "TransformInfoObjectConfig"]))
  (TransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
  this)

(define (TransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ([_configNameAttr JR.null][_objectConfigNode JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (JR.set-field! f_ownerTransformInfoInterface this _transformInfoInterface)
        (JR.send this jm_createDocument_0)
        (set! _configNameAttr (JR.send (JR.get-field f_document this) jm_createAttribute_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))))
        (JR.send _configNameAttr jm_setValue_1 _name)
        (set! _objectConfigNode (JR.send (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))) jm_item_1 0))
        (JR.send _objectConfigNode jm_appendChild_1 _configNameAttr)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "TransformInfo: ")
            (if (not (JR.null? (JR.get-field f_ownerTransformInfoInterface this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_ownerTransformInfoInterface this) jm_getName_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 "No Owner!?#@")))
            (JR.send _stringBuffer jm_append_1 "\nConstructed with document: ")
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "Constructor(TransformInfoInterface, name, type)"))))))
(define (TransformInfoObjectConfig.jnew_3 _transformInfoInterface _name _type)
  (define this (new TransformInfoObjectConfig% [jclass "TransformInfoObjectConfig"]))
  (TransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
  this)



