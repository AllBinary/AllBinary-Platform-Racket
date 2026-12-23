#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.input.automation.actions.script

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define JTreeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.JTreeInterface")
    (define/public (jm_updateJTree_0)
      (raise (JR.newException "AbstractMethodError" "updateJTree")))
    (define/public (jm_getActionScriptJTree_0)
      (raise (JR.newException "AbstractMethodError" "getActionScriptJTree")))))
(define (JTreeInterface.jclassValue) JTreeInterface%)
(JR.registerType "JTreeInterface" JTreeInterface%)

(define (JTreeInterface.jinit_0 this)
  (void))
(define (JTreeInterface.jnew_0)
  (define this (new JTreeInterface% [jclass "JTreeInterface"]))
  (JTreeInterface.jinit_0 this)
  this)



