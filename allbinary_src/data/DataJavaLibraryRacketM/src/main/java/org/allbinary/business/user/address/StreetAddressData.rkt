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
;; package org.allbinary.business.user.address

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StreetAddressData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.address.StreetAddressData")))
(define (StreetAddressData.jclassValue) StreetAddressData%)
(JR.registerType "StreetAddressData" StreetAddressData%)

(define StreetAddressData.jcell_MAX 'jnone)
(define (StreetAddressData.jstatic_MAX)
  (when (eq? StreetAddressData.jcell_MAX 'jnone) (set! StreetAddressData.jcell_MAX 255))
  StreetAddressData.jcell_MAX)
(define (StreetAddressData.jsetstatic_MAX value) (set! StreetAddressData.jcell_MAX value))

(define StreetAddressData.jcell_MIN 'jnone)
(define (StreetAddressData.jstatic_MIN)
  (when (eq? StreetAddressData.jcell_MIN 'jnone) (set! StreetAddressData.jcell_MIN 0))
  StreetAddressData.jcell_MIN)
(define (StreetAddressData.jsetstatic_MIN value) (set! StreetAddressData.jcell_MIN value))

(define StreetAddressData.jcell_FORM 'jnone)
(define (StreetAddressData.jstatic_FORM)
  (when (eq? StreetAddressData.jcell_FORM 'jnone) (set! StreetAddressData.jcell_FORM "FORM"))
  StreetAddressData.jcell_FORM)
(define (StreetAddressData.jsetstatic_FORM value) (set! StreetAddressData.jcell_FORM value))

(define StreetAddressData.jcell_STATES 'jnone)
(define (StreetAddressData.jstatic_STATES)
  (when (eq? StreetAddressData.jcell_STATES 'jnone) (set! StreetAddressData.jcell_STATES "STATES"))
  StreetAddressData.jcell_STATES)
(define (StreetAddressData.jsetstatic_STATES value) (set! StreetAddressData.jcell_STATES value))

(define StreetAddressData.jcell_NUMBEROFADDRESSES 'jnone)
(define (StreetAddressData.jstatic_NUMBEROFADDRESSES)
  (when (eq? StreetAddressData.jcell_NUMBEROFADDRESSES 'jnone) (set! StreetAddressData.jcell_NUMBEROFADDRESSES "STREETADDRESS_NUMBEROFADDRESSES"))
  StreetAddressData.jcell_NUMBEROFADDRESSES)
(define (StreetAddressData.jsetstatic_NUMBEROFADDRESSES value) (set! StreetAddressData.jcell_NUMBEROFADDRESSES value))

(define StreetAddressData.jcell_ID 'jnone)
(define (StreetAddressData.jstatic_ID)
  (when (eq? StreetAddressData.jcell_ID 'jnone) (set! StreetAddressData.jcell_ID "STREETADDRESS_ID"))
  StreetAddressData.jcell_ID)
(define (StreetAddressData.jsetstatic_ID value) (set! StreetAddressData.jcell_ID value))

(define StreetAddressData.jcell_DEFAULT 'jnone)
(define (StreetAddressData.jstatic_DEFAULT)
  (when (eq? StreetAddressData.jcell_DEFAULT 'jnone) (set! StreetAddressData.jcell_DEFAULT "STREETADDRESS_DEFAULT_ADDRESS"))
  StreetAddressData.jcell_DEFAULT)
(define (StreetAddressData.jsetstatic_DEFAULT value) (set! StreetAddressData.jcell_DEFAULT value))

(define StreetAddressData.jcell_ADDRESS 'jnone)
(define (StreetAddressData.jstatic_ADDRESS)
  (when (eq? StreetAddressData.jcell_ADDRESS 'jnone) (set! StreetAddressData.jcell_ADDRESS "STREETADDRESS_ADDRESS"))
  StreetAddressData.jcell_ADDRESS)
(define (StreetAddressData.jsetstatic_ADDRESS value) (set! StreetAddressData.jcell_ADDRESS value))

(define StreetAddressData.jcell_NAME 'jnone)
(define (StreetAddressData.jstatic_NAME)
  (when (eq? StreetAddressData.jcell_NAME 'jnone) (set! StreetAddressData.jcell_NAME "STREETADDRESS_NAME"))
  StreetAddressData.jcell_NAME)
(define (StreetAddressData.jsetstatic_NAME value) (set! StreetAddressData.jcell_NAME value))

(define StreetAddressData.jcell_STREET 'jnone)
(define (StreetAddressData.jstatic_STREET)
  (when (eq? StreetAddressData.jcell_STREET 'jnone) (set! StreetAddressData.jcell_STREET "STREETADDRESS_STREET"))
  StreetAddressData.jcell_STREET)
(define (StreetAddressData.jsetstatic_STREET value) (set! StreetAddressData.jcell_STREET value))

(define StreetAddressData.jcell_CITY 'jnone)
(define (StreetAddressData.jstatic_CITY)
  (when (eq? StreetAddressData.jcell_CITY 'jnone) (set! StreetAddressData.jcell_CITY "STREETADDRESS_CITY"))
  StreetAddressData.jcell_CITY)
(define (StreetAddressData.jsetstatic_CITY value) (set! StreetAddressData.jcell_CITY value))

(define StreetAddressData.jcell_STATE 'jnone)
(define (StreetAddressData.jstatic_STATE)
  (when (eq? StreetAddressData.jcell_STATE 'jnone) (set! StreetAddressData.jcell_STATE "STREETADDRESS_STATE"))
  StreetAddressData.jcell_STATE)
(define (StreetAddressData.jsetstatic_STATE value) (set! StreetAddressData.jcell_STATE value))

(define StreetAddressData.jcell_CODE 'jnone)
(define (StreetAddressData.jstatic_CODE)
  (when (eq? StreetAddressData.jcell_CODE 'jnone) (set! StreetAddressData.jcell_CODE "STREETADDRESS_CODE"))
  StreetAddressData.jcell_CODE)
(define (StreetAddressData.jsetstatic_CODE value) (set! StreetAddressData.jcell_CODE value))

(define StreetAddressData.jcell_COUNTRY 'jnone)
(define (StreetAddressData.jstatic_COUNTRY)
  (when (eq? StreetAddressData.jcell_COUNTRY 'jnone) (set! StreetAddressData.jcell_COUNTRY "STREETADDRESS_COUNTRY"))
  StreetAddressData.jcell_COUNTRY)
(define (StreetAddressData.jsetstatic_COUNTRY value) (set! StreetAddressData.jcell_COUNTRY value))

(define (StreetAddressData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StreetAddressData.jnew_0)
  (define this (new StreetAddressData% [jclass "StreetAddressData"]))
  (StreetAddressData.jinit_0 this)
  this)



