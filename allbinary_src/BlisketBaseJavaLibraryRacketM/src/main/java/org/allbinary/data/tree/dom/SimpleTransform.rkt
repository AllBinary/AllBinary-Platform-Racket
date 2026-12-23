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
  "../../../../../java/io/StringBufferInputStream.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileLocalInputStream.rkt" (AbFileLocalInputStream.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["./XslHelper.rkt" (XslHelper.jm_getInstance_0)])
(provide (all-defined-out))

(define SimpleTransform%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.SimpleTransform")
    (field [f_xsltFilePath JR.null])
    (field [f_dataFilePath JR.null])
    (define/public (jm_transform_0)
    (let ([_inputStream JR.null][_document JR.null][_result JR.null])
      (let/ec jreturn
        (set! _inputStream (AbFileLocalInputStream.jnew_1 (AbFile.jm_createAbFileFromAbPath_1 (JR.get-field f_xsltFilePath this))))
        (set! _document (DomDocumentHelper.jm_create_1 (AbFileLocalInputStream.jnew_1 (AbFile.jm_createAbFileFromAbPath_1 (JR.get-field f_dataFilePath this)))))
        (set! _result (JR.send (XslHelper.jm_getInstance_0) jm_translate_2 (StreamSource.jnew_1 _inputStream) (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 (XmlDocumentHelper.jm_toString_1 _document)))))
        (jreturn _result))))))
(define (SimpleTransform.jclassValue) SimpleTransform%)
(JR.registerType "SimpleTransform" SimpleTransform%)

(define (SimpleTransform.jinit_2 this _xsltFilePath _dataFilePath)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_xsltFilePath this _xsltFilePath)
        (JR.set-field! f_dataFilePath this _dataFilePath))))
(define (SimpleTransform.jnew_2 _xsltFilePath _dataFilePath)
  (define this (new SimpleTransform% [jclass "SimpleTransform"]))
  (SimpleTransform.jinit_2 this _xsltFilePath _dataFilePath)
  this)



