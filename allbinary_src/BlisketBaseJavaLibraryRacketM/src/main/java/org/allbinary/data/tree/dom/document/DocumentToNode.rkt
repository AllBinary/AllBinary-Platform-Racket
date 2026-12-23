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
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_2)])
(provide (all-defined-out))

(define DocumentToNode%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.document.DocumentToNode")))
(define (DocumentToNode.jclassValue) DocumentToNode%)
(JR.registerType "DocumentToNode" DocumentToNode%)

(define DocumentToNode.jcell_XMLROOT 'jnone)
(define (DocumentToNode.jstatic_XMLROOT)
  (when (eq? DocumentToNode.jcell_XMLROOT 'jnone) (set! DocumentToNode.jcell_XMLROOT "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"))
  DocumentToNode.jcell_XMLROOT)
(define (DocumentToNode.jsetstatic_XMLROOT value) (set! DocumentToNode.jcell_XMLROOT value))

(define DocumentToNode.jcell_XMLROOTSTART 'jnone)
(define (DocumentToNode.jstatic_XMLROOTSTART)
  (when (eq? DocumentToNode.jcell_XMLROOTSTART 'jnone) (set! DocumentToNode.jcell_XMLROOTSTART "<?xml"))
  DocumentToNode.jcell_XMLROOTSTART)
(define (DocumentToNode.jsetstatic_XMLROOTSTART value) (set! DocumentToNode.jcell_XMLROOTSTART value))

(define DocumentToNode.jcell_XMLROOTEND 'jnone)
(define (DocumentToNode.jstatic_XMLROOTEND)
  (when (eq? DocumentToNode.jcell_XMLROOTEND 'jnone) (set! DocumentToNode.jcell_XMLROOTEND "?>"))
  DocumentToNode.jcell_XMLROOTEND)
(define (DocumentToNode.jsetstatic_XMLROOTEND value) (set! DocumentToNode.jcell_XMLROOTEND value))

(define DocumentToNode.jcell_XMLJSPROOTSTART 'jnone)
(define (DocumentToNode.jstatic_XMLJSPROOTSTART)
  (when (eq? DocumentToNode.jcell_XMLJSPROOTSTART 'jnone) (set! DocumentToNode.jcell_XMLJSPROOTSTART "<jsp:root"))
  DocumentToNode.jcell_XMLJSPROOTSTART)
(define (DocumentToNode.jsetstatic_XMLJSPROOTSTART value) (set! DocumentToNode.jcell_XMLJSPROOTSTART value))

(define DocumentToNode.jcell_XMLEND 'jnone)
(define (DocumentToNode.jstatic_XMLEND)
  (when (eq? DocumentToNode.jcell_XMLEND 'jnone) (set! DocumentToNode.jcell_XMLEND ">"))
  DocumentToNode.jcell_XMLEND)
(define (DocumentToNode.jsetstatic_XMLEND value) (set! DocumentToNode.jcell_XMLEND value))

(define DocumentToNode.jcell_XMLJSPROOTENDSTART 'jnone)
(define (DocumentToNode.jstatic_XMLJSPROOTENDSTART)
  (when (eq? DocumentToNode.jcell_XMLJSPROOTENDSTART 'jnone) (set! DocumentToNode.jcell_XMLJSPROOTENDSTART "</jsp:root"))
  DocumentToNode.jcell_XMLJSPROOTENDSTART)
(define (DocumentToNode.jsetstatic_XMLJSPROOTENDSTART value) (set! DocumentToNode.jcell_XMLJSPROOTENDSTART value))

(define (DocumentToNode.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DocumentToNode.jnew_0)
  (define this (new DocumentToNode% [jclass "DocumentToNode"]))
  (DocumentToNode.jinit_0 this)
  this)

(define (DocumentToNode.jm_convertDocumentToNodeString_1 _documentString)
    (let ([_replaceXmlRoot JR.null])
      (let/ec jreturn
        (set! _documentString (DocumentToNode.jm_remove_3 _documentString (DocumentToNode.jstatic_XMLJSPROOTSTART) (DocumentToNode.jstatic_XMLEND)))
        (set! _documentString (DocumentToNode.jm_remove_3 _documentString (DocumentToNode.jstatic_XMLJSPROOTENDSTART) (DocumentToNode.jstatic_XMLEND)))
        (set! _replaceXmlRoot (Replace.jnew_2 (DocumentToNode.jstatic_XMLROOT) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (jreturn (JR.send _replaceXmlRoot jm_all_1 _documentString)))))

(define (DocumentToNode.jm_removeXmlDefinitionFromDocumentString_1 _documentString)
    (let ()
      (let/ec jreturn
        (jreturn (DocumentToNode.jm_remove_3 _documentString (DocumentToNode.jstatic_XMLROOTSTART) (DocumentToNode.jstatic_XMLROOTEND))))))

(define (DocumentToNode.jm_remove_3 _documentString _start _end)
    (let ([_startIndex JR.null][_endIndex JR.null][_startString JR.null][_resultString JR.null])
      (let/ec jreturn
        (set! _startIndex 0)
        (let/ec jbreak (let jloop () (when (not (eq? (let ([jvalue (JR.indexOf _documentString _start)]) (set! _startIndex jvalue) jvalue) (JR.i32 (- 1))))
                (let/ec jcontinue
            (when (>= _startIndex 0)
                (begin
                (set! _endIndex (JR.indexOf _documentString _end _startIndex))
                (when (>= _endIndex 0)
                    (begin
                    (set! _startString (JR.substring _documentString 0 _startIndex))
                    (set! _resultString (JR.substring _documentString (JR.i32 (+ _endIndex 1))))
                    (jreturn (JR.concat _startString _resultString))))))) (jloop))))
        (jreturn _documentString))))



