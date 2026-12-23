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
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformDocumentInterface.rkt"))

(define TransformDocument%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.data.TransformDocument")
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
(define (TransformDocument.jclassValue) TransformDocument%)
(JR.registerType "TransformDocument" TransformDocument%)

(define (TransformDocument.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ([_allbinaryNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (JR.set-field! f_document this (DomDocumentHelper.jm_create_0))
            (set! _allbinaryNode (JR.send (JR.get-field f_document this) jm_createElement_1 "allbinary"))
            (JR.set-field! f_baseNode this _allbinaryNode)
            (JR.send (JR.get-field f_document this) jm_appendChild_1 (JR.get-field f_baseNode this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_log_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))))
(define (TransformDocument.jnew_0)
  (define this (new TransformDocument% [jclass "TransformDocument"]))
  (TransformDocument.jinit_0 this)
  this)



