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
;; package org.allbinary.logic.visual.transform.data

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./TransformDocumentInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/AcceptableResponseGenerator.rkt" (AcceptableResponseGenerator.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformDocumentInterface.rkt"))

(define TransformHttpRequestDocument%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_baseNode JR.null])
    (field [f_document JR.null])
    (define/public (jm_getBaseNode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_baseNode this)))))
    (define/public (jm_getDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_document this)))))
    (define/public (jm_log_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (if (not (JR.null? (JR.get-field f_baseNode this)))
            (begin
            (JR.send _stringBuffer jm_append_1 "BaseNode: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_baseNode this) jm_getNodeName_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Log-Error: BaseNode is Null")))
        (JR.send _stringBuffer jm_append_1 "\nDocument: ")
        (JR.send _stringBuffer jm_append_1 (XmlDocumentHelper.jm_toString_1 (JR.get-field f_document this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (TransformHttpRequestDocument.jclassValue) TransformHttpRequestDocument%)
(JR.registerType "TransformHttpRequestDocument" TransformHttpRequestDocument%)

(define TransformHttpRequestDocument.jcell_language 'jnone)
(define (TransformHttpRequestDocument.jstatic_language)
  (when (eq? TransformHttpRequestDocument.jcell_language 'jnone) (set! TransformHttpRequestDocument.jcell_language "en"))
  TransformHttpRequestDocument.jcell_language)
(define (TransformHttpRequestDocument.jsetstatic_language value) (set! TransformHttpRequestDocument.jcell_language value))

(define TransformHttpRequestDocument.jcell_local 'jnone)
(define (TransformHttpRequestDocument.jstatic_local)
  (when (eq? TransformHttpRequestDocument.jcell_local 'jnone) (set! TransformHttpRequestDocument.jcell_local "US"))
  TransformHttpRequestDocument.jcell_local)
(define (TransformHttpRequestDocument.jsetstatic_local value) (set! TransformHttpRequestDocument.jcell_local value))

(define (TransformHttpRequestDocument.jinit_2 this _pageContext _weblisketSession)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ([_contentType JR.null][_contentTypeNode JR.null][_languageTypeNode JR.null][_localTypeNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _contentType (JR.send (AcceptableResponseGenerator.jm_getInstance_0) jm_get_1 (JR.send _pageContext jm_getRequest_0)))
            (JR.set-field! f_document this (DomDocumentHelper.jm_create_0))
            (set! _contentTypeNode (JR.send (JR.get-field f_document this) jm_createElement_1 _contentType))
            (set! _languageTypeNode (JR.send (JR.get-field f_document this) jm_createElement_1 (TransformHttpRequestDocument.jstatic_language)))
            (set! _localTypeNode (JR.send (JR.get-field f_document this) jm_createElement_1 (TransformHttpRequestDocument.jstatic_local)))
            (JR.set-field! f_baseNode this _localTypeNode)
            (JR.send _languageTypeNode jm_appendChild_1 _localTypeNode)
            (JR.send _contentTypeNode jm_appendChild_1 _languageTypeNode)
            (JR.send (JR.get-field f_document this) jm_appendChild_1 _contentTypeNode)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_log_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))))
(define (TransformHttpRequestDocument.jnew_2 _pageContext _weblisketSession)
  (define this (new TransformHttpRequestDocument% [jclass "TransformHttpRequestDocument"]))
  (TransformHttpRequestDocument.jinit_2 this _pageContext _weblisketSession)
  this)

(define (TransformHttpRequestDocument.jinit_1 this _searchRequest)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ([_contentType JR.null][_contentTypeNode JR.null][_languageTypeNode JR.null][_localTypeNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _contentType (JR.send _searchRequest jm_getContentType_0))
            (JR.set-field! f_document this (DomDocumentHelper.jm_create_0))
            (set! _contentTypeNode (JR.send (JR.get-field f_document this) jm_createElement_1 _contentType))
            (set! _languageTypeNode (JR.send (JR.get-field f_document this) jm_createElement_1 (TransformHttpRequestDocument.jstatic_language)))
            (set! _localTypeNode (JR.send (JR.get-field f_document this) jm_createElement_1 (TransformHttpRequestDocument.jstatic_local)))
            (JR.set-field! f_baseNode this _localTypeNode)
            (JR.send _languageTypeNode jm_appendChild_1 _localTypeNode)
            (JR.send _contentTypeNode jm_appendChild_1 _languageTypeNode)
            (JR.send (JR.get-field f_document this) jm_appendChild_1 _contentTypeNode)))))
(define (TransformHttpRequestDocument.jnew_1 _searchRequest)
  (define this (new TransformHttpRequestDocument% [jclass "TransformHttpRequestDocument"]))
  (TransformHttpRequestDocument.jinit_1 this _searchRequest)
  this)



