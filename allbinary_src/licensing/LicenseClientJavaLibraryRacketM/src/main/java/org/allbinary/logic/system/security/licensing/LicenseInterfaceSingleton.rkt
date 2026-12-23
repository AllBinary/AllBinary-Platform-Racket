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
(lazy-require ["./AbeNoLicense.rkt" (AbeNoLicense.jm_getInstance_0)])
(provide (all-defined-out))

(define LicenseInterfaceSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.LicenseInterfaceSingleton")))
(define (LicenseInterfaceSingleton.jclassValue) LicenseInterfaceSingleton%)
(JR.registerType "LicenseInterfaceSingleton" LicenseInterfaceSingleton%)

(define LicenseInterfaceSingleton.jcell_licenseInterface 'jnone)
(define (LicenseInterfaceSingleton.jstatic_licenseInterface)
  (when (eq? LicenseInterfaceSingleton.jcell_licenseInterface 'jnone) (set! LicenseInterfaceSingleton.jcell_licenseInterface (AbeNoLicense.jm_getInstance_0)))
  LicenseInterfaceSingleton.jcell_licenseInterface)
(define (LicenseInterfaceSingleton.jsetstatic_licenseInterface value) (set! LicenseInterfaceSingleton.jcell_licenseInterface value))

(define (LicenseInterfaceSingleton.jinit_0 this)
  (void))
(define (LicenseInterfaceSingleton.jnew_0)
  (define this (new LicenseInterfaceSingleton% [jclass "LicenseInterfaceSingleton"]))
  (LicenseInterfaceSingleton.jinit_0 this)
  this)

(define (LicenseInterfaceSingleton.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LicenseInterfaceSingleton.jstatic_licenseInterface)))))

(define (LicenseInterfaceSingleton.jm_init_1 _licenseInterface)
    (let ()
      (let/ec jreturn
        (when (not (JR.null? _licenseInterface))
            (begin
            (set! LicenseInterfaceSingleton.jcell_licenseInterface _licenseInterface))))))



