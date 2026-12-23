#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.logic.control.crypt.jcehelper

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/security/spec/KeySpec.rkt")
(provide (all-defined-out))

(define KeySpecFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory")))
(define (KeySpecFactory.jclassValue) KeySpecFactory%)
(JR.registerType "KeySpecFactory" KeySpecFactory%)

(define KeySpecFactory.jcell_DES 'jnone)
(define (KeySpecFactory.jstatic_DES)
  (when (eq? KeySpecFactory.jcell_DES 'jnone) (set! KeySpecFactory.jcell_DES "DES"))
  KeySpecFactory.jcell_DES)
(define (KeySpecFactory.jsetstatic_DES value) (set! KeySpecFactory.jcell_DES value))

(define KeySpecFactory.jcell_DESEDE 'jnone)
(define (KeySpecFactory.jstatic_DESEDE)
  (when (eq? KeySpecFactory.jcell_DESEDE 'jnone) (set! KeySpecFactory.jcell_DESEDE "DESede"))
  KeySpecFactory.jcell_DESEDE)
(define (KeySpecFactory.jsetstatic_DESEDE value) (set! KeySpecFactory.jcell_DESEDE value))

(define (KeySpecFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (KeySpecFactory.jnew_0)
  (define this (new KeySpecFactory% [jclass "KeySpecFactory"]))
  (KeySpecFactory.jinit_0 this)
  this)

(define (KeySpecFactory.jm_getInstance_2 _algorithm _keyData)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))



