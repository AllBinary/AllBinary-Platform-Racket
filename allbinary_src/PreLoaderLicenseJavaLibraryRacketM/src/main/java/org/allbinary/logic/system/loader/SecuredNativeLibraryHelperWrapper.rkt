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
;; package org.allbinary.logic.system.loader

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./NativeLibraryHelperWrapper.rkt")
(lazy-require ["../../../../../org/allbinary/logic/system/security/AbKeys.rkt" (AbKeys.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./NativeLibraryHelperWrapper.rkt"))

(define SecuredNativeLibraryHelperWrapper%
  (class NativeLibraryHelperWrapper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.loader.SecuredNativeLibraryHelperWrapper")
    (field [f_securedNativeLibraryInterface JR.null])
    (define/public (jm_unlock_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_securedNativeLibraryInterface this) jm_unlock_1 (JR.send (AbKeys.jm_getInstance_0) jm_getKey_2 _abeClientInformation (JR.send (JR.get-field f_securedNativeLibraryInterface this) jm_getName_0)))))))))
(define (SecuredNativeLibraryHelperWrapper.jclassValue) SecuredNativeLibraryHelperWrapper%)
(JR.registerType "SecuredNativeLibraryHelperWrapper" SecuredNativeLibraryHelperWrapper%)

(JR.registerClass! SecuredNativeLibraryHelperWrapper% NativeLibraryHelperWrapper% #f)

(define (SecuredNativeLibraryHelperWrapper.jinit_1 this _securedNativeLibraryInterface)
  (NativeLibraryHelperWrapper.jinit_1 this (JR.send _securedNativeLibraryInterface jm_getLibraryName_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_securedNativeLibraryInterface this _securedNativeLibraryInterface))))
(define (SecuredNativeLibraryHelperWrapper.jnew_1 _securedNativeLibraryInterface)
  (JR.clinitChain NativeLibraryHelperWrapper%)
  (define this (new SecuredNativeLibraryHelperWrapper% [jclass "SecuredNativeLibraryHelperWrapper"]))
  (SecuredNativeLibraryHelperWrapper.jinit_1 this _securedNativeLibraryInterface)
  this)



