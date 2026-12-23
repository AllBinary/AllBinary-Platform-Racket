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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["./GenericProfileActionScriptOutputData.rkt" (GenericProfileActionScriptOutputData.jstatic_NAME)])
(provide (all-defined-out))

(define BasicProfileActionScriptOutputNode%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutputNode")
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfileActionScriptOutputData.jstatic_NAME)))
        (jreturn _node))))))
(define (BasicProfileActionScriptOutputNode.jclassValue) BasicProfileActionScriptOutputNode%)
(JR.registerType "BasicProfileActionScriptOutputNode" BasicProfileActionScriptOutputNode%)

(define (BasicProfileActionScriptOutputNode.jinit_1 this _node)
    (let ([_actionNode JR.null])
      (let/ec jreturn
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionScriptOutputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))))
(define (BasicProfileActionScriptOutputNode.jnew_1 _node)
  (define this (new BasicProfileActionScriptOutputNode% [jclass "BasicProfileActionScriptOutputNode"]))
  (BasicProfileActionScriptOutputNode.jinit_1 this _node)
  this)

(define (BasicProfileActionScriptOutputNode.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicProfileActionScriptOutputNode.jnew_0)
  (define this (new BasicProfileActionScriptOutputNode% [jclass "BasicProfileActionScriptOutputNode"]))
  (BasicProfileActionScriptOutputNode.jinit_0 this)
  this)



