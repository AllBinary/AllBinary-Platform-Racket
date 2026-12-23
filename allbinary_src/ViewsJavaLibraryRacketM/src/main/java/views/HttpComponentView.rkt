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
;; package views

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../org/allbinary/logic/visual/transform/TransformInterface.rkt"
  "../org/allbinary/logic/visual/transform/info/TransformInfoHttpComposite.rkt")
(lazy-require ["../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getFirstChildElement_1)])
(lazy-require ["../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/visual/transform/BasicTransformer.rkt" (BasicTransformer.jnew_2)])
(lazy-require ["../org/allbinary/logic/visual/transform/data/TransformHttpRequestDocumentFactory.rkt" (TransformHttpRequestDocumentFactory.jm_getInstance_2)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../org/allbinary/logic/visual/transform/info/TransformInfoHttpComposite.rkt"))
(provide (all-from-out "../org/allbinary/logic/visual/transform/TransformInterface.rkt"))

(define HttpComponentView%
  (class TransformInfoHttpComposite%
    (super-new)
    (define/override (jm_getClass_0) "views.HttpComponentView")
    (field [f_abeClientInformation JR.null])
    (field [f_domNodeInterfaceVector JR.null])
    (field [f_transformDocumentInterface JR.null])
    (field [f_NO_TYPE 0])
    (define/public (jm_getTypeId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NO_TYPE this)))))
    (define/public (jm_getTransformDocumentInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformDocumentInterface this)))))
    (define/public (jm_setTransformDocumentInterface_1 _transformDocumentInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformDocumentInterface this _transformDocumentInterface))))
    (define/public (jm_addDomNodeInterface_1 _domNodeInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_domNodeInterfaceVector this) jm_add_1 _domNodeInterface))))
    (define/public (jm_toXmlDoc_0)
    (let ([_size JR.null][_domNodeInterface JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlDoc()" _e)))
            (raise _e)))])
            (set! _size (JR.send (JR.get-field f_domNodeInterfaceVector this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _domNodeInterface (JR.send (JR.get-field f_domNodeInterfaceVector this) jm_get_1 _index))
                (JR.send (JR.send (JR.get-field f_transformDocumentInterface this) jm_getBaseNode_0) jm_appendChild_1 (JR.send _domNodeInterface jm_toXmlNode_1 (JR.send (JR.get-field f_transformDocumentInterface this) jm_getDoc_0))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0))))))
    (define/public (jm_getDoc_0)
    (let ([_document JR.null][_node JR.null][_dataNode JR.null])
      (let/ec jreturn
        (set! _document (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getDataDocument_0))
        (set! _node (DomNodeHelper.jm_getFirstChildElement_1 _document))
        (when (not (JR.null? _node))
            (begin
            (set! _dataNode (JR.send (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0) jm_importNode_2 _node #t))
            (when (not (JR.null? _dataNode))
                (begin
                (JR.send (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getBaseNode_0) jm_appendChild_1 _dataNode)))))
        (jreturn (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0)))))
    (define/public (jm_view_0)
    (let ([_success JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_toXmlDoc_0)
            (set! _success (XmlDocumentHelper.jm_toString_1 (JR.send this jm_getDoc_0)))
            (set! _result (JR.send (BasicTransformer.jnew_2 (JR.get-field f_abeClientInformation this) (JR.send this jm_getTransformInfoInterface_0)) jm_translate_1 _success))
            (jreturn _result)))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (HttpComponentView.jclassValue) HttpComponentView%)
(JR.registerType "HttpComponentView" HttpComponentView%)

(JR.registerClass! HttpComponentView% TransformInfoHttpComposite% #f)

(define (HttpComponentView.jinit_1 this _transformInfoInterface)
  (TransformInfoHttpComposite.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    (set-field! f_NO_TYPE this 0)
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_domNodeInterfaceVector this (BasicArrayListD.jnew_0))
        (JR.send this jm_setTransformDocumentInterface_1 (TransformHttpRequestDocumentFactory.jm_getInstance_2 (JR.send this jm_getPageContext_0) (JR.send this jm_getWeblisketSession_0))))))
(define (HttpComponentView.jnew_1 _transformInfoInterface)
  (JR.clinitChain TransformInfoHttpComposite%)
  (define this (new HttpComponentView% [jclass "HttpComponentView"]))
  (HttpComponentView.jinit_1 this _transformInfoInterface)
  this)



