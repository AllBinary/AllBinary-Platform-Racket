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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(provide (all-defined-out))

(define InitInfo2%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InitInfo2")
    (field [f_directory JR.null])
    (define/public (jm_isTestHtmlPathValid_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_directory this) jm_create_1 _value)))))
    (define/public (jm_isMainPathValid_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_directory this) jm_create_1 _value)))))))
(define (InitInfo2.jclassValue) InitInfo2%)
(JR.registerType "InitInfo2" InitInfo2%)

(define InitInfo2.jcell_instance 'jnone)
(define (InitInfo2.jstatic_instance)
  (when (eq? InitInfo2.jcell_instance 'jnone) (set! InitInfo2.jcell_instance (InitInfo2.jnew_0)))
  InitInfo2.jcell_instance)
(define (InitInfo2.jsetstatic_instance value) (set! InitInfo2.jcell_instance value))

(define (InitInfo2.jinit_0 this)
    (set-field! f_directory this (Directory.jm_getInstance_0))
  (void))
(define (InitInfo2.jnew_0)
  (define this (new InitInfo2% [jclass "InitInfo2"]))
  (InitInfo2.jinit_0 this)
  this)

(define (InitInfo2.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InitInfo2.jstatic_instance)))))



