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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/w3c/dom/Node.rkt" (Node.jstatic_ELEMENT_NODE Node.jstatic_TEXT_NODE)])
(lazy-require ["./DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(provide (all-defined-out))

(define DomNodeHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.DomNodeHelper")))
(define (DomNodeHelper.jclassValue) DomNodeHelper%)
(JR.registerType "DomNodeHelper" DomNodeHelper%)

(define (DomNodeHelper.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DomNodeHelper.jnew_0)
  (define this (new DomNodeHelper% [jclass "DomNodeHelper"]))
  (DomNodeHelper.jinit_0 this)
  this)

(define (DomNodeHelper.jm_getFirstChildElement_1 _parentNode)
    (let ([_node JR.null][_nodeList JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (JR.send _parentNode jm_getFirstChild_0))
        (when (and (not (JR.null? _node)) (not (eq? (JR.send _node jm_getNodeType_0) (Node.jstatic_ELEMENT_NODE))))
            (begin
            (set! _nodeList (JR.send _parentNode jm_getChildNodes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _node (JR.send _nodeList jm_item_1 _index))
                (when (eq? (JR.send _node jm_getNodeType_0) 1)
                    (begin
                    (jbreak (void)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _node))))

(define (DomNodeHelper.jm_getTextNodeValue_1 _node)
    (let ([_nodeTextNode JR.null])
      (let/ec jreturn
        (set! _nodeTextNode (JR.send _node jm_getFirstChild_0))
        (if (not (JR.null? _nodeTextNode))
            (begin
            (jreturn (JR.send _nodeTextNode jm_getNodeValue_0)))
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))

(define (DomNodeHelper.jm_getTextNodeValue_2 _nodeName _nodeList)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNode_2 _nodeName _nodeList))
        (jreturn (DomNodeHelper.jm_getTextNodeValue_1 _node)))))

(define (DomNodeHelper.jm_getTextNodesValue_1 _node)
    (let ([_stringBuffer JR.null][_nodeList JR.null][_nodeTextNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _nodeTextNode (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send _nodeTextNode jm_getNodeType_0) (Node.jstatic_TEXT_NODE))
                (begin
                (when (not (JR.null? _nodeTextNode))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.send _nodeTextNode jm_getNodeValue_0)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



