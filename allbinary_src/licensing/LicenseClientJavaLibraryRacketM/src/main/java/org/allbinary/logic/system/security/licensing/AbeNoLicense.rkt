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
  "../../../../../../allbinary_java.rkt"
  "./AbeLicenseInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./LicenseTypeFactory.rkt" (LicenseTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AbeLicenseInterface.rkt"))

(define AbeNoLicense%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.AbeNoLicense")
    (field [f_serverVector JR.null])
    (define/public (jm_hasKey_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getKey_1 _keyName)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_getLicenseId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_getSpecial_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_getServers_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_serverVector this)))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getLicenseType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_UNKNOWN (LicenseTypeFactory.jm_getInstance_0))))))))
(define (AbeNoLicense.jclassValue) AbeNoLicense%)
(JR.registerType "AbeNoLicense" AbeNoLicense%)

(define AbeNoLicense.jcell_abeNoLicense 'jnone)
(define (AbeNoLicense.jstatic_abeNoLicense)
  (when (eq? AbeNoLicense.jcell_abeNoLicense 'jnone) (set! AbeNoLicense.jcell_abeNoLicense (AbeNoLicense.jnew_0)))
  AbeNoLicense.jcell_abeNoLicense)
(define (AbeNoLicense.jsetstatic_abeNoLicense value) (set! AbeNoLicense.jcell_abeNoLicense value))

(define (AbeNoLicense.jinit_0 this)
    (set-field! f_serverVector this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (AbeNoLicense.jnew_0)
  (define this (new AbeNoLicense% [jclass "AbeNoLicense"]))
  (AbeNoLicense.jinit_0 this)
  this)

(define (AbeNoLicense.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbeNoLicense.jstatic_abeNoLicense)))))



