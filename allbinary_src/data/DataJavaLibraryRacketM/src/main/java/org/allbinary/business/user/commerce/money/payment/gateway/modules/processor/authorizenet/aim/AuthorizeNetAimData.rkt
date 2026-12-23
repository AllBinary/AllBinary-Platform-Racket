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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim

(require racket/class racket/lazy-require
  "../../../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AuthorizeNetAimData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim.AuthorizeNetAimData")))
(define (AuthorizeNetAimData.jclassValue) AuthorizeNetAimData%)
(JR.registerType "AuthorizeNetAimData" AuthorizeNetAimData%)

(define AuthorizeNetAimData.jcell_X_DELIM_DATA 'jnone)
(define (AuthorizeNetAimData.jstatic_X_DELIM_DATA)
  (when (eq? AuthorizeNetAimData.jcell_X_DELIM_DATA 'jnone) (set! AuthorizeNetAimData.jcell_X_DELIM_DATA "x_delim_data"))
  AuthorizeNetAimData.jcell_X_DELIM_DATA)
(define (AuthorizeNetAimData.jsetstatic_X_DELIM_DATA value) (set! AuthorizeNetAimData.jcell_X_DELIM_DATA value))

(define AuthorizeNetAimData.jcell_X_DELIM_CHAR 'jnone)
(define (AuthorizeNetAimData.jstatic_X_DELIM_CHAR)
  (when (eq? AuthorizeNetAimData.jcell_X_DELIM_CHAR 'jnone) (set! AuthorizeNetAimData.jcell_X_DELIM_CHAR "x_delim_char"))
  AuthorizeNetAimData.jcell_X_DELIM_CHAR)
(define (AuthorizeNetAimData.jsetstatic_X_DELIM_CHAR value) (set! AuthorizeNetAimData.jcell_X_DELIM_CHAR value))

(define AuthorizeNetAimData.jcell_X_ENCAP_CHAR 'jnone)
(define (AuthorizeNetAimData.jstatic_X_ENCAP_CHAR)
  (when (eq? AuthorizeNetAimData.jcell_X_ENCAP_CHAR 'jnone) (set! AuthorizeNetAimData.jcell_X_ENCAP_CHAR "x_encap_char"))
  AuthorizeNetAimData.jcell_X_ENCAP_CHAR)
(define (AuthorizeNetAimData.jsetstatic_X_ENCAP_CHAR value) (set! AuthorizeNetAimData.jcell_X_ENCAP_CHAR value))

(define AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR 'jnone)
(define (AuthorizeNetAimData.jstatic_X_AUTHENTICATION_INDICATOR)
  (when (eq? AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR 'jnone) (set! AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR "x_authentication_indicator"))
  AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR)
(define (AuthorizeNetAimData.jsetstatic_X_AUTHENTICATION_INDICATOR value) (set! AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR value))

(define AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE 'jnone)
(define (AuthorizeNetAimData.jstatic_X_CARDHOLDER_AUTHENTICATION_VALUE)
  (when (eq? AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE 'jnone) (set! AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE "x_cardholder_authentication_value"))
  AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE)
(define (AuthorizeNetAimData.jsetstatic_X_CARDHOLDER_AUTHENTICATION_VALUE value) (set! AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE value))

(define AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM 'jnone)
(define (AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_NUM)
  (when (eq? AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM 'jnone) (set! AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM "x_drivers_license_num"))
  AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM)
(define (AuthorizeNetAimData.jsetstatic_X_DRIVERS_LICENSE_NUM value) (set! AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM value))

(define AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE 'jnone)
(define (AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_STATE)
  (when (eq? AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE 'jnone) (set! AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE "x_drivers_license_state"))
  AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE)
(define (AuthorizeNetAimData.jsetstatic_X_DRIVERS_LICENSE_STATE value) (set! AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE value))

(define AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB 'jnone)
(define (AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_DOB)
  (when (eq? AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB 'jnone) (set! AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB "x_drivers_license_dob"))
  AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB)
(define (AuthorizeNetAimData.jsetstatic_X_DRIVERS_LICENSE_DOB value) (set! AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB value))

(define (AuthorizeNetAimData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AuthorizeNetAimData.jnew_0)
  (define this (new AuthorizeNetAimData% [jclass "AuthorizeNetAimData"]))
  (AuthorizeNetAimData.jinit_0 this)
  this)



