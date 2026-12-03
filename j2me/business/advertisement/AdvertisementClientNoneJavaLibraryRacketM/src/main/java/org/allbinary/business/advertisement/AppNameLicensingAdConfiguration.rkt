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
    (super-new)))
(define (AppNameLicensingAdConfiguration.jclassValue) AppNameLicensingAdConfiguration%)

(define (AppNameLicensingAdConfiguration.jinit_0 this)
  (AdConfiguration.jinit_1 this (vector (get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
    (let ()
      (let/ec jreturn
        (void))))
(define (AppNameLicensingAdConfiguration.jnew_0)
  (define this (new AppNameLicensingAdConfiguration% [jclass "AppNameLicensingAdConfiguration"]))
  (AppNameLicensingAdConfiguration.jinit_0 this)
  this)



