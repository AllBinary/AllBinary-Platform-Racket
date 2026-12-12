#lang racket/base
;; 
;; To change this license header, choose License Headers in Project Properties. 
;; To change this template file, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TouchButtonResource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonResource")
    (field [f_RESOURCE JR.null])
    (field [f_HINT JR.null])))
(define (TouchButtonResource.jclassValue) TouchButtonResource%)
(JR.registerType "TouchButtonResource" TouchButtonResource%)

(define (TouchButtonResource.jinit_2 this _resource _hint)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_RESOURCE this _resource)
        (JR.set-field! f_HINT this _hint))))
(define (TouchButtonResource.jnew_2 _resource _hint)
  (define this (new TouchButtonResource% [jclass "TouchButtonResource"]))
  (TouchButtonResource.jinit_2 this _resource _hint)
  this)



