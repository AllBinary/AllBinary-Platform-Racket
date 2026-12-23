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

(define DownloadItemsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.DownloadItemsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (DownloadItemsHelperFactory.jstatic_FACTORYNAME) (DownloadItemsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (DownloadItemsHelperFactory.jclassValue) DownloadItemsHelperFactory%)
(JR.registerType "DownloadItemsHelperFactory" DownloadItemsHelperFactory%)

(define DownloadItemsHelperFactory.jcell_CLASSNAME 'jnone)
(define (DownloadItemsHelperFactory.jstatic_CLASSNAME)
  (when (eq? DownloadItemsHelperFactory.jcell_CLASSNAME 'jnone) (set! DownloadItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.DownloadItemsHelper"))
  DownloadItemsHelperFactory.jcell_CLASSNAME)
(define (DownloadItemsHelperFactory.jsetstatic_CLASSNAME value) (set! DownloadItemsHelperFactory.jcell_CLASSNAME value))

(define DownloadItemsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (DownloadItemsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? DownloadItemsHelperFactory.jcell_FACTORYNAME 'jnone) (set! DownloadItemsHelperFactory.jcell_FACTORYNAME "DownloadItemsHelperFactory"))
  DownloadItemsHelperFactory.jcell_FACTORYNAME)
(define (DownloadItemsHelperFactory.jsetstatic_FACTORYNAME value) (set! DownloadItemsHelperFactory.jcell_FACTORYNAME value))

(define (DownloadItemsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DownloadItemsHelperFactory.jnew_0)
  (define this (new DownloadItemsHelperFactory% [jclass "DownloadItemsHelperFactory"]))
  (DownloadItemsHelperFactory.jinit_0 this)
  this)



