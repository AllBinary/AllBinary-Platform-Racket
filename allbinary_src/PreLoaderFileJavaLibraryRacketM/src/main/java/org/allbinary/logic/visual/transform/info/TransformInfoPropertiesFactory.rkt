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
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodesValue_1 DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2 DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["./TransformInfoProperties.rkt" (TransformInfoProperties.jnew_6)])
(provide (all-defined-out))

(define TransformInfoPropertiesFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 _node)
    (let ([_transformInfoChildNodeList JR.null][_transformInfoData JR.null][_attributes JR.null][_attrNode JR.null][_name JR.null][_labelNode JR.null][_label JR.null][_descriptionNode JR.null][_description JR.null][_objectFileNode JR.null][_objectFileName JR.null][_objectConfigFileNode JR.null][_objectConfigFileName JR.null][_templateFileNode JR.null][_templateFileName JR.null][_transformInfoProperties JR.null])
      (let/ec jreturn
        (set! _transformInfoChildNodeList (JR.send _node jm_getChildNodes_0))
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (set! _attributes (JR.send _node jm_getAttributes_0))
        (set! _attrNode (JR.send _attributes jm_getNamedItem_1 (JR.get-field f_NAME _transformInfoData)))
        (set! _name (JR.send _attrNode jm_getValue_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.get-field f_NEXT (CommonLabels.jm_getInstance_0)) " View Name: ") _name) this "toTransformInfoPropertiesHashMap()")))
        (set! _labelNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.get-field f_LABEL _transformInfoData) _transformInfoChildNodeList))
        (set! _label (DomNodeHelper.jm_getTextNodesValue_1 _labelNode))
        (when (JR.null? _label)
            (begin
            (set! _label _name)))
        (set! _descriptionNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_DESCRIPTION _transformInfoData) _transformInfoChildNodeList))
        (set! _description (DomNodeHelper.jm_getTextNodesValue_1 _descriptionNode))
        (set! _objectFileNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_OBJECTFILENAME _transformInfoData) _transformInfoChildNodeList))
        (set! _objectFileName (DomNodeHelper.jm_getTextNodeValue_1 _objectFileNode))
        (set! _objectConfigFileNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_OBJECTCONFIGFILENAME _transformInfoData) _transformInfoChildNodeList))
        (set! _objectConfigFileName (DomNodeHelper.jm_getTextNodeValue_1 _objectConfigFileNode))
        (set! _templateFileNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_TEMPLATEFILENAME _transformInfoData) _transformInfoChildNodeList))
        (set! _templateFileName (DomNodeHelper.jm_getTextNodeValue_1 _templateFileNode))
        (set! _transformInfoProperties (TransformInfoProperties.jnew_6 _name _label _description _objectFileName _objectConfigFileName _templateFileName))
        (jreturn _transformInfoProperties))))))
(define (TransformInfoPropertiesFactory.jclassValue) TransformInfoPropertiesFactory%)
(JR.registerType "TransformInfoPropertiesFactory" TransformInfoPropertiesFactory%)

(define TransformInfoPropertiesFactory.jcell_instance 'jnone)
(define (TransformInfoPropertiesFactory.jstatic_instance)
  (when (eq? TransformInfoPropertiesFactory.jcell_instance 'jnone) (set! TransformInfoPropertiesFactory.jcell_instance (TransformInfoPropertiesFactory.jnew_0)))
  TransformInfoPropertiesFactory.jcell_instance)
(define (TransformInfoPropertiesFactory.jsetstatic_instance value) (set! TransformInfoPropertiesFactory.jcell_instance value))

(define (TransformInfoPropertiesFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoPropertiesFactory.jnew_0)
  (define this (new TransformInfoPropertiesFactory% [jclass "TransformInfoPropertiesFactory"]))
  (TransformInfoPropertiesFactory.jinit_0 this)
  this)

(define (TransformInfoPropertiesFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoPropertiesFactory.jstatic_instance)))))



