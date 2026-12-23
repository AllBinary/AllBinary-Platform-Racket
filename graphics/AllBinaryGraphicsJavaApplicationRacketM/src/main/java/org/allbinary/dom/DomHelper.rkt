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
;; package org.allbinary.dom

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/ByteArrayOutputStream.rkt"
  "../../../java/io/File.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/w3c/dom/Node.rkt" (Node.jstatic_TEXT_NODE)])
(provide (all-defined-out))

(define DomHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.dom.DomHelper")
    (field [f_logUtil JR.null])
    (define/public (jm_createDocument_0)
    (let ([_factory JR.null][_builder JR.null][_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn JR.null)))])
            (set! _factory (DocumentBuilderFactory.jm_newInstance_0))
            (set! _builder (JR.send _factory jm_newDocumentBuilder_0))
            (set! _document (JR.send _builder jm_newDocument_0))
            (jreturn _document)))))
    (define/public (jm_createDocument_1 _xmlFile)
    (let ([_factory JR.null][_builder JR.null][_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _factory (DocumentBuilderFactory.jm_newInstance_0))
            (set! _builder (JR.send _factory jm_newDocumentBuilder_0))
            (set! _document (JR.send _builder jm_parse_1 _xmlFile))
            (jreturn _document)))))
    (define/public (jm_toString_1 _document)
    (let ([_domSource JR.null][_byteArrayOutputStream JR.null][_streamResult JR.null][_copyTransformerFactory JR.null][_copyTransformer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _domSource (DOMSource.jnew_1 _document))
            (set! _byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (set! _streamResult (StreamResult.jnew_1 _byteArrayOutputStream))
            (set! _copyTransformerFactory (TransformerFactory.jm_newInstance_0))
            (set! _copyTransformer (JR.send _copyTransformerFactory jm_newTransformer_0))
            (JR.send _copyTransformer jm_transform_2 _domSource _streamResult)
            (jreturn (JR.send _byteArrayOutputStream jm_toString_0))))))
    (define/public (jm_save_2 _file _document)
    (let ([_copyTransformerFactory JR.null][_copyTransformer JR.null][_domSource JR.null][_streamResult JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _copyTransformerFactory (TransformerFactory.jm_newInstance_0))
            (set! _copyTransformer (JR.send _copyTransformerFactory jm_newTransformer_0))
            (set! _domSource (DOMSource.jnew_1 _document))
            (JR.send _file jm_createNewFile_0)
            (set! _streamResult (StreamResult.jnew_1 _file))
            (JR.send _copyTransformer jm_transform_2 _domSource _streamResult)))))
    (define/public (jm_getChildNodeList_2 _nodeName _nodeList)
    (let ([_numberOfNodes JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (set! _numberOfNodes (JR.send _nodeList jm_getLength_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfNodes)
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send (JR.send _node jm_getNodeName_0) jm_compareTo_1 _nodeName) 0)
                (begin
                (jreturn (JR.send _node jm_getChildNodes_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.concat _nodeName " Node Not Found"))))))
    (define/public (jm_getChildrenWithoutTextNodes_2 _nodeName _nodeList)
    (let ([_list JR.null][_childNodeList JR.null][_numberOfChildren JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (BasicArrayListD.jnew_0))
        (set! _childNodeList (JR.send this jm_getChildNodeList_2 _nodeName _nodeList))
        (set! _numberOfChildren (JR.send _childNodeList jm_getLength_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfChildren)
                (let/ec jcontinue
            (set! _node (JR.send _childNodeList jm_item_1 _index))
            (when (not (eq? (JR.send _node jm_getNodeType_0) (Node.jstatic_TEXT_NODE)))
                (begin
                (JR.send _list jm_add_1 _node))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _list))))
    (define/public (jm_getWithoutTextNodes_1 _nodeList)
    (let ([_list JR.null][_numberOfChildren JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (BasicArrayListD.jnew_0))
        (set! _numberOfChildren (JR.send _nodeList jm_getLength_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfChildren)
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_item_1 _index))
            (when (not (eq? (JR.send _node jm_getNodeType_0) (Node.jstatic_TEXT_NODE)))
                (begin
                (JR.send _list jm_add_1 _node))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _list))))
    (define/public (jm_searchNodeList_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (JR.namedInstance? jp2 "NodeList"))
         ((lambda (_nodeName _nodeList)
    (let ([_numberOfNodes JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (set! _numberOfNodes (JR.send _nodeList jm_getLength_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfNodes)
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_item_1 _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "NodeName: " (JR.str (JR.send _node jm_getNodeName_0))) this "searchNodeList")
            (when (eq? (JR.send (JR.send _node jm_getNodeName_0) jm_compareTo_1 _nodeName) 0)
                (begin
                (jreturn _node))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.concat _nodeName " Node Not Found in search")))))) jp1 jp2)]
        [else
         ((lambda (_nodeName _nodeList)
    (let ([_numberOfNodes JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (set! _numberOfNodes (JR.send _nodeList jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfNodes)
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_get_1 _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "NodeName: " (JR.str (JR.send _node jm_getNodeName_0))) this "searchNodeList")
            (when (eq? (JR.send (JR.send _node jm_getNodeName_0) jm_compareTo_1 _nodeName) 0)
                (begin
                (jreturn _node))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.concat _nodeName " Node Not Found in search")))))) jp1 jp2)]))))
(define (DomHelper.jclassValue) DomHelper%)
(JR.registerType "DomHelper" DomHelper%)

(define DomHelper.jcell_instance 'jnone)
(define (DomHelper.jstatic_instance)
  (when (eq? DomHelper.jcell_instance 'jnone) (set! DomHelper.jcell_instance (DomHelper.jnew_0)))
  DomHelper.jcell_instance)
(define (DomHelper.jsetstatic_instance value) (set! DomHelper.jcell_instance value))

(define (DomHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (DomHelper.jnew_0)
  (define this (new DomHelper% [jclass "DomHelper"]))
  (DomHelper.jinit_0 this)
  this)

(define (DomHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DomHelper.jstatic_instance)))))



