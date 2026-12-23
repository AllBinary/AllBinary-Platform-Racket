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

(define AuthenticationHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AuthenticationHelperFactory")
    (define/public (jm_getInstance_2 jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap") (JR.namedInstance? jp2 "PageContext"))
         ((lambda (_hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (AuthenticationHelperFactory.jstatic_FACTORYNAME) (AuthenticationHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext))))) jp1 jp2)]
        [else
         ((lambda (_hashMap _httpServletRequest)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (AuthenticationHelperFactory.jstatic_FACTORYNAME) (AuthenticationHelperFactory.jstatic_CLASSNAME) _hashMap _httpServletRequest))))) jp1 jp2)]))))
(define (AuthenticationHelperFactory.jclassValue) AuthenticationHelperFactory%)
(JR.registerType "AuthenticationHelperFactory" AuthenticationHelperFactory%)

(define AuthenticationHelperFactory.jcell_CLASSNAME 'jnone)
(define (AuthenticationHelperFactory.jstatic_CLASSNAME)
  (when (eq? AuthenticationHelperFactory.jcell_CLASSNAME 'jnone) (set! AuthenticationHelperFactory.jcell_CLASSNAME "admin.taghelpers.AuthenticationHelper"))
  AuthenticationHelperFactory.jcell_CLASSNAME)
(define (AuthenticationHelperFactory.jsetstatic_CLASSNAME value) (set! AuthenticationHelperFactory.jcell_CLASSNAME value))

(define AuthenticationHelperFactory.jcell_FACTORYNAME 'jnone)
(define (AuthenticationHelperFactory.jstatic_FACTORYNAME)
  (when (eq? AuthenticationHelperFactory.jcell_FACTORYNAME 'jnone) (set! AuthenticationHelperFactory.jcell_FACTORYNAME "AuthenticationHelperFactory"))
  AuthenticationHelperFactory.jcell_FACTORYNAME)
(define (AuthenticationHelperFactory.jsetstatic_FACTORYNAME value) (set! AuthenticationHelperFactory.jcell_FACTORYNAME value))

(define (AuthenticationHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AuthenticationHelperFactory.jnew_0)
  (define this (new AuthenticationHelperFactory% [jclass "AuthenticationHelperFactory"]))
  (AuthenticationHelperFactory.jinit_0 this)
  this)



