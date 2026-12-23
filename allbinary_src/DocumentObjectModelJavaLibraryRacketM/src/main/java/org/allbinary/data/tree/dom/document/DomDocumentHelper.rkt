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
;; package org.allbinary.data.tree.dom.document

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/InputStream.rkt"
  "../../../../../../java/io/StringBufferInputStream.rkt"
  "../../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define DomDocumentHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.document.DomDocumentHelper")))
(define (DomDocumentHelper.jclassValue) DomDocumentHelper%)
(JR.registerType "DomDocumentHelper" DomDocumentHelper%)

(define (DomDocumentHelper.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DomDocumentHelper.jnew_0)
  (define this (new DomDocumentHelper% [jclass "DomDocumentHelper"]))
  (DomDocumentHelper.jinit_0 this)
  this)

(define (DomDocumentHelper.jm_init_0)
    (let ([_commonPhoneStrings JR.null][_LIMIT JR.null])
      (let/ec jreturn
        (set! _commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (System.jm_setProperty_2 "jdk.xml.maxElementDepth" (JR.get-field f_ZERO _commonPhoneStrings))
        (System.jm_setProperty_2 "jdk.xml.xpathExprOpLimit" (JR.get-field f_ZERO _commonPhoneStrings))
        (System.jm_setProperty_2 "jdk.xml.xpathTotalOpLimit" (JR.get-field f_ZERO _commonPhoneStrings))
        (set! _LIMIT "500000")
        (System.jm_setProperty_2 "jdk.xml.maxGeneralEntitySizeLimit" _LIMIT)
        (System.jm_setProperty_2 "jdk.xml.totalEntitySizeLimit" _LIMIT))))

(define (DomDocumentHelper.jm_create_0)
    (let ([_factory JR.null][_builder JR.null][_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn JR.null)))])
            (set! _factory (DocumentBuilderFactory.jm_newInstance_0))
            (set! _builder (JR.send _factory jm_newDocumentBuilder_0))
            (set! _document (JR.send _builder jm_newDocument_0))
            (jreturn _document)))))

(define (DomDocumentHelper.jm_create_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_xmlString)
    (let ([_factory JR.null][_builder JR.null][_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _factory (DocumentBuilderFactory.jm_newInstance_0))
            (set! _builder (JR.send _factory jm_newDocumentBuilder_0))
            (set! _document (JR.send _builder jm_parse_1 (StringBufferInputStream.jnew_1 _xmlString)))
            (jreturn _document))))) jp1)]
        [else
         ((lambda (_inputStream)
    (let ([_factory JR.null][_builder JR.null][_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _factory (DocumentBuilderFactory.jm_newInstance_0))
            (set! _builder (JR.send _factory jm_newDocumentBuilder_0))
            (set! _document (JR.send _builder jm_parse_1 _inputStream))
            (jreturn _document))))) jp1)]))



