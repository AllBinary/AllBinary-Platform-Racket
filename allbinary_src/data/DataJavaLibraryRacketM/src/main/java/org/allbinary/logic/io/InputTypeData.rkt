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
;; package org.allbinary.logic.io

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputTypeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.InputTypeData")
    (field [f_NAME JR.null])))
(define (InputTypeData.jclassValue) InputTypeData%)
(JR.registerType "InputTypeData" InputTypeData%)

(define InputTypeData.jcell_instance 'jnone)
(define (InputTypeData.jstatic_instance)
  (when (eq? InputTypeData.jcell_instance 'jnone) (set! InputTypeData.jcell_instance (InputTypeData.jnew_0)))
  InputTypeData.jcell_instance)
(define (InputTypeData.jsetstatic_instance value) (set! InputTypeData.jcell_instance value))

(define (InputTypeData.jinit_0 this)
    (set-field! f_NAME this "INPUT_TYPE_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (InputTypeData.jnew_0)
  (define this (new InputTypeData% [jclass "InputTypeData"]))
  (InputTypeData.jinit_0 this)
  this)

(define (InputTypeData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputTypeData.jstatic_instance)))))



