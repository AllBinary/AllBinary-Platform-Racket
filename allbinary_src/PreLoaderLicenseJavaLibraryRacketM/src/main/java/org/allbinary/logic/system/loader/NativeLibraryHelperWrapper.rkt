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
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./NativeLibraryClassLoader.rkt" (NativeLibraryClassLoader.jnew_1)])
(provide (all-defined-out))

(define NativeLibraryHelperWrapper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.loader.NativeLibraryHelperWrapper")
    (field [f_libraryName JR.null])
    (field [f_loader JR.null])
    (field [f_anyType JR.null])
    (define/public (jm_load_0)
    (let ([_params JR.null][_classes JR.null][_myClass JR.null][_constructor JR.null][_commonStrings JR.null][_method JR.null])
      (let/ec jreturn
        (set! _params (JR.newArray JR.null 1))
        (vector-set! _params 0 (JR.send this jm_getLibraryName_0))
        (set! _classes (JR.newArray JR.null 1))
        (vector-set! _classes 0 (JR.javaClass (JR.send this jm_getLibraryName_0)))
        (JR.set-field! f_loader this (NativeLibraryClassLoader.jnew_1 (JR.classCall (JR.javaClass this) 'jm_getClassLoader_0)))
        (set! _myClass (JR.send (JR.get-field f_loader this) jm_loadClass_1 "dynamic.NativeLibraryHelper"))
        (set! _constructor (JR.send _myClass jm_getConstructor_1 _classes))
        (JR.set-field! f_anyType this (JR.send _constructor jm_newInstance_1 _params))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _method (JR.send (JR.javaClass (JR.get-field f_anyType this)) jm_getMethod_2 (JR.get-field f_LOAD _commonStrings) JR.null))
        (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))))
    (define/public (jm_unload_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_anyType this JR.null)
        (JR.set-field! f_loader this JR.null)
        (System.jm_gc_0)
        (System.jm_gc_0))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat "Library: " (JR.str (JR.send this jm_getLibraryName_0)))))))
    (define/public (jm_getLibraryName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_libraryName this)))))
    (define/public (jm_setLibraryName_1 _libraryName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_libraryName this _libraryName))))))
(define (NativeLibraryHelperWrapper.jclassValue) NativeLibraryHelperWrapper%)
(JR.registerType "NativeLibraryHelperWrapper" NativeLibraryHelperWrapper%)

(define (NativeLibraryHelperWrapper.jinit_1 this _libraryName)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setLibraryName_1 _libraryName))))
(define (NativeLibraryHelperWrapper.jnew_1 _libraryName)
  (define this (new NativeLibraryHelperWrapper% [jclass "NativeLibraryHelperWrapper"]))
  (NativeLibraryHelperWrapper.jinit_1 this _libraryName)
  this)



