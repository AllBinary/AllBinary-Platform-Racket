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
;; package org.allbinary.logic.visual.transform.info.dom

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getAllNodes_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentFileHelper.rkt" (DomDocumentFileHelper.jm_createDocument_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoPropertiesFactory.rkt" (TransformInfoPropertiesFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfosData.rkt" (TransformInfosData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TransformInfoPropertiesDocument%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument")
    (field [f_logUtil JR.null])
    (field [f_document JR.null])
    (define/public (jm_toTransformInfoPropertiesHashMap_0)
    (let ([_transformInfoPropertiesHashMap JR.null][_transformInfosNode JR.null][_transformInfosChildNodeList JR.null][_transformInfoNodeVector JR.null][_size JR.null][_node JR.null][_transformInfoProperties JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "toTransformInfoPropertiesHashMap()" _e)))
            (jreturn JR.null)))])
            (set! _transformInfoPropertiesHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _transformInfosNode (JR.send (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfosData.jm_getInstance_0))) jm_item_1 0))
            (set! _transformInfosChildNodeList (JR.send _transformInfosNode jm_getChildNodes_0))
            (set! _transformInfoNodeVector (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) _transformInfosChildNodeList))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Size: " (JR.str (JR.send _transformInfoNodeVector jm_size_0))) this "toTransformInfoPropertiesHashMap()")))
            (set! _size (JR.send _transformInfoNodeVector jm_size_0))
            (set! _node JR.null)
            (set! _transformInfoProperties JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _node (JR.send _transformInfoNodeVector jm_get_1 _index))
                (set! _transformInfoProperties (JR.send (TransformInfoPropertiesFactory.jm_getInstance_0) jm_getInstance_1 _node))
                (JR.send _transformInfoPropertiesHashMap jm_put_2 (JR.send _transformInfoProperties jm_getName_0) _transformInfoProperties))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _transformInfoPropertiesHashMap)))))))
(define (TransformInfoPropertiesDocument.jclassValue) TransformInfoPropertiesDocument%)
(JR.registerType "TransformInfoPropertiesDocument" TransformInfoPropertiesDocument%)

(define (TransformInfoPropertiesDocument.jinit_1 this _filePath)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_xmlFile JR.null])
      (let/ec jreturn
        (set! _xmlFile (AbFile.jm_createAbFile_1 _filePath))
        (JR.set-field! f_document this (DomDocumentFileHelper.jm_createDocument_1 _xmlFile)))))
(define (TransformInfoPropertiesDocument.jnew_1 _filePath)
  (define this (new TransformInfoPropertiesDocument% [jclass "TransformInfoPropertiesDocument"]))
  (TransformInfoPropertiesDocument.jinit_1 this _filePath)
  this)



