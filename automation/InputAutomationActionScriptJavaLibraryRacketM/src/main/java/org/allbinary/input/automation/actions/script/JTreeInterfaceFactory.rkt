#lang racket/base
;; 
;; To change this license header, choose License Headers in Project Properties. 
;; To change this template file, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.input.automation.actions.script

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define JTreeInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory")
    (field [f_jTreeInterface JR.null])
    (define/public (jm_set_1 _jTreeInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jTreeInterface this _jTreeInterface))))
    (define/public (jm_getJTreeInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_jTreeInterface this)))))))
(define (JTreeInterfaceFactory.jclassValue) JTreeInterfaceFactory%)
(JR.registerType "JTreeInterfaceFactory" JTreeInterfaceFactory%)

(define JTreeInterfaceFactory.jcell_instance 'jnone)
(define (JTreeInterfaceFactory.jstatic_instance)
  (when (eq? JTreeInterfaceFactory.jcell_instance 'jnone) (set! JTreeInterfaceFactory.jcell_instance (JTreeInterfaceFactory.jnew_0)))
  JTreeInterfaceFactory.jcell_instance)
(define (JTreeInterfaceFactory.jsetstatic_instance value) (set! JTreeInterfaceFactory.jcell_instance value))

(define (JTreeInterfaceFactory.jinit_0 this)
    
  (void))
(define (JTreeInterfaceFactory.jnew_0)
  (define this (new JTreeInterfaceFactory% [jclass "JTreeInterfaceFactory"]))
  (JTreeInterfaceFactory.jinit_0 this)
  this)

(define (JTreeInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JTreeInterfaceFactory.jstatic_instance)))))



