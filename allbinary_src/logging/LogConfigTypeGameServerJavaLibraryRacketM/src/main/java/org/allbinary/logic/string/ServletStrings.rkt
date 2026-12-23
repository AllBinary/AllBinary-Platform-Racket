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
;; package org.allbinary.logic.string

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ServletStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.string.ServletStrings")
    (field [f_DOPOST JR.null])
    (field [f_DOGET JR.null])
    (field [f_REQUEST_EXCEPTION JR.null])))
(define (ServletStrings.jclassValue) ServletStrings%)
(JR.registerType "ServletStrings" ServletStrings%)

(define ServletStrings.jcell_instance 'jnone)
(define (ServletStrings.jstatic_instance)
  (when (eq? ServletStrings.jcell_instance 'jnone) (set! ServletStrings.jcell_instance (ServletStrings.jnew_0)))
  ServletStrings.jcell_instance)
(define (ServletStrings.jsetstatic_instance value) (set! ServletStrings.jcell_instance value))

(define (ServletStrings.jinit_0 this)
    (set-field! f_DOPOST this "doPost")
    (set-field! f_DOGET this "doGet")
    (set-field! f_REQUEST_EXCEPTION this "Request Failed")
  (void))
(define (ServletStrings.jnew_0)
  (define this (new ServletStrings% [jclass "ServletStrings"]))
  (ServletStrings.jinit_0 this)
  this)

(define (ServletStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ServletStrings.jstatic_instance)))))



