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

(define AuthenticationRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AuthenticationRequestHelperFactory")
    (define/public (jm_getInstance_2 jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap") (JR.namedInstance? jp2 "PageContext"))
         ((lambda (_hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (AuthenticationRequestHelperFactory.jstatic_FACTORYNAME) (AuthenticationRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext))))) jp1 jp2)]
        [else
         ((lambda (_hashMap _httpServletRequest)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (AuthenticationRequestHelperFactory.jstatic_FACTORYNAME) (AuthenticationRequestHelperFactory.jstatic_CLASSNAME) _hashMap _httpServletRequest))))) jp1 jp2)]))))
(define (AuthenticationRequestHelperFactory.jclassValue) AuthenticationRequestHelperFactory%)
(JR.registerType "AuthenticationRequestHelperFactory" AuthenticationRequestHelperFactory%)

(define AuthenticationRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (AuthenticationRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? AuthenticationRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! AuthenticationRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.AuthenticationRequestHelper"))
  AuthenticationRequestHelperFactory.jcell_CLASSNAME)
(define (AuthenticationRequestHelperFactory.jsetstatic_CLASSNAME value) (set! AuthenticationRequestHelperFactory.jcell_CLASSNAME value))

(define AuthenticationRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (AuthenticationRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? AuthenticationRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! AuthenticationRequestHelperFactory.jcell_FACTORYNAME "AuthenticationRequestHelperFactory"))
  AuthenticationRequestHelperFactory.jcell_FACTORYNAME)
(define (AuthenticationRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! AuthenticationRequestHelperFactory.jcell_FACTORYNAME value))

(define (AuthenticationRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AuthenticationRequestHelperFactory.jnew_0)
  (define this (new AuthenticationRequestHelperFactory% [jclass "AuthenticationRequestHelperFactory"]))
  (AuthenticationRequestHelperFactory.jinit_0 this)
  this)



