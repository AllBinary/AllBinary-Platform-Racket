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

(define LogHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.LogHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (LogHelperFactory.jstatic_FACTORYNAME) (LogHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (LogHelperFactory.jclassValue) LogHelperFactory%)
(JR.registerType "LogHelperFactory" LogHelperFactory%)

(define LogHelperFactory.jcell_CLASSNAME 'jnone)
(define (LogHelperFactory.jstatic_CLASSNAME)
  (when (eq? LogHelperFactory.jcell_CLASSNAME 'jnone) (set! LogHelperFactory.jcell_CLASSNAME "admin.taghelpers.LogHelper"))
  LogHelperFactory.jcell_CLASSNAME)
(define (LogHelperFactory.jsetstatic_CLASSNAME value) (set! LogHelperFactory.jcell_CLASSNAME value))

(define LogHelperFactory.jcell_FACTORYNAME 'jnone)
(define (LogHelperFactory.jstatic_FACTORYNAME)
  (when (eq? LogHelperFactory.jcell_FACTORYNAME 'jnone) (set! LogHelperFactory.jcell_FACTORYNAME "LogelperFactory"))
  LogHelperFactory.jcell_FACTORYNAME)
(define (LogHelperFactory.jsetstatic_FACTORYNAME value) (set! LogHelperFactory.jcell_FACTORYNAME value))

(define (LogHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LogHelperFactory.jnew_0)
  (define this (new LogHelperFactory% [jclass "LogHelperFactory"]))
  (LogHelperFactory.jinit_0 this)
  this)



