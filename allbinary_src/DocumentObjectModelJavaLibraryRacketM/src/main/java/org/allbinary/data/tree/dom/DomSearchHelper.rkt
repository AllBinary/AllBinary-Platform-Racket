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
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define DomSearchHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.DomSearchHelper")))
(define (DomSearchHelper.jclassValue) DomSearchHelper%)
(JR.registerType "DomSearchHelper" DomSearchHelper%)

(define (DomSearchHelper.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DomSearchHelper.jnew_0)
  (define this (new DomSearchHelper% [jclass "DomSearchHelper"]))
  (DomSearchHelper.jinit_0 this)
  this)

(define (DomSearchHelper.jm_getNodeNoThrow_2 _nodeName _nodeList)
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
                (jreturn _node))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn JR.null))))

(define (DomSearchHelper.jm_getNode_2 _nodeName _nodeList)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNodeNoThrow_2 _nodeName _nodeList))
        (if (not (JR.null? _node))
            (begin
            (jreturn _node))
            (begin
            (raise (JR.newException "Exception" (JR.concat _nodeName " Node Not Found in search"))))))))

(define (DomSearchHelper.jm_getChildNodeList_2 _nodeName _nodeList)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNode_2 _nodeName _nodeList))
        (jreturn (JR.send _node jm_getChildNodes_0)))))

(define (DomSearchHelper.jm_getAllNodes_2 _nodeName _nodeList)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (DomSearchHelper.jm_getAllNodesNoThrow_2 _nodeName _nodeList))
        (if (JR.null? _vector)
            (begin
            (raise (JR.newException "Exception" (JR.concat _nodeName " Node Not Found in search"))))
            (begin
            (jreturn _vector))))))

(define (DomSearchHelper.jm_getAllNodesNoThrow_2 _nodeName _nodeList)
    (let ([_nodeVector JR.null][_numberOfNodes JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nodeVector (BasicArrayListD.jnew_0))
        (set! _numberOfNodes (JR.send _nodeList jm_getLength_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfNodes)
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send (JR.send _node jm_getNodeName_0) jm_compareTo_1 _nodeName) 0)
                (begin
                (JR.send _nodeVector jm_add_1 _node))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _nodeVector))))



