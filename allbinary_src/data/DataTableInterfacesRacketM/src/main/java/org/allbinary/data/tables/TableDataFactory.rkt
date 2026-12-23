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
;; package org.allbinary.data.tables

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define TableDataFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.TableDataFactory")
    (field [f_INTEGER_MAX_VALUE_STRING JR.null])
    (field [f_ZERO_STRING JR.null])))
(define (TableDataFactory.jclassValue) TableDataFactory%)
(JR.registerType "TableDataFactory" TableDataFactory%)

(define TableDataFactory.jcell_instance 'jnone)
(define (TableDataFactory.jstatic_instance)
  (when (eq? TableDataFactory.jcell_instance 'jnone) (set! TableDataFactory.jcell_instance (TableDataFactory.jnew_0)))
  TableDataFactory.jcell_instance)
(define (TableDataFactory.jsetstatic_instance value) (set! TableDataFactory.jcell_instance value))

(define (TableDataFactory.jinit_0 this)
    (set-field! f_INTEGER_MAX_VALUE_STRING this (JR.str (Integer.jstatic_MAX_VALUE)))
    (set-field! f_ZERO_STRING this (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
  (void))
(define (TableDataFactory.jnew_0)
  (define this (new TableDataFactory% [jclass "TableDataFactory"]))
  (TableDataFactory.jinit_0 this)
  this)

(define (TableDataFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TableDataFactory.jstatic_instance)))))



