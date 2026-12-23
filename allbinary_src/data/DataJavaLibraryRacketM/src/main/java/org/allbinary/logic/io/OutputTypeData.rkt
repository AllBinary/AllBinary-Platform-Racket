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

(define OutputTypeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.OutputTypeData")
    (field [f_NAME JR.null])))
(define (OutputTypeData.jclassValue) OutputTypeData%)
(JR.registerType "OutputTypeData" OutputTypeData%)

(define OutputTypeData.jcell_instance 'jnone)
(define (OutputTypeData.jstatic_instance)
  (when (eq? OutputTypeData.jcell_instance 'jnone) (set! OutputTypeData.jcell_instance (OutputTypeData.jnew_0)))
  OutputTypeData.jcell_instance)
(define (OutputTypeData.jsetstatic_instance value) (set! OutputTypeData.jcell_instance value))

(define (OutputTypeData.jinit_0 this)
    (set-field! f_NAME this "OUTPUT_TYPE_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (OutputTypeData.jnew_0)
  (define this (new OutputTypeData% [jclass "OutputTypeData"]))
  (OutputTypeData.jinit_0 this)
  this)

(define (OutputTypeData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OutputTypeData.jstatic_instance)))))



