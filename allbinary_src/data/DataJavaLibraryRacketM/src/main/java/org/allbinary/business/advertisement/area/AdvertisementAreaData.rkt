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
;; package org.allbinary.business.advertisement.area

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementAreaData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.area.AdvertisementAreaData")
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])
    (field [f_CONSTRAINTS JR.null])))
(define (AdvertisementAreaData.jclassValue) AdvertisementAreaData%)
(JR.registerType "AdvertisementAreaData" AdvertisementAreaData%)

(define AdvertisementAreaData.jcell_instance 'jnone)
(define (AdvertisementAreaData.jstatic_instance)
  (when (eq? AdvertisementAreaData.jcell_instance 'jnone) (set! AdvertisementAreaData.jcell_instance (AdvertisementAreaData.jnew_0)))
  AdvertisementAreaData.jcell_instance)
(define (AdvertisementAreaData.jsetstatic_instance value) (set! AdvertisementAreaData.jcell_instance value))

(define (AdvertisementAreaData.jinit_0 this)
    (set-field! f_NAME this "ADVERTISEMENT_NAME")
    (set-field! f_DESCRIPTION this "ADVERTISEMENT_DESCRIPTION")
    (set-field! f_CONSTRAINTS this "ADVERTISEMENT_CONSTRAINTS")
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementAreaData.jnew_0)
  (define this (new AdvertisementAreaData% [jclass "AdvertisementAreaData"]))
  (AdvertisementAreaData.jinit_0 this)
  this)

(define (AdvertisementAreaData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvertisementAreaData.jstatic_instance)))))



