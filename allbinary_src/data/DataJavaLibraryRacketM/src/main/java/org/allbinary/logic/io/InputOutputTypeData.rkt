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

(define InputOutputTypeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.InputOutputTypeData")
    (field [f_NAME JR.null])
    (field [f_FILE JR.null])
    (field [f_RESPONSE JR.null])
    (field [f_DB JR.null])
    (field [f_JSP JR.null])
    (field [f_JSP_FRAGMENT JR.null])
    (field [f_PHP JR.null])
    (field [f_ASP JR.null])
    (field [f_PL JR.null])
    (field [f_DEFAULT JR.null])
    (field [f_DEFAULT_FRAGMENT JR.null])))
(define (InputOutputTypeData.jclassValue) InputOutputTypeData%)
(JR.registerType "InputOutputTypeData" InputOutputTypeData%)

(define InputOutputTypeData.jcell_instance 'jnone)
(define (InputOutputTypeData.jstatic_instance)
  (when (eq? InputOutputTypeData.jcell_instance 'jnone) (set! InputOutputTypeData.jcell_instance (InputOutputTypeData.jnew_0)))
  InputOutputTypeData.jcell_instance)
(define (InputOutputTypeData.jsetstatic_instance value) (set! InputOutputTypeData.jcell_instance value))

(define (InputOutputTypeData.jinit_0 this)
    (set-field! f_NAME this "INPUT_OUTPUT_TYPE_NAME")
    (set-field! f_FILE this "INPUT_OUTPUT_TYPE_FILE")
    (set-field! f_RESPONSE this "INPUT_OUTPUT_TYPE_RESPONSE")
    (set-field! f_DB this "INPUT_OUTPUT_TYPE_DB")
    (set-field! f_JSP this "jsp")
    (set-field! f_JSP_FRAGMENT this "jspf")
    (set-field! f_PHP this "php")
    (set-field! f_ASP this "asp")
    (set-field! f_PL this "pl")
    (set-field! f_DEFAULT this (JR.get-field f_JSP this))
    (set-field! f_DEFAULT_FRAGMENT this (JR.get-field f_JSP_FRAGMENT this))
    (let ()
      (let/ec jreturn (void))))
(define (InputOutputTypeData.jnew_0)
  (define this (new InputOutputTypeData% [jclass "InputOutputTypeData"]))
  (InputOutputTypeData.jinit_0 this)
  this)

(define (InputOutputTypeData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputOutputTypeData.jstatic_instance)))))



