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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../java/io/File.rkt"
  "../../../../../java/io/OutputStream.rkt"
  "../../../../../java/io/StringBufferInputStream.rkt"
  "../../../../../java/util/Objects.rkt"
  "../../../../../java/util/concurrent/Callable.rkt"
  "../../../../../java/util/function/Supplier.rkt"
  "../../../../../java/lang/System.rkt"
  "../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(provide (all-defined-out))

;import org.allbinary.data.tree.dom.document.DomDocumentHelper;
(define XslHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.XslHelper")
    (field [f_processor JR.null])
    (define/public (jm_getProcessor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_processor this)))))
    (define/public (jm_setProcessor_1 _processor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_processor this (Objects.jm_requireNonNull_1 _processor)))))
    (define/public (jm_newTransformerFactory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_processor this) jm_newTransformerFactory_0)))))
    (define/public (jm_translate_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "StreamSource") (JR.namedInstance? jp2 "StreamSource") (JR.namedInstance? jp3 "StreamResult"))
         ((lambda (_xsltStreamSource _xmlStreamSource _streamResult)
    (let ([_transformerFactory JR.null][_transformer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _transformerFactory (JR.send this jm_newTransformerFactory_0))
            (set! _transformer (JR.send _transformerFactory jm_newTransformer_1 _xsltStreamSource))
            (JR.send _transformer jm_transform_2 _xmlStreamSource _streamResult)
            (jreturn (JR.send _streamResult jm_getOutputStream_0)))))) jp1 jp2 jp3)]
        [else
         ((lambda (_resolver _xsltStreamSource _xmlStreamSource)
    (let ([_outputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (jreturn (JR.send (JR.send this jm_translate_4 _resolver _xsltStreamSource _xmlStreamSource (StreamResult.jnew_1 _outputStream)) jm_toString_0)))))) jp1 jp2 jp3)]))
    (define/public (jm_translate_4 _resolver _xsltStreamSource _xmlStreamSource _streamResult)
    (let ([_tFactory JR.null][_transformer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _tFactory (JR.send this jm_newTransformerFactory_0))
            (JR.send _tFactory jm_setURIResolver_1 _resolver)
            (set! _transformer (JR.send _tFactory jm_newTransformer_1 _xsltStreamSource))
            (JR.send _transformer jm_transform_2 _xmlStreamSource _streamResult)
            (jreturn (JR.send _streamResult jm_getOutputStream_0))))))
    (define/public (jm_translateTemplate_2 _templates _xmlStreamSource)
    (let ([_outputStream JR.null][_streamResult JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (set! _streamResult (StreamResult.jnew_1 _outputStream))
            (JR.send (JR.send _templates jm_newTransformer_0) jm_transform_2 _xmlStreamSource _streamResult)
            (jreturn (JR.toString (JR.send _streamResult jm_getOutputStream_0)))))))
    (define/public (jm_translate_2 jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "StreamSource") (JR.namedInstance? jp2 "Document"))
         ((lambda (_xsltStreamSource _xmlDocument)
    (let ([_outputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (jreturn (JR.send (JR.send this jm_translate_3 _xsltStreamSource (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 (XmlDocumentHelper.jm_toString_1 _xmlDocument))) (StreamResult.jnew_1 _outputStream)) jm_toString_0)))))) jp1 jp2)]
        [else
         ((lambda (_xsltStreamSource _xmlStreamSource)
    (let ([_outputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (jreturn (JR.send (JR.send this jm_translate_3 _xsltStreamSource _xmlStreamSource (StreamResult.jnew_1 _outputStream)) jm_toString_0)))))) jp1 jp2)]))
    (define/public (jm_export_3 _outputFile _xsltFilePath _xmlDocument)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.send _outputFile jm_createNewFile_0)
            (JR.send this jm_translate_3 (StreamSource.jnew_1 _xsltFilePath) (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 (XmlDocumentHelper.jm_toString_1 _xmlDocument))) (StreamResult.jnew_1 _outputFile))))))))
(define (XslHelper.jclassValue) XslHelper%)
(JR.registerType "XslHelper" XslHelper%)

(define XslHelper.jcell_instance 'jnone)
(define (XslHelper.jstatic_instance)
  (when (eq? XslHelper.jcell_instance 'jnone) (set! XslHelper.jcell_instance (XslHelper.jnew_0)))
  XslHelper.jcell_instance)
(define (XslHelper.jsetstatic_instance value) (set! XslHelper.jcell_instance value))

(define (XslHelper.jinit_0 this)
    (set-field! f_processor this (XslHelper_Processor.jstatic_JAXP))
    (let ()
      (let/ec jreturn (void))))
(define (XslHelper.jnew_0)
  (define this (new XslHelper% [jclass "XslHelper"]))
  (XslHelper.jinit_0 this)
  this)

(define (XslHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (XslHelper.jstatic_instance)))))

(define XslHelper_Processor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.XslHelper_Processor")
    (field [f_name JR.null])
    (field [f_factory JR.null])
    (define/public (jm_newTransformerFactory_0)
    (let ()
      (let/ec jreturn
            (jreturn (JR.send (JR.get-field f_factory this) jm_get_0)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_name this)))))))
(define (XslHelper_Processor.jclassValue) XslHelper_Processor%)
(JR.registerType "XslHelper_Processor" XslHelper_Processor%)

(define XslHelper_Processor.jcell_QUIXSLT_FACTORY_PROPERTY 'jnone)
(define (XslHelper_Processor.jstatic_QUIXSLT_FACTORY_PROPERTY)
  (when (eq? XslHelper_Processor.jcell_QUIXSLT_FACTORY_PROPERTY 'jnone) (set! XslHelper_Processor.jcell_QUIXSLT_FACTORY_PROPERTY "allbinary.xslt.quixslt.factory"))
  XslHelper_Processor.jcell_QUIXSLT_FACTORY_PROPERTY)
(define (XslHelper_Processor.jsetstatic_QUIXSLT_FACTORY_PROPERTY value) (set! XslHelper_Processor.jcell_QUIXSLT_FACTORY_PROPERTY value))

(define XslHelper_Processor.jcell_GAE 'jnone)
(define (XslHelper_Processor.jstatic_GAE)
  (when (eq? XslHelper_Processor.jcell_GAE 'jnone) (set! XslHelper_Processor.jcell_GAE (XslHelper_Processor.jm_named_2 "GAE" "org.apache.xalan.processor.TransformerFactoryImpl")))
  XslHelper_Processor.jcell_GAE)
(define (XslHelper_Processor.jsetstatic_GAE value) (set! XslHelper_Processor.jcell_GAE value))

(define XslHelper_Processor.jcell_JAXP 'jnone)
(define (XslHelper_Processor.jstatic_JAXP)
  (when (eq? XslHelper_Processor.jcell_JAXP 'jnone) (set! XslHelper_Processor.jcell_JAXP (XslHelper_Processor.jnew_2 "JAXP" (JR.methodRefUnbound "newInstance"))))
  XslHelper_Processor.jcell_JAXP)
(define (XslHelper_Processor.jsetstatic_JAXP value) (set! XslHelper_Processor.jcell_JAXP value))

(define XslHelper_Processor.jcell_JDK_XSLTC 'jnone)
(define (XslHelper_Processor.jstatic_JDK_XSLTC)
  (when (eq? XslHelper_Processor.jcell_JDK_XSLTC 'jnone) (set! XslHelper_Processor.jcell_JDK_XSLTC (XslHelper_Processor.jm_named_2 "JDK_XSLTC" "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl")))
  XslHelper_Processor.jcell_JDK_XSLTC)
(define (XslHelper_Processor.jsetstatic_JDK_XSLTC value) (set! XslHelper_Processor.jcell_JDK_XSLTC value))

(define XslHelper_Processor.jcell_SAXON 'jnone)
(define (XslHelper_Processor.jstatic_SAXON)
  (when (eq? XslHelper_Processor.jcell_SAXON 'jnone) (set! XslHelper_Processor.jcell_SAXON (XslHelper_Processor.jm_named_2 "SAXON" "net.sf.saxon.TransformerFactoryImpl")))
  XslHelper_Processor.jcell_SAXON)
(define (XslHelper_Processor.jsetstatic_SAXON value) (set! XslHelper_Processor.jcell_SAXON value))

(define XslHelper_Processor.jcell_XALAN 'jnone)
(define (XslHelper_Processor.jstatic_XALAN)
  (when (eq? XslHelper_Processor.jcell_XALAN 'jnone) (set! XslHelper_Processor.jcell_XALAN (XslHelper_Processor.jm_named_2 "XALAN" "org.apache.xalan.xsltc.trax.TransformerFactoryImpl")))
  XslHelper_Processor.jcell_XALAN)
(define (XslHelper_Processor.jsetstatic_XALAN value) (set! XslHelper_Processor.jcell_XALAN value))

(define XslHelper_Processor.jcell_QUIXSLT 'jnone)
(define (XslHelper_Processor.jstatic_QUIXSLT)
  (when (eq? XslHelper_Processor.jcell_QUIXSLT 'jnone) (set! XslHelper_Processor.jcell_QUIXSLT (XslHelper_Processor.jnew_2 "QUIXSLT" (case-lambda [() (XslHelper_Processor.jm_newQuiXsltFactory_0)]))))
  XslHelper_Processor.jcell_QUIXSLT)
(define (XslHelper_Processor.jsetstatic_QUIXSLT value) (set! XslHelper_Processor.jcell_QUIXSLT value))

(define (XslHelper_Processor.jinit_2 this _name _factory)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_name this _name)
            (JR.set-field! f_factory this _factory))))
(define (XslHelper_Processor.jnew_2 _name _factory)
  (define this (new XslHelper_Processor% [jclass "XslHelper_Processor"]))
  (XslHelper_Processor.jinit_2 this _name _factory)
  this)

(define (XslHelper_Processor.jm_named_2 _name _factoryClass)
    (let ()
      (let/ec jreturn
            (jreturn (XslHelper_Processor.jnew_2 _name (lambda () (XslHelper_Processor.jm_loadFactory_1 _factoryClass)))))))

(define (XslHelper_Processor.jm_loadFactory_1 _factoryClass)
    (let ()
      (let/ec jreturn
            (jreturn (TransformerFactory.jm_newInstance_2 _factoryClass (JR.send (Thread.jm_currentThread_0) jm_getContextClassLoader_0))))))

(define (XslHelper_Processor.jm_newQuiXsltFactory_0)
    (let ([_factoryClass JR.null])
      (let/ec jreturn
            (set! _factoryClass (JR.send (System.jm_getProperty_2 (XslHelper_Processor.jstatic_QUIXSLT_FACTORY_PROPERTY) "") jm_trim_0))
            (when (= (string-length _factoryClass) 0)
                (begin
                (raise (TransformerFactoryConfigurationError.jnew_1 (JR.concat (JR.concat "QuiXSLT requires a JAXP adapter on the classpath. Set " (XslHelper_Processor.jstatic_QUIXSLT_FACTORY_PROPERTY)) " to its TransformerFactory class name.")))))
            (jreturn (XslHelper_Processor.jm_loadFactory_1 _factoryClass)))))


; Caches a single stylesheet and recompiles it when the selected processor changes. 
(define XslHelper_TemplatesCache%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.XslHelper_TemplatesCache")
    (field [f_resolver JR.null])
    (field [f_processor JR.null])
    (field [f_templates JR.null])
    (define/public (jm_get_1 _stylesheet)
    (let ([_selected JR.null][_factory JR.null])
      (let/ec jreturn
            (set! _selected (JR.send (XslHelper.jm_getInstance_0) jm_getProcessor_0))
            (when (or (JR.null? (JR.get-field f_templates this)) (not (eq? (JR.get-field f_processor this) _selected)))
                (begin
                (set! _factory (JR.send _selected jm_newTransformerFactory_0))
                (JR.send _factory jm_setURIResolver_1 (JR.get-field f_resolver this))
                (JR.set-field! f_templates this (JR.send _factory jm_newTemplates_1 (JR.send _stylesheet jm_call_0)))
                (JR.set-field! f_processor this _selected)))
            (jreturn (JR.get-field f_templates this)))))))
(define (XslHelper_TemplatesCache.jclassValue) XslHelper_TemplatesCache%)
(JR.registerType "XslHelper_TemplatesCache" XslHelper_TemplatesCache%)

(define (XslHelper_TemplatesCache.jinit_1 this _resolver)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_resolver this _resolver))))
(define (XslHelper_TemplatesCache.jnew_1 _resolver)
  (define this (new XslHelper_TemplatesCache% [jclass "XslHelper_TemplatesCache"]))
  (XslHelper_TemplatesCache.jinit_1 this _resolver)
  this)




