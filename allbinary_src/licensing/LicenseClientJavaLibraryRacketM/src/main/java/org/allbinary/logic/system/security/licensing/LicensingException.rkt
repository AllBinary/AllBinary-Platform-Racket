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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LicensingException%
  (class Exception%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.LicensingException")))
(define (LicensingException.jclassValue) LicensingException%)
(JR.registerType "LicensingException" LicensingException%)

(define LicensingException.jcell_serialVersionUID 'jnone)
(define (LicensingException.jstatic_serialVersionUID)
  (when (eq? LicensingException.jcell_serialVersionUID 'jnone) (set! LicensingException.jcell_serialVersionUID 1))
  LicensingException.jcell_serialVersionUID)
(define (LicensingException.jsetstatic_serialVersionUID value) (set! LicensingException.jcell_serialVersionUID value))

(define (LicensingException.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LicensingException.jnew_0)
  (define this (new LicensingException% [jclass "LicensingException"]))
  (LicensingException.jinit_0 this)
  this)

(define (LicensingException.jinit_1 this _msg)
  (JR.superInit this 'jsuper_1 _msg)
    (let ()
      (let/ec jreturn
        (void))))
(define (LicensingException.jnew_1 _msg)
  (define this (new LicensingException% [jclass "LicensingException"]))
  (LicensingException.jinit_1 this _msg)
  this)



