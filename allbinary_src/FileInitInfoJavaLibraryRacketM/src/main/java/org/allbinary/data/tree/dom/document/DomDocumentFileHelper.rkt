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
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/io/AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["./DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(provide (all-defined-out))

(define DomDocumentFileHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.document.DomDocumentFileHelper")))
(define (DomDocumentFileHelper.jclassValue) DomDocumentFileHelper%)
(JR.registerType "DomDocumentFileHelper" DomDocumentFileHelper%)

(define (DomDocumentFileHelper.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DomDocumentFileHelper.jnew_0)
  (define this (new DomDocumentFileHelper% [jclass "DomDocumentFileHelper"]))
  (DomDocumentFileHelper.jinit_0 this)
  this)

(define (DomDocumentFileHelper.jm_createDocument_1 _xmlFile)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (jreturn (DomDocumentHelper.jm_create_1 (AbFileInputStream.jm_createFromAbFile_1 _xmlFile)))))))

(define (DomDocumentFileHelper.jm_save_2 _file _document)
    (let ([_dataOutputStream JR.null][_copyTransformerFactory JR.null][_copyTransformer JR.null][_domSource JR.null][_streamResult JR.null])
      (let/ec jreturn
        (set! _dataOutputStream JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _copyTransformerFactory (TransformerFactory.jm_newInstance_0))
            (set! _copyTransformer (JR.send _copyTransformerFactory jm_newTransformer_0))
            (set! _domSource (DOMSource.jnew_1 _document))
            (when (JR.send _file jm_isFile_0)
                (begin
                (JR.send _file jm_delete_0)))
            (JR.send _file jm_createNewFile_0)
            (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _file))
            (set! _streamResult (StreamResult.jnew_1 _dataOutputStream))
            (JR.send _copyTransformer jm_transform_2 _domSource _streamResult)
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataOutputStream))))))



