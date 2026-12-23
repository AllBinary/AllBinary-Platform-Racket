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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["./GenericProfileActionScriptInputData.rkt" (GenericProfileActionScriptInputData.jstatic_NAME)])
(provide (all-defined-out))

(define BasicProfileActionScriptInputNode%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInputNode")
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfileActionScriptInputData.jstatic_NAME)))
        (jreturn _node))))))
(define (BasicProfileActionScriptInputNode.jclassValue) BasicProfileActionScriptInputNode%)
(JR.registerType "BasicProfileActionScriptInputNode" BasicProfileActionScriptInputNode%)

(define (BasicProfileActionScriptInputNode.jinit_1 this _node)
    (let ([_actionNode JR.null])
      (let/ec jreturn
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionScriptInputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))))
(define (BasicProfileActionScriptInputNode.jnew_1 _node)
  (define this (new BasicProfileActionScriptInputNode% [jclass "BasicProfileActionScriptInputNode"]))
  (BasicProfileActionScriptInputNode.jinit_1 this _node)
  this)

(define (BasicProfileActionScriptInputNode.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicProfileActionScriptInputNode.jnew_0)
  (define this (new BasicProfileActionScriptInputNode% [jclass "BasicProfileActionScriptInputNode"]))
  (BasicProfileActionScriptInputNode.jinit_0 this)
  this)



