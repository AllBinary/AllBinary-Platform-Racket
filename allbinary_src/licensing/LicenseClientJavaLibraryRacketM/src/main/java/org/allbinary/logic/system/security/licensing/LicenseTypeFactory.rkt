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
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./LicenseType.rkt" (LicenseType.jnew_1)])
(provide (all-defined-out))

(define LicenseTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.LicenseTypeFactory")
    (field [f_UNKNOWN JR.null])
    (field [f_DEMO JR.null])
    (field [f_NORMAL JR.null])
    (define/public (jm_getInstance_1 _name)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.send (JR.send (JR.get-field f_DEMO this) jm_getName_0) jm_compareTo_1 _name) 0)
            (begin
            (jreturn (JR.get-field f_DEMO this)))
            (when (eq? (JR.send (JR.send (JR.get-field f_NORMAL this) jm_getName_0) jm_compareTo_1 _name) 0)
            (begin
            (jreturn (JR.get-field f_NORMAL this)))))
        (jreturn (JR.get-field f_UNKNOWN this)))))))
(define (LicenseTypeFactory.jclassValue) LicenseTypeFactory%)
(JR.registerType "LicenseTypeFactory" LicenseTypeFactory%)

(define LicenseTypeFactory.jcell_instance 'jnone)
(define (LicenseTypeFactory.jstatic_instance)
  (when (eq? LicenseTypeFactory.jcell_instance 'jnone) (set! LicenseTypeFactory.jcell_instance (LicenseTypeFactory.jnew_0)))
  LicenseTypeFactory.jcell_instance)
(define (LicenseTypeFactory.jsetstatic_instance value) (set! LicenseTypeFactory.jcell_instance value))

(define (LicenseTypeFactory.jinit_0 this)
    (set-field! f_UNKNOWN this (LicenseType.jnew_1 (JR.get-field f_UNKNOWN (CommonStrings.jm_getInstance_0))))
    (set-field! f_DEMO this (LicenseType.jnew_1 "Demo"))
    (set-field! f_NORMAL this (LicenseType.jnew_1 "Normal"))
  (void))
(define (LicenseTypeFactory.jnew_0)
  (define this (new LicenseTypeFactory% [jclass "LicenseTypeFactory"]))
  (LicenseTypeFactory.jinit_0 this)
  this)

(define (LicenseTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LicenseTypeFactory.jstatic_instance)))))



