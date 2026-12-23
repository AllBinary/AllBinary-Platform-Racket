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
;; package org.allbinary.business.user.commerce.inventory.item.download

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DownloadItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData")))
(define (DownloadItemData.jclassValue) DownloadItemData%)
(JR.registerType "DownloadItemData" DownloadItemData%)

(define DownloadItemData.jcell_NAME 'jnone)
(define (DownloadItemData.jstatic_NAME)
  (when (eq? DownloadItemData.jcell_NAME 'jnone) (set! DownloadItemData.jcell_NAME "DOWNLOADITEM_NAME"))
  DownloadItemData.jcell_NAME)
(define (DownloadItemData.jsetstatic_NAME value) (set! DownloadItemData.jcell_NAME value))

(define DownloadItemData.jcell_ID 'jnone)
(define (DownloadItemData.jstatic_ID)
  (when (eq? DownloadItemData.jcell_ID 'jnone) (set! DownloadItemData.jcell_ID "DOWNLOADITEM_ID"))
  DownloadItemData.jcell_ID)
(define (DownloadItemData.jsetstatic_ID value) (set! DownloadItemData.jcell_ID value))

(define DownloadItemData.jcell_SYSTEM 'jnone)
(define (DownloadItemData.jstatic_SYSTEM)
  (when (eq? DownloadItemData.jcell_SYSTEM 'jnone) (set! DownloadItemData.jcell_SYSTEM "DOWNLOADITEM_SYSTEM"))
  DownloadItemData.jcell_SYSTEM)
(define (DownloadItemData.jsetstatic_SYSTEM value) (set! DownloadItemData.jcell_SYSTEM value))

(define DownloadItemData.jcell_PLATFORM 'jnone)
(define (DownloadItemData.jstatic_PLATFORM)
  (when (eq? DownloadItemData.jcell_PLATFORM 'jnone) (set! DownloadItemData.jcell_PLATFORM "DOWNLOADITEM_PLATFORM"))
  DownloadItemData.jcell_PLATFORM)
(define (DownloadItemData.jsetstatic_PLATFORM value) (set! DownloadItemData.jcell_PLATFORM value))

(define DownloadItemData.jcell_SPECIAL_NAME 'jnone)
(define (DownloadItemData.jstatic_SPECIAL_NAME)
  (when (eq? DownloadItemData.jcell_SPECIAL_NAME 'jnone) (set! DownloadItemData.jcell_SPECIAL_NAME "DOWNLOADITEM_SPECIAL_NAME"))
  DownloadItemData.jcell_SPECIAL_NAME)
(define (DownloadItemData.jsetstatic_SPECIAL_NAME value) (set! DownloadItemData.jcell_SPECIAL_NAME value))

(define DownloadItemData.jcell_VERSION 'jnone)
(define (DownloadItemData.jstatic_VERSION)
  (when (eq? DownloadItemData.jcell_VERSION 'jnone) (set! DownloadItemData.jcell_VERSION "DOWNLOADITEM_VERSION"))
  DownloadItemData.jcell_VERSION)
(define (DownloadItemData.jsetstatic_VERSION value) (set! DownloadItemData.jcell_VERSION value))

(define DownloadItemData.jcell_CHANGES 'jnone)
(define (DownloadItemData.jstatic_CHANGES)
  (when (eq? DownloadItemData.jcell_CHANGES 'jnone) (set! DownloadItemData.jcell_CHANGES "DOWNLOADITEM_CHANGES"))
  DownloadItemData.jcell_CHANGES)
(define (DownloadItemData.jsetstatic_CHANGES value) (set! DownloadItemData.jcell_CHANGES value))

(define DownloadItemData.jcell_LICENSE_FILE 'jnone)
(define (DownloadItemData.jstatic_LICENSE_FILE)
  (when (eq? DownloadItemData.jcell_LICENSE_FILE 'jnone) (set! DownloadItemData.jcell_LICENSE_FILE "DOWNLOADITEM_LICENSE_FILE"))
  DownloadItemData.jcell_LICENSE_FILE)
(define (DownloadItemData.jsetstatic_LICENSE_FILE value) (set! DownloadItemData.jcell_LICENSE_FILE value))

(define DownloadItemData.jcell_FILE 'jnone)
(define (DownloadItemData.jstatic_FILE)
  (when (eq? DownloadItemData.jcell_FILE 'jnone) (set! DownloadItemData.jcell_FILE "DOWNLOADITEM_FILE"))
  DownloadItemData.jcell_FILE)
(define (DownloadItemData.jsetstatic_FILE value) (set! DownloadItemData.jcell_FILE value))

(define DownloadItemData.jcell_EXTRA_FILES 'jnone)
(define (DownloadItemData.jstatic_EXTRA_FILES)
  (when (eq? DownloadItemData.jcell_EXTRA_FILES 'jnone) (set! DownloadItemData.jcell_EXTRA_FILES "DOWNLOADITEM_EXTRA_FILES"))
  DownloadItemData.jcell_EXTRA_FILES)
(define (DownloadItemData.jsetstatic_EXTRA_FILES value) (set! DownloadItemData.jcell_EXTRA_FILES value))

(define DownloadItemData.jcell_SIZE 'jnone)
(define (DownloadItemData.jstatic_SIZE)
  (when (eq? DownloadItemData.jcell_SIZE 'jnone) (set! DownloadItemData.jcell_SIZE "DOWNLOADITEM_SIZE"))
  DownloadItemData.jcell_SIZE)
(define (DownloadItemData.jsetstatic_SIZE value) (set! DownloadItemData.jcell_SIZE value))

(define DownloadItemData.jcell_VALID_TIME 'jnone)
(define (DownloadItemData.jstatic_VALID_TIME)
  (when (eq? DownloadItemData.jcell_VALID_TIME 'jnone) (set! DownloadItemData.jcell_VALID_TIME "DOWNLOADITEM_VALID_TIME"))
  DownloadItemData.jcell_VALID_TIME)
(define (DownloadItemData.jsetstatic_VALID_TIME value) (set! DownloadItemData.jcell_VALID_TIME value))

(define DownloadItemData.jcell_VALID_TIME_YEARS 'jnone)
(define (DownloadItemData.jstatic_VALID_TIME_YEARS)
  (when (eq? DownloadItemData.jcell_VALID_TIME_YEARS 'jnone) (set! DownloadItemData.jcell_VALID_TIME_YEARS "DOWNLOADITEM_VALID_TIME_YEAR"))
  DownloadItemData.jcell_VALID_TIME_YEARS)
(define (DownloadItemData.jsetstatic_VALID_TIME_YEARS value) (set! DownloadItemData.jcell_VALID_TIME_YEARS value))

(define DownloadItemData.jcell_VALID_TIME_MONTHS 'jnone)
(define (DownloadItemData.jstatic_VALID_TIME_MONTHS)
  (when (eq? DownloadItemData.jcell_VALID_TIME_MONTHS 'jnone) (set! DownloadItemData.jcell_VALID_TIME_MONTHS "DOWNLOADITEM_VALID_TIME_MONTH"))
  DownloadItemData.jcell_VALID_TIME_MONTHS)
(define (DownloadItemData.jsetstatic_VALID_TIME_MONTHS value) (set! DownloadItemData.jcell_VALID_TIME_MONTHS value))

(define DownloadItemData.jcell_VALID_TIME_DAYS 'jnone)
(define (DownloadItemData.jstatic_VALID_TIME_DAYS)
  (when (eq? DownloadItemData.jcell_VALID_TIME_DAYS 'jnone) (set! DownloadItemData.jcell_VALID_TIME_DAYS "DOWNLOADITEM_VALID_TIME_DAY"))
  DownloadItemData.jcell_VALID_TIME_DAYS)
(define (DownloadItemData.jsetstatic_VALID_TIME_DAYS value) (set! DownloadItemData.jcell_VALID_TIME_DAYS value))

(define DownloadItemData.jcell_VALID_TIME_HOURS 'jnone)
(define (DownloadItemData.jstatic_VALID_TIME_HOURS)
  (when (eq? DownloadItemData.jcell_VALID_TIME_HOURS 'jnone) (set! DownloadItemData.jcell_VALID_TIME_HOURS "DOWNLOADITEM_VALID_TIME_HOUR"))
  DownloadItemData.jcell_VALID_TIME_HOURS)
(define (DownloadItemData.jsetstatic_VALID_TIME_HOURS value) (set! DownloadItemData.jcell_VALID_TIME_HOURS value))

(define DownloadItemData.jcell_VALID_TIME_MINUTES 'jnone)
(define (DownloadItemData.jstatic_VALID_TIME_MINUTES)
  (when (eq? DownloadItemData.jcell_VALID_TIME_MINUTES 'jnone) (set! DownloadItemData.jcell_VALID_TIME_MINUTES "DOWNLOADITEM_VALID_TIME_MINUTES"))
  DownloadItemData.jcell_VALID_TIME_MINUTES)
(define (DownloadItemData.jsetstatic_VALID_TIME_MINUTES value) (set! DownloadItemData.jcell_VALID_TIME_MINUTES value))

(define DownloadItemData.jcell_VALID_TIME_SECONDS 'jnone)
(define (DownloadItemData.jstatic_VALID_TIME_SECONDS)
  (when (eq? DownloadItemData.jcell_VALID_TIME_SECONDS 'jnone) (set! DownloadItemData.jcell_VALID_TIME_SECONDS "DOWNLOADITEM_VALID_TIME_SECONDS"))
  DownloadItemData.jcell_VALID_TIME_SECONDS)
(define (DownloadItemData.jsetstatic_VALID_TIME_SECONDS value) (set! DownloadItemData.jcell_VALID_TIME_SECONDS value))

(define DownloadItemData.jcell_RETRIES 'jnone)
(define (DownloadItemData.jstatic_RETRIES)
  (when (eq? DownloadItemData.jcell_RETRIES 'jnone) (set! DownloadItemData.jcell_RETRIES "DOWNLOADITEM_RETRIES"))
  DownloadItemData.jcell_RETRIES)
(define (DownloadItemData.jsetstatic_RETRIES value) (set! DownloadItemData.jcell_RETRIES value))

(define (DownloadItemData.jinit_0 this)
  (void))
(define (DownloadItemData.jnew_0)
  (define this (new DownloadItemData% [jclass "DownloadItemData"]))
  (DownloadItemData.jinit_0 this)
  this)



