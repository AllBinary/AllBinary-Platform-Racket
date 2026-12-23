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
;; package org.allbinary.business.advertisement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.AdvertisementData")
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])))
(define (AdvertisementData.jclassValue) AdvertisementData%)
(JR.registerType "AdvertisementData" AdvertisementData%)

(define AdvertisementData.jcell_instance 'jnone)
(define (AdvertisementData.jstatic_instance)
  (when (eq? AdvertisementData.jcell_instance 'jnone) (set! AdvertisementData.jcell_instance (AdvertisementData.jnew_0)))
  AdvertisementData.jcell_instance)
(define (AdvertisementData.jsetstatic_instance value) (set! AdvertisementData.jcell_instance value))

(define (AdvertisementData.jinit_0 this)
    (set-field! f_NAME this "ADVERTISEMENT_NAME")
    (set-field! f_DESCRIPTION this "ADVERTISEMENT_DESCRIPTION")
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementData.jnew_0)
  (define this (new AdvertisementData% [jclass "AdvertisementData"]))
  (AdvertisementData.jinit_0 this)
  this)

(define (AdvertisementData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvertisementData.jstatic_instance)))))



