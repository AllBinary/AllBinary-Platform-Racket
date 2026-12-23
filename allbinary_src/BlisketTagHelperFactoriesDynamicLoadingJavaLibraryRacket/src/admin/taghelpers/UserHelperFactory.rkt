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

(define UserHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.UserHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (UserHelperFactory.jstatic_FACTORYNAME) (UserHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (UserHelperFactory.jclassValue) UserHelperFactory%)
(JR.registerType "UserHelperFactory" UserHelperFactory%)

(define UserHelperFactory.jcell_CLASSNAME 'jnone)
(define (UserHelperFactory.jstatic_CLASSNAME)
  (when (eq? UserHelperFactory.jcell_CLASSNAME 'jnone) (set! UserHelperFactory.jcell_CLASSNAME "admin.taghelpers.UserHelper"))
  UserHelperFactory.jcell_CLASSNAME)
(define (UserHelperFactory.jsetstatic_CLASSNAME value) (set! UserHelperFactory.jcell_CLASSNAME value))

(define UserHelperFactory.jcell_FACTORYNAME 'jnone)
(define (UserHelperFactory.jstatic_FACTORYNAME)
  (when (eq? UserHelperFactory.jcell_FACTORYNAME 'jnone) (set! UserHelperFactory.jcell_FACTORYNAME "UserHelperFactory"))
  UserHelperFactory.jcell_FACTORYNAME)
(define (UserHelperFactory.jsetstatic_FACTORYNAME value) (set! UserHelperFactory.jcell_FACTORYNAME value))

(define (UserHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserHelperFactory.jnew_0)
  (define this (new UserHelperFactory% [jclass "UserHelperFactory"]))
  (UserHelperFactory.jinit_0 this)
  this)



