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
(lazy-require ["./DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(provide (all-defined-out))

(define DomNodeListHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.DomNodeListHelper")))
(define (DomNodeListHelper.jclassValue) DomNodeListHelper%)
(JR.registerType "DomNodeListHelper" DomNodeListHelper%)

(define (DomNodeListHelper.jinit_0 this)
  (void))
(define (DomNodeListHelper.jnew_0)
  (define this (new DomNodeListHelper% [jclass "DomNodeListHelper"]))
  (DomNodeListHelper.jinit_0 this)
  this)

(define (DomNodeListHelper.jm_getVector_1 _nodeList)
    (let ([_vector JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (set! _size (JR.send _nodeList jm_getLength_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _vector jm_add_1 (DomNodeHelper.jm_getTextNodeValue_1 (JR.send _nodeList jm_item_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _vector))))



