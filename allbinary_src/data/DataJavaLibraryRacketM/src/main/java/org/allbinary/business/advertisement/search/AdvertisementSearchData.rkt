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
;; package org.allbinary.business.advertisement.search

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementSearchData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.search.AdvertisementSearchData")
    (field [f_TITLE JR.null])
    (field [f_PRICE JR.null])
    (field [f_RELEVANCY JR.null])
    (field [f_POPULARITY JR.null])))
(define (AdvertisementSearchData.jclassValue) AdvertisementSearchData%)
(JR.registerType "AdvertisementSearchData" AdvertisementSearchData%)

(define AdvertisementSearchData.jcell_instance 'jnone)
(define (AdvertisementSearchData.jstatic_instance)
  (when (eq? AdvertisementSearchData.jcell_instance 'jnone) (set! AdvertisementSearchData.jcell_instance (AdvertisementSearchData.jnew_0)))
  AdvertisementSearchData.jcell_instance)
(define (AdvertisementSearchData.jsetstatic_instance value) (set! AdvertisementSearchData.jcell_instance value))

(define (AdvertisementSearchData.jinit_0 this)
    (set-field! f_TITLE this "AFFILIATE_TITLE")
    (set-field! f_PRICE this "AFFILIATE_PRICE")
    (set-field! f_RELEVANCY this "AFFILIATE_RELEVANCY")
    (set-field! f_POPULARITY this "AFFILIATE_POPULARITY")
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementSearchData.jnew_0)
  (define this (new AdvertisementSearchData% [jclass "AdvertisementSearchData"]))
  (AdvertisementSearchData.jinit_0 this)
  this)

(define (AdvertisementSearchData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvertisementSearchData.jstatic_instance)))))



