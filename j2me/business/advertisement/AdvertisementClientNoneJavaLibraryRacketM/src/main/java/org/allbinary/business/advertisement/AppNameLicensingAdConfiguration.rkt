#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.business.advertisement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./AdConfiguration.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AdConfiguration.rkt"))

(define AppNameLicensingAdConfiguration%
  (class AdConfiguration%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.AppNameLicensingAdConfiguration")))
(define (AppNameLicensingAdConfiguration.jclassValue) AppNameLicensingAdConfiguration%)
(JR.registerType "AppNameLicensingAdConfiguration" AppNameLicensingAdConfiguration%)

(JR.registerClass! AppNameLicensingAdConfiguration% AdConfiguration% #f)

(define (AppNameLicensingAdConfiguration.jinit_0 this)
  (AdConfiguration.jinit_1 this (vector (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
    (let ()
      (let/ec jreturn
        (void))))
(define (AppNameLicensingAdConfiguration.jnew_0)
  (JR.clinitChain AdConfiguration%)
  (define this (new AppNameLicensingAdConfiguration% [jclass "AppNameLicensingAdConfiguration"]))
  (AppNameLicensingAdConfiguration.jinit_0 this)
  this)



