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
;; package org.allbinary.business.user

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UserData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.UserData")))
(define (UserData.jclassValue) UserData%)
(JR.registerType "UserData" UserData%)

(define UserData.jcell_MAXLEN 'jnone)
(define (UserData.jstatic_MAXLEN)
  (when (eq? UserData.jcell_MAXLEN 'jnone) (set! UserData.jcell_MAXLEN 250))
  UserData.jcell_MAXLEN)
(define (UserData.jsetstatic_MAXLEN value) (set! UserData.jcell_MAXLEN value))

(define UserData.jcell_NAME 'jnone)
(define (UserData.jstatic_NAME)
  (when (eq? UserData.jcell_NAME 'jnone) (set! UserData.jcell_NAME "USER_NAME"))
  UserData.jcell_NAME)
(define (UserData.jsetstatic_NAME value) (set! UserData.jcell_NAME value))

(define UserData.jcell_USERNAME 'jnone)
(define (UserData.jstatic_USERNAME)
  (when (eq? UserData.jcell_USERNAME 'jnone) (set! UserData.jcell_USERNAME "CUSTOMER_USER_NAME"))
  UserData.jcell_USERNAME)
(define (UserData.jsetstatic_USERNAME value) (set! UserData.jcell_USERNAME value))

(define UserData.jcell_PASSWORD 'jnone)
(define (UserData.jstatic_PASSWORD)
  (when (eq? UserData.jcell_PASSWORD 'jnone) (set! UserData.jcell_PASSWORD "CUSTOMER_PASSWORD"))
  UserData.jcell_PASSWORD)
(define (UserData.jsetstatic_PASSWORD value) (set! UserData.jcell_PASSWORD value))

(define UserData.jcell_PREFIXNAME 'jnone)
(define (UserData.jstatic_PREFIXNAME)
  (when (eq? UserData.jcell_PREFIXNAME 'jnone) (set! UserData.jcell_PREFIXNAME "CUSTOMER_PREFIX_NAME"))
  UserData.jcell_PREFIXNAME)
(define (UserData.jsetstatic_PREFIXNAME value) (set! UserData.jcell_PREFIXNAME value))

(define UserData.jcell_FIRSTNAME 'jnone)
(define (UserData.jstatic_FIRSTNAME)
  (when (eq? UserData.jcell_FIRSTNAME 'jnone) (set! UserData.jcell_FIRSTNAME "CUSTOMER_FIRST_NAME"))
  UserData.jcell_FIRSTNAME)
(define (UserData.jsetstatic_FIRSTNAME value) (set! UserData.jcell_FIRSTNAME value))

(define UserData.jcell_LASTNAME 'jnone)
(define (UserData.jstatic_LASTNAME)
  (when (eq? UserData.jcell_LASTNAME 'jnone) (set! UserData.jcell_LASTNAME "CUSTOMER_LAST_NAME"))
  UserData.jcell_LASTNAME)
(define (UserData.jsetstatic_LASTNAME value) (set! UserData.jcell_LASTNAME value))

(define UserData.jcell_MIDDLENAME 'jnone)
(define (UserData.jstatic_MIDDLENAME)
  (when (eq? UserData.jcell_MIDDLENAME 'jnone) (set! UserData.jcell_MIDDLENAME "CUSTOMER_MIDDLE_NAME"))
  UserData.jcell_MIDDLENAME)
(define (UserData.jsetstatic_MIDDLENAME value) (set! UserData.jcell_MIDDLENAME value))

(define UserData.jcell_SUFFIXNAME 'jnone)
(define (UserData.jstatic_SUFFIXNAME)
  (when (eq? UserData.jcell_SUFFIXNAME 'jnone) (set! UserData.jcell_SUFFIXNAME "CUSTOMER_SUFFIX_NAME"))
  UserData.jcell_SUFFIXNAME)
(define (UserData.jsetstatic_SUFFIXNAME value) (set! UserData.jcell_SUFFIXNAME value))

(define UserData.jcell_COMPANY 'jnone)
(define (UserData.jstatic_COMPANY)
  (when (eq? UserData.jcell_COMPANY 'jnone) (set! UserData.jcell_COMPANY "CUSTOMER_COMPANY"))
  UserData.jcell_COMPANY)
(define (UserData.jsetstatic_COMPANY value) (set! UserData.jcell_COMPANY value))

(define UserData.jcell_POSITIONATCOMPANY 'jnone)
(define (UserData.jstatic_POSITIONATCOMPANY)
  (when (eq? UserData.jcell_POSITIONATCOMPANY 'jnone) (set! UserData.jcell_POSITIONATCOMPANY "CUSTOMER_POSITION_AT_COMPANY"))
  UserData.jcell_POSITIONATCOMPANY)
(define (UserData.jsetstatic_POSITIONATCOMPANY value) (set! UserData.jcell_POSITIONATCOMPANY value))

(define UserData.jcell_MAINEMAIL 'jnone)
(define (UserData.jstatic_MAINEMAIL)
  (when (eq? UserData.jcell_MAINEMAIL 'jnone) (set! UserData.jcell_MAINEMAIL "CUSTOMER_MAIN_EMAIL"))
  UserData.jcell_MAINEMAIL)
(define (UserData.jsetstatic_MAINEMAIL value) (set! UserData.jcell_MAINEMAIL value))

(define UserData.jcell_SECONDARYEMAIL 'jnone)
(define (UserData.jstatic_SECONDARYEMAIL)
  (when (eq? UserData.jcell_SECONDARYEMAIL 'jnone) (set! UserData.jcell_SECONDARYEMAIL "CUSTOMER_SECONDARY_EMAIL"))
  UserData.jcell_SECONDARYEMAIL)
(define (UserData.jsetstatic_SECONDARYEMAIL value) (set! UserData.jcell_SECONDARYEMAIL value))

(define UserData.jcell_HOMEPHONE 'jnone)
(define (UserData.jstatic_HOMEPHONE)
  (when (eq? UserData.jcell_HOMEPHONE 'jnone) (set! UserData.jcell_HOMEPHONE "CUSTOMER_HOME_PHONE"))
  UserData.jcell_HOMEPHONE)
(define (UserData.jsetstatic_HOMEPHONE value) (set! UserData.jcell_HOMEPHONE value))

(define UserData.jcell_CELLPHONE 'jnone)
(define (UserData.jstatic_CELLPHONE)
  (when (eq? UserData.jcell_CELLPHONE 'jnone) (set! UserData.jcell_CELLPHONE "CUSTOMER_CELL_PHONE"))
  UserData.jcell_CELLPHONE)
(define (UserData.jsetstatic_CELLPHONE value) (set! UserData.jcell_CELLPHONE value))

(define UserData.jcell_WORKPHONE 'jnone)
(define (UserData.jstatic_WORKPHONE)
  (when (eq? UserData.jcell_WORKPHONE 'jnone) (set! UserData.jcell_WORKPHONE "CUSTOMER_WORK_PHONE"))
  UserData.jcell_WORKPHONE)
(define (UserData.jsetstatic_WORKPHONE value) (set! UserData.jcell_WORKPHONE value))

(define UserData.jcell_OTHERCONTACT 'jnone)
(define (UserData.jstatic_OTHERCONTACT)
  (when (eq? UserData.jcell_OTHERCONTACT 'jnone) (set! UserData.jcell_OTHERCONTACT "CUSTOMER_OTHER_CONTACT"))
  UserData.jcell_OTHERCONTACT)
(define (UserData.jsetstatic_OTHERCONTACT value) (set! UserData.jcell_OTHERCONTACT value))

(define UserData.jcell_ELECTRONICDEVICE 'jnone)
(define (UserData.jstatic_ELECTRONICDEVICE)
  (when (eq? UserData.jcell_ELECTRONICDEVICE 'jnone) (set! UserData.jcell_ELECTRONICDEVICE "CUSTOMER_ELECTRONIC_DEVICE"))
  UserData.jcell_ELECTRONICDEVICE)
(define (UserData.jsetstatic_ELECTRONICDEVICE value) (set! UserData.jcell_ELECTRONICDEVICE value))

(define UserData.jcell_FAX 'jnone)
(define (UserData.jstatic_FAX)
  (when (eq? UserData.jcell_FAX 'jnone) (set! UserData.jcell_FAX "CUSTOMER_FAX"))
  UserData.jcell_FAX)
(define (UserData.jsetstatic_FAX value) (set! UserData.jcell_FAX value))

(define UserData.jcell_SECRET 'jnone)
(define (UserData.jstatic_SECRET)
  (when (eq? UserData.jcell_SECRET 'jnone) (set! UserData.jcell_SECRET "CUSTOMER_SECRET"))
  UserData.jcell_SECRET)
(define (UserData.jsetstatic_SECRET value) (set! UserData.jcell_SECRET value))

(define UserData.jcell_PERMISSIONS 'jnone)
(define (UserData.jstatic_PERMISSIONS)
  (when (eq? UserData.jcell_PERMISSIONS 'jnone) (set! UserData.jcell_PERMISSIONS "CUSTOMER_PERMISSIONS"))
  UserData.jcell_PERMISSIONS)
(define (UserData.jsetstatic_PERMISSIONS value) (set! UserData.jcell_PERMISSIONS value))

(define UserData.jcell_CONFIGURATION 'jnone)
(define (UserData.jstatic_CONFIGURATION)
  (when (eq? UserData.jcell_CONFIGURATION 'jnone) (set! UserData.jcell_CONFIGURATION "CUSTOMER_CONFIGURATION"))
  UserData.jcell_CONFIGURATION)
(define (UserData.jsetstatic_CONFIGURATION value) (set! UserData.jcell_CONFIGURATION value))

(define (UserData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserData.jnew_0)
  (define this (new UserData% [jclass "UserData"]))
  (UserData.jinit_0 this)
  this)



