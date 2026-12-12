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

(define AdvertisementProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.AdvertisementProcessorInterface")
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_start_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_stop_0)
    (let ()
      (let/ec jreturn (void))))))
(define (AdvertisementProcessorInterface.jclassValue) AdvertisementProcessorInterface%)
(JR.registerType "AdvertisementProcessorInterface" AdvertisementProcessorInterface%)

(define (AdvertisementProcessorInterface.jinit_0 this)
  (void))
(define (AdvertisementProcessorInterface.jnew_0)
  (define this (new AdvertisementProcessorInterface% [jclass "AdvertisementProcessorInterface"]))
  (AdvertisementProcessorInterface.jinit_0 this)
  this)



