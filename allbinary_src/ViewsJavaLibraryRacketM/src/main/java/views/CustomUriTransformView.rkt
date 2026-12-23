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
  "../org/allbinary/logic/visual/transform/TransformInterface.rkt")
(lazy-require ["../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/visual/transform/TransformInfoCustomUriTransformer.rkt" (TransformInfoCustomUriTransformer.jnew_2)])
(lazy-require ["../org/allbinary/logic/visual/transform/data/TransformDocumentFactory.rkt" (TransformDocumentFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../org/allbinary/logic/visual/transform/TransformInterface.rkt"))

(define CustomUriTransformView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.CustomUriTransformView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_transformInfoInterface JR.null])
    (field [f_transformDocumentInterface JR.null])
    (field [f_NO_TYPE 0])
    (define/public (jm_getTypeId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NO_TYPE this)))))
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformInfoInterface this)))))
    (define/public (jm_setTransformInfoInterface_1 _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface))))
    (define/public (jm_getTransformDocumentInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformDocumentInterface this)))))
    (define/public (jm_setTransformDocumentInterface_1 _transformDocumentInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformDocumentInterface this _transformDocumentInterface))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_transformDocumentInterface this) jm_getDoc_0)))))
    (define/public (jm_getDoc_0)
    (let ([_document JR.null][_dataNode JR.null])
      (let/ec jreturn
        (set! _document (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getDataDocument_0))
        (set! _dataNode (JR.send (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0) jm_importNode_2 (JR.send _document jm_getFirstChild_0) #t))
        (when (not (JR.null? _dataNode))
            (begin
            (JR.send (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getBaseNode_0) jm_appendChild_1 _dataNode)))
        (jreturn (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0)))))
    (define/public (jm_view_0)
    (let ([_success JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (set! _success (XmlDocumentHelper.jm_toString_1 (JR.send this jm_getDoc_0)))
            (set! _result (JR.send (TransformInfoCustomUriTransformer.jnew_2 (JR.get-field f_abeClientInformation this) (JR.send this jm_getTransformInfoInterface_0)) jm_translate_1 _success))
            (jreturn _result)))))))
(define (CustomUriTransformView.jclassValue) CustomUriTransformView%)
(JR.registerType "CustomUriTransformView" CustomUriTransformView%)

(define (CustomUriTransformView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    (set-field! f_NO_TYPE this 0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.send this jm_setTransformInfoInterface_1 _transformInfoInterface)
        (JR.send this jm_setTransformDocumentInterface_1 (TransformDocumentFactory.jm_getInstance_0)))))
(define (CustomUriTransformView.jnew_1 _transformInfoInterface)
  (define this (new CustomUriTransformView% [jclass "CustomUriTransformView"]))
  (CustomUriTransformView.jinit_1 this _transformInfoInterface)
  this)



