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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SecuredNativeLibraryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.loader.SecuredNativeLibraryInterface")
    (define/public (jm_load_0)
      (raise (JR.newException "AbstractMethodError" "load")))
    (define/public (jm_unload_0)
      (raise (JR.newException "AbstractMethodError" "unload")))
    (define/public (jm_unlock_1 _key)
      (raise (JR.newException "AbstractMethodError" "unlock")))
    (define/public (jm_getLibraryName_0)
      (raise (JR.newException "AbstractMethodError" "getLibraryName")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))))
(define (SecuredNativeLibraryInterface.jclassValue) SecuredNativeLibraryInterface%)
(JR.registerType "SecuredNativeLibraryInterface" SecuredNativeLibraryInterface%)

(define (SecuredNativeLibraryInterface.jinit_0 this)
  (void))
(define (SecuredNativeLibraryInterface.jnew_0)
  (define this (new SecuredNativeLibraryInterface% [jclass "SecuredNativeLibraryInterface"]))
  (SecuredNativeLibraryInterface.jinit_0 this)
  this)



