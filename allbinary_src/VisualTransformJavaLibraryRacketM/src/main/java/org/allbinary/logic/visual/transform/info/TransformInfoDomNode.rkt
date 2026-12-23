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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["./TransformInfo.rkt" (TransformInfo.jnew_5 TransformInfo.jnew_1)])
(provide (all-defined-out))

(define TransformInfoDomNode%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoDomNode")
    (field [f_logUtil JR.null])
    (field [f_transformInfoInterface JR.null])
    (field [f_mappedName JR.null])
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformInfoInterface this)))))
    (define/public (jm_getMappedName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mappedName this)))))
    (define/public (jm_getReplaceKey_0)
    (let ([_stringBuffer JR.null][_key JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "<transform:component name=\"")
        (JR.send _stringBuffer jm_append_1 "body")
        (JR.send _stringBuffer jm_append_1 "\"/>")
        (set! _key (JR.send _stringBuffer jm_toString_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Component Key: " _key) this "getReplaceKey()")))
        (jreturn _key))))))
(define (TransformInfoDomNode.jclassValue) TransformInfoDomNode%)
(JR.registerType "TransformInfoDomNode" TransformInfoDomNode%)

(define (TransformInfoDomNode.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_transformInfoData JR.null][_attributes JR.null][_attrNode JR.null][_name JR.null][_nodeList JR.null][_stringBuffer JR.null][_objectFileNameNode JR.null][_objectFileName JR.null][_objectConfigFileNameNode JR.null][_objectConfigFileName JR.null][_templateFileNameNode JR.null][_templateFileName JR.null][_dataFileNameNode JR.null][_dataFileName JR.null][_templateAttrNode JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Constructing TransformInfo From TransformInfoDomNode: " (JR.str (JR.send _node jm_getNodeName_0))) this "TransformInfoDomNode(Node node)")))
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (set! _attributes (JR.send _node jm_getAttributes_0))
        (set! _attrNode (JR.send _attributes jm_getNamedItem_1 (JR.get-field f_NAME _transformInfoData)))
        (set! _name (JR.send _attrNode jm_getValue_0))
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (if (> (JR.send _nodeList jm_getLength_0) 1)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Constructing Complete TransformInfo Node For: ")
                (JR.send _stringBuffer jm_append_1 _name)
                (JR.send _stringBuffer jm_append_1 " with ")
                (JR.send _stringBuffer jm_appendint_1 (JR.send _nodeList jm_getLength_0))
                (JR.send _stringBuffer jm_append_1 " children")
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "TransformInfoObjectConfigComponent(Node node)")))
            (set! _objectFileNameNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_OBJECTFILENAME _transformInfoData) _nodeList))
            (set! _objectFileName (DomNodeHelper.jm_getTextNodeValue_1 _objectFileNameNode))
            (set! _objectConfigFileNameNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_OBJECTCONFIGFILENAME _transformInfoData) _nodeList))
            (set! _objectConfigFileName (DomNodeHelper.jm_getTextNodeValue_1 _objectConfigFileNameNode))
            (set! _templateFileNameNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_TEMPLATEFILENAME _transformInfoData) _nodeList))
            (set! _templateFileName (DomNodeHelper.jm_getTextNodeValue_1 _templateFileNameNode))
            (set! _dataFileNameNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_DATAFILENAME _transformInfoData) _nodeList))
            (set! _dataFileName (DomNodeHelper.jm_getTextNodeValue_1 _dataFileNameNode))
            (JR.set-field! f_transformInfoInterface this (TransformInfo.jnew_5 _name _objectFileName _objectConfigFileName _templateFileName _dataFileName)))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Constructing Partial TransformInfo Node For: ")
                (JR.send _stringBuffer jm_append_1 _name)
                (JR.send _stringBuffer jm_append_1 " with ")
                (JR.send _stringBuffer jm_appendint_1 (JR.send _nodeList jm_getLength_0))
                (JR.send _stringBuffer jm_append_1 " children")
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "TransformInfoObjectConfigComponent(Node node)")))
            (JR.set-field! f_transformInfoInterface this (TransformInfo.jnew_1 _name))))
        (set! _templateAttrNode (JR.send _attributes jm_getNamedItem_1 (JR.get-field f_MAPPED _transformInfoData)))
        (if (not (JR.null? _templateAttrNode))
            (begin
            (JR.set-field! f_mappedName this (JR.send _templateAttrNode jm_getValue_0)))
            (begin
            (JR.set-field! f_mappedName this (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0))))))) jp1)]
        [else
         ((lambda (_transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_mappedName this (JR.send _transformInfoInterface jm_getName_0))))) jp1)]))

(define (TransformInfoDomNode.jnew_1 jp1)
  (define this (new TransformInfoDomNode% [jclass "TransformInfoDomNode"]))
  (TransformInfoDomNode.jinit_1 this jp1)
  this)

(define (TransformInfoDomNode.jinit_2 this jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)))
         ((lambda (_name _mappedName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this (TransformInfo.jnew_1 _name))
        (JR.set-field! f_mappedName this _mappedName)))) jp1 jp2)]
        [else
         ((lambda (_transformInfoInterface _mappedName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_mappedName this _mappedName)))) jp1 jp2)]))

(define (TransformInfoDomNode.jnew_2 jp1 jp2)
  (define this (new TransformInfoDomNode% [jclass "TransformInfoDomNode"]))
  (TransformInfoDomNode.jinit_2 this jp1 jp2)
  this)



