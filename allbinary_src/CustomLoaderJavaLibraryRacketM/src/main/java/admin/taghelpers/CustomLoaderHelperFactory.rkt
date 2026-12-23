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
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["./HelperFactory.rkt" (HelperFactory.jm_getInstance_5 HelperFactory.jm_getInstance_3)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelperFactoryInterface.rkt"))

(define CustomLoaderHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.CustomLoaderHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ([_abeClientInformation JR.null])
      (let/ec jreturn
        (set! _abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (jreturn (HelperFactory.jm_getInstance_5 _abeClientInformation (CustomLoaderHelperFactory.jstatic_FACTORYNAME) (CustomLoaderHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))
    (define/public (jm_getInstance_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_3 _abeClientInformation (CustomLoaderHelperFactory.jstatic_FACTORYNAME) (CustomLoaderHelperFactory.jstatic_CLASSNAME))))))))
(define (CustomLoaderHelperFactory.jclassValue) CustomLoaderHelperFactory%)
(JR.registerType "CustomLoaderHelperFactory" CustomLoaderHelperFactory%)

(define CustomLoaderHelperFactory.jcell_CLASSNAME 'jnone)
(define (CustomLoaderHelperFactory.jstatic_CLASSNAME)
  (when (eq? CustomLoaderHelperFactory.jcell_CLASSNAME 'jnone) (set! CustomLoaderHelperFactory.jcell_CLASSNAME "admin.taghelpers.CustomLoaderHelper"))
  CustomLoaderHelperFactory.jcell_CLASSNAME)
(define (CustomLoaderHelperFactory.jsetstatic_CLASSNAME value) (set! CustomLoaderHelperFactory.jcell_CLASSNAME value))

(define CustomLoaderHelperFactory.jcell_FACTORYNAME 'jnone)
(define (CustomLoaderHelperFactory.jstatic_FACTORYNAME)
  (when (eq? CustomLoaderHelperFactory.jcell_FACTORYNAME 'jnone) (set! CustomLoaderHelperFactory.jcell_FACTORYNAME "CustomLoaderHelperFactory"))
  CustomLoaderHelperFactory.jcell_FACTORYNAME)
(define (CustomLoaderHelperFactory.jsetstatic_FACTORYNAME value) (set! CustomLoaderHelperFactory.jcell_FACTORYNAME value))

(define (CustomLoaderHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CustomLoaderHelperFactory.jnew_0)
  (define this (new CustomLoaderHelperFactory% [jclass "CustomLoaderHelperFactory"]))
  (CustomLoaderHelperFactory.jinit_0 this)
  this)



