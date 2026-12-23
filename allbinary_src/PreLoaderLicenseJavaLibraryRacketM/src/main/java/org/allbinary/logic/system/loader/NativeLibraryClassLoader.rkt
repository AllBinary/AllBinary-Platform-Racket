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

(define NativeLibraryClassLoader%
  (class ClassLoader%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.loader.NativeLibraryClassLoader")
    (field [f_message JR.null])))
(define (NativeLibraryClassLoader.jclassValue) NativeLibraryClassLoader%)
(JR.registerType "NativeLibraryClassLoader" NativeLibraryClassLoader%)

(define (NativeLibraryClassLoader.jinit_1 this _parent)
  (JR.superInit this 'jsuper_1 _parent)
    (set-field! f_message this "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries")
    (let ()
      (let/ec jreturn
        (void))))
(define (NativeLibraryClassLoader.jnew_1 _parent)
  (define this (new NativeLibraryClassLoader% [jclass "NativeLibraryClassLoader"]))
  (NativeLibraryClassLoader.jinit_1 this _parent)
  this)



