#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.data.tree.dom.document

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../../java/io/StringReader.rkt"
  "../../../../../../java/io/StringWriter.rkt"
  "../../../../../../java/io/Writer.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/java/characters/CharacterSetData.rkt" (CharacterSetData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/XslHelper.rkt" (XslHelper.jm_getInstance_0)])
(lazy-require ["../../../../../../org/xml/sax/InputSource.rkt" (InputSource.jnew_1)])
(provide (all-defined-out))

(define XmlDocumentHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.document.XmlDocumentHelper")
    (field [f_logUtil JR.null])
    (field [f_INDENT_NUMBER JR.null])
    (field [f_indent 0])
    (field [f_ignoreDeclaration #f])
    (define/public (jm_init_2 _indent _ignoreDeclaration)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_indent this _indent)
        (JR.set-field! f_ignoreDeclaration this _ignoreDeclaration))))
    (define/public (jm_createTransformer_2 _indent _ignoreDeclaration)
    (let ([_booleanFactory JR.null][_transformerFactory JR.null][_transformer JR.null])
      (let/ec jreturn
        (set! _booleanFactory (BooleanFactory.jm_getInstance_0))
        (set! _transformerFactory (JR.send (XslHelper.jm_getInstance_0) jm_newTransformerFactory_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "IllegalArgumentException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (JR.send _transformerFactory jm_setAttribute_2 (JR.get-field f_INDENT_NUMBER this) _indent))
        (set! _transformer (JR.send _transformerFactory jm_newTransformer_0))
        (JR.send _transformer jm_setOutputProperty_2 (OutputKeys.jstatic_ENCODING) (JR.get-field f_UTF_8 (CharacterSetData.jm_getInstance_0)))
        (JR.send _transformer jm_setOutputProperty_2 (OutputKeys.jstatic_OMIT_XML_DECLARATION) (if _ignoreDeclaration (JR.get-field f_YES _booleanFactory) (JR.get-field f_NO _booleanFactory)))
        (JR.send _transformer jm_setOutputProperty_2 (OutputKeys.jstatic_INDENT) (JR.get-field f_YES _booleanFactory))
        (jreturn _transformer))))
    (define/public (jm_createTransformer_0)
    (let ([_currentIndent JR.null][_currentIgnoreDeclaration JR.null])
      (let/ec jreturn
        (set! _currentIndent 0)
        (set! _currentIgnoreDeclaration #f)
        (JR.synchronized this (lambda () (void)
            (set! _currentIndent (JR.get-field f_indent this))
            (set! _currentIgnoreDeclaration (JR.get-field f_ignoreDeclaration this))))
        (jreturn (JR.send this jm_createTransformer_2 _currentIndent _currentIgnoreDeclaration)))))
    (define/public (jm_format_1 _xmlString)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_formatWithTransformer_2 _xmlString (JR.send this jm_createTransformer_0))))))
    (define/public (jm_formatWithTransformer_2 _xmlString _transformer)
    (let ([_src JR.null][_document JR.null][_out JR.null])
      (let/ec jreturn
        (set! _src (InputSource.jnew_1 (StringReader.jnew_1 _xmlString)))
        (set! _document (JR.send (JR.send (DocumentBuilderFactory.jm_newInstance_0) jm_newDocumentBuilder_0) jm_parse_1 _src))
        (set! _out (StringWriter.jnew_0))
        (JR.send _transformer jm_transform_2 (DOMSource.jnew_1 _document) (StreamResult.jnew_1 _out))
        (jreturn (JR.send _out jm_toString_0)))))))
(define (XmlDocumentHelper.jclassValue) XmlDocumentHelper%)
(JR.registerType "XmlDocumentHelper" XmlDocumentHelper%)

(define XmlDocumentHelper.jcell_instance 'jnone)
(define (XmlDocumentHelper.jstatic_instance)
  (when (eq? XmlDocumentHelper.jcell_instance 'jnone) (set! XmlDocumentHelper.jcell_instance (XmlDocumentHelper.jnew_0)))
  XmlDocumentHelper.jcell_instance)
(define (XmlDocumentHelper.jsetstatic_instance value) (set! XmlDocumentHelper.jcell_instance value))

(define (XmlDocumentHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_INDENT_NUMBER this "indent-number")
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 4 #t))))
(define (XmlDocumentHelper.jnew_0)
  (define this (new XmlDocumentHelper% [jclass "XmlDocumentHelper"]))
  (XmlDocumentHelper.jinit_0 this)
  this)

(define (XmlDocumentHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (XmlDocumentHelper.jstatic_instance)))))

(define (XmlDocumentHelper.jm_toString_1 _document)
    (let ([_domSource JR.null][_byteArrayOutputStream JR.null][_streamResult JR.null][_copyTransformerFactory JR.null][_copyTransformer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _domSource (DOMSource.jnew_1 _document))
            (set! _byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (set! _streamResult (StreamResult.jnew_1 _byteArrayOutputStream))
            (set! _copyTransformerFactory (JR.send (XslHelper.jm_getInstance_0) jm_newTransformerFactory_0))
            (set! _copyTransformer (JR.send _copyTransformerFactory jm_newTransformer_0))
            (JR.send _copyTransformer jm_transform_2 _domSource _streamResult)
            (jreturn (JR.send _byteArrayOutputStream jm_toString_0))))))



