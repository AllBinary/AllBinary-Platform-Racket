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
;; package org.allbinary.business.context.modules.storefront

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.StoreFrontsData")
    (field [f_TYPE JR.null])
    (field [f_RETAIL JR.null])
    (field [f_SUBSCRIPTION JR.null])
    (field [f_AUCTION JR.null])
    (field [f_NEWS JR.null])
    (field [f_BLOG JR.null])
    (field [f_FORUM JR.null])))
(define (StoreFrontsData.jclassValue) StoreFrontsData%)
(JR.registerType "StoreFrontsData" StoreFrontsData%)

(define StoreFrontsData.jcell_instance 'jnone)
(define (StoreFrontsData.jstatic_instance)
  (when (eq? StoreFrontsData.jcell_instance 'jnone) (set! StoreFrontsData.jcell_instance (StoreFrontsData.jnew_0)))
  StoreFrontsData.jcell_instance)
(define (StoreFrontsData.jsetstatic_instance value) (set! StoreFrontsData.jcell_instance value))

(define (StoreFrontsData.jinit_0 this)
    (set-field! f_TYPE this "STOREFRONTS_TYPE")
    (set-field! f_RETAIL this "STOREFRONTS_RETAIL")
    (set-field! f_SUBSCRIPTION this "STOREFRONTS_SUBSCRIPTION")
    (set-field! f_AUCTION this "STOREFRONTS_AUCTION")
    (set-field! f_NEWS this "STOREFRONTS_NEWS")
    (set-field! f_BLOG this "STOREFRONTS_BLOG")
    (set-field! f_FORUM this "STOREFRONTS_FORUM")
  (void))
(define (StoreFrontsData.jnew_0)
  (define this (new StoreFrontsData% [jclass "StoreFrontsData"]))
  (StoreFrontsData.jinit_0 this)
  this)

(define (StoreFrontsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontsData.jstatic_instance)))))



