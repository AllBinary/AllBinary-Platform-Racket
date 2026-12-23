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
  "./NoTemplateTransformInfoObjectConfig.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoDomNodeView.rkt" (TransformInfoDomNodeView.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfosData.rkt" (TransformInfosData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./NoTemplateTransformInfoObjectConfig.rkt"))

(define InsertTemplateCustomizerTransformInfoObjectConfig%
  (class NoTemplateTransformInfoObjectConfig%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig")
    (define/public (jm_set_1 _aParentViewName)
    (let ([_document JR.null][_parentComponentsNodeList JR.null][_objectConfigNode JR.null][_parentComponentsNode JR.null][_transformInfoDomNodeView JR.null][_componentNode JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Setting: " _aParentViewName) this "set()")))
        (set! _document (JR.send this jm_toXmlDoc_0))
        (set! _parentComponentsNodeList (JR.send _document jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfosData.jm_getInstance_0))))
        (if (and (not (JR.null? _parentComponentsNodeList)) (> (JR.send _parentComponentsNodeList jm_getLength_0) 0))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Replacing" this "set()")))
            (set! _componentNode (JR.send (JR.send (JR.send _parentComponentsNodeList jm_item_1 0) jm_getChildNodes_0) jm_item_1 0))
            (when (not (JR.null? _componentNode))
                (begin
                (JR.send _document jm_removeChild_1 _componentNode)))
            (JR.send (JR.send _parentComponentsNodeList jm_item_1 0) jm_appendChild_1 (JR.send (TransformInfoDomNodeView.jnew_1 _aParentViewName) jm_toXmlNode_1 _document)))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Setting" this "set()")))
            (set! _objectConfigNode (JR.send (JR.send _document jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))) jm_item_1 0))
            (set! _parentComponentsNode (JR.send _document jm_createElement_1 (JR.get-field f_NAME (TransformInfosData.jm_getInstance_0))))
            (JR.send _objectConfigNode jm_appendChild_1 _parentComponentsNode)
            (set! _transformInfoDomNodeView (TransformInfoDomNodeView.jnew_1 _aParentViewName))
            (JR.send _parentComponentsNode jm_appendChild_1 (JR.send _transformInfoDomNodeView jm_toXmlNode_1 _document)))))))))
(define (InsertTemplateCustomizerTransformInfoObjectConfig.jclassValue) InsertTemplateCustomizerTransformInfoObjectConfig%)
(JR.registerType "InsertTemplateCustomizerTransformInfoObjectConfig" InsertTemplateCustomizerTransformInfoObjectConfig%)

(JR.registerClass! InsertTemplateCustomizerTransformInfoObjectConfig% NoTemplateTransformInfoObjectConfig% #f)

(define (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
  (NoTemplateTransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (InsertTemplateCustomizerTransformInfoObjectConfig.jnew_1 _transformInfoInterface)
  (JR.clinitChain NoTemplateTransformInfoObjectConfig%)
  (define this (new InsertTemplateCustomizerTransformInfoObjectConfig% [jclass "InsertTemplateCustomizerTransformInfoObjectConfig"]))
  (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_1 this _transformInfoInterface)
  this)

(define (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
  (NoTemplateTransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (InsertTemplateCustomizerTransformInfoObjectConfig.jnew_2 _transformInfoInterface _document)
  (JR.clinitChain NoTemplateTransformInfoObjectConfig%)
  (define this (new InsertTemplateCustomizerTransformInfoObjectConfig% [jclass "InsertTemplateCustomizerTransformInfoObjectConfig"]))
  (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_2 this _transformInfoInterface _document)
  this)

(define (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
  (NoTemplateTransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (InsertTemplateCustomizerTransformInfoObjectConfig.jnew_3 _transformInfoInterface _name _type)
  (JR.clinitChain NoTemplateTransformInfoObjectConfig%)
  (define this (new InsertTemplateCustomizerTransformInfoObjectConfig% [jclass "InsertTemplateCustomizerTransformInfoObjectConfig"]))
  (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_3 this _transformInfoInterface _name _type)
  this)



