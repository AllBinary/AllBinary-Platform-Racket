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
;; package org.allbinary.logic.visual.transform

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/InputStream.rkt"
  "../../../../../java/io/StringBufferInputStream.rkt"
  "./BasicTransformerInterface.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/XslHelper.rkt" (XslHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorFactory.rkt" (TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTransformerInterface.rkt"))

(define AbTransformer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.AbTransformer")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_transformInfoInterface JR.null])
    (field [f_inputStream JR.null])
    (field [f_uriResolver JR.null])
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformInfoInterface this)))))
    (define/public (jm_setInputStream_1 _inputStream)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputStream this _inputStream))))
    (define/public (jm_setURIResolver_1 _uriResolver)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_uriResolver this _uriResolver))))
    (define/public (jm_getInputStream_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputStream this)))))
    (define/public (jm_getURIResolver_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_uriResolver this)))))
    (define/public (jm_getStreamSource_0)
    (let ()
      (let/ec jreturn
        (jreturn (StreamSource.jnew_1 (JR.send this jm_getInputStream_0))))))
    (define/public (jm_translate_1 _xmlDocumentStr)
    (let ([_result JR.null][_transformInfoObjectConfigGeneratorInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.get-field f_transformInfoInterface this) jm_log_0) this "translate(document)" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XMLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "xml: \n" _xmlDocumentStr) this "translate(String xmlDocumentStr)")))
            (when (JR.null? (JR.send this jm_getURIResolver_0))
                (begin
                (raise (JR.newException "Exception" "No URIResolver"))))
            (set! _result (JR.send (XslHelper.jm_getInstance_0) jm_translate_3 (JR.send this jm_getURIResolver_0) (StreamSource.jnew_1 (JR.send this jm_getInputStream_0)) (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 _xmlDocumentStr))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "translated xml: " _result) this "translate(String xmlDocumentStr)")))
            (set! _transformInfoObjectConfigGeneratorInterface (JR.send (TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0) jm_getInstance_1 (JR.send this jm_getTransformInfoInterface_0)))
            (jreturn (JR.send _transformInfoObjectConfigGeneratorInterface jm_process_1 _result))))))))
(define (AbTransformer.jclassValue) AbTransformer%)
(JR.registerType "AbTransformer" AbTransformer%)

(define (AbTransformer.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface))))
(define (AbTransformer.jnew_1 _transformInfoInterface)
  (define this (new AbTransformer% [jclass "AbTransformer"]))
  (AbTransformer.jinit_1 this _transformInfoInterface)
  this)



