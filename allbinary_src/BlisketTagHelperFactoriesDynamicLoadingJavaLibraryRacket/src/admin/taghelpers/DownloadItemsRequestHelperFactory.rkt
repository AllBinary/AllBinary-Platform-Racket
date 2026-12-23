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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./TagHelperFactoryInterface.rkt")
(lazy-require ["./HelperFactory.rkt" (HelperFactory.jm_getInstance_4)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelperFactoryInterface.rkt"))

(define DownloadItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.DownloadItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (DownloadItemsRequestHelperFactory.jstatic_FACTORYNAME) (DownloadItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (DownloadItemsRequestHelperFactory.jclassValue) DownloadItemsRequestHelperFactory%)
(JR.registerType "DownloadItemsRequestHelperFactory" DownloadItemsRequestHelperFactory%)

(define DownloadItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (DownloadItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? DownloadItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! DownloadItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.DownloadItemsRequestHelper"))
  DownloadItemsRequestHelperFactory.jcell_CLASSNAME)
(define (DownloadItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! DownloadItemsRequestHelperFactory.jcell_CLASSNAME value))

(define DownloadItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (DownloadItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? DownloadItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! DownloadItemsRequestHelperFactory.jcell_FACTORYNAME "DownloadItemsRequestHelperFactory"))
  DownloadItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (DownloadItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! DownloadItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (DownloadItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DownloadItemsRequestHelperFactory.jnew_0)
  (define this (new DownloadItemsRequestHelperFactory% [jclass "DownloadItemsRequestHelperFactory"]))
  (DownloadItemsRequestHelperFactory.jinit_0 this)
  this)



