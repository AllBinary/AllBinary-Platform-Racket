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
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/BasicProfileActionScriptProcessor.rkt"
  "./ProfileActionScriptOutputInterface.rkt")
(lazy-require ["./GenericProfileActionScriptOutputData.rkt" (GenericProfileActionScriptOutputData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/BasicProfileActionScriptProcessor.rkt"))
(provide (all-from-out "./ProfileActionScriptOutputInterface.rkt"))

(define BasicProfileActionScriptOutput%
  (class BasicProfileActionScriptProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput")
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfileActionScriptOutputData.jstatic_NAME)))
        (jreturn _node))))))
(define (BasicProfileActionScriptOutput.jclassValue) BasicProfileActionScriptOutput%)
(JR.registerType "BasicProfileActionScriptOutput" BasicProfileActionScriptOutput%)

(JR.registerClass! BasicProfileActionScriptOutput% BasicProfileActionScriptProcessor% #f)

(define (BasicProfileActionScriptOutput.jinit_2 this _label _node)
  (BasicProfileActionScriptProcessor.jinit_2 this _label _node)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicProfileActionScriptOutput.jnew_2 _label _node)
  (JR.clinitChain BasicProfileActionScriptProcessor%)
  (define this (new BasicProfileActionScriptOutput% [jclass "BasicProfileActionScriptOutput"]))
  (BasicProfileActionScriptOutput.jinit_2 this _label _node)
  this)

(define (BasicProfileActionScriptOutput.jinit_1 this _label)
  (BasicProfileActionScriptProcessor.jinit_1 this _label)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicProfileActionScriptOutput.jnew_1 _label)
  (JR.clinitChain BasicProfileActionScriptProcessor%)
  (define this (new BasicProfileActionScriptOutput% [jclass "BasicProfileActionScriptOutput"]))
  (BasicProfileActionScriptOutput.jinit_1 this _label)
  this)



