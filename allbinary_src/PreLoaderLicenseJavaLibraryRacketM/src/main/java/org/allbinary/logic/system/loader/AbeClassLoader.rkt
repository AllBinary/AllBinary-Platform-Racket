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
  "../../../../../java/io/FileInputStream.rkt"
  "../../../../../java/io/IOException.rkt"
  "../../../../../java/util/Map.rkt")
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogBuffer.rkt" (LogBuffer.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogFactory.rkt" (LogFactory.jm_getInstance_4 LogFactory.jm_getInstanceF_3)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/AbCryptUtil.rkt" (AbCryptUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define AbeClassLoader%
  (class ClassLoader%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.loader.AbeClassLoader")
    (field [f_logUtil JR.null])
    (field [f_abCryptUtil JR.null])
    (field [f_LOAD_CLASS JR.null])
    (field [f_ENCRYPTED_EXTENSION JR.null])
    (field [f_key JR.null])
    (define/public (jm_findLoadedClass1_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (AbeClassLoader.jstatic_classes) jm_get_1 _name)))))
    (define/override (jm_loadClass_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_loadClass_2 _name #f)))))
    (define/override (jm_loadClass_2 _name _resolve)
    (let ([_loadedWith JR.null][_logBuffer JR.null][_myClass JR.null][_normalClass JR.null][_classBytes JR.null])
      (let/ec jreturn
        (set! _loadedWith "findLoadedClass1")
        (set! _logBuffer (LogBuffer.jnew_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logBuffer jm_logAll_0)
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.concat (JR.concat "Failure loading: " _name) "\nwith: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this) _e)))
            (jreturn JR.null)))])
            (set! _myClass (JR.send this jm_findLoadedClass1_1 _name))
            (if (JR.null? _myClass)
                (begin
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "ClassNotFoundException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (JR.send _logBuffer jm_add_1 (LogFactory.jm_getInstance_4 (JR.concat (JR.concat (JR.concat "Failed to Load Class: " _name) "\nwith: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this) _e))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (JR.send _logBuffer jm_add_1 (LogFactory.jm_getInstance_4 (JR.concat (JR.concat (JR.concat "Failed to Load Class: " _name) "\nwith: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this) _e))))][(lambda (jerror) (JR.catches? jerror "NoClassDefFoundError")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (JR.send _logBuffer jm_add_1 (LogFactory.jm_getInstanceF_3 (JR.concat (JR.concat (JR.concat "NoClassDefFoundError Failed Loaded Class: " _name) "\nwith: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this)))))])
                    (set! _loadedWith "super.loadClass")
                    (set! _normalClass (super jm_loadClass_2 _name _resolve))
                    (when (not (JR.null? _normalClass))
                        (begin
                        (jreturn _normalClass))))
                (set! _classBytes (JR.send this jm_loadClassBytesFromFile_1 _name))
                (when (JR.null? _classBytes)
                    (begin
                    (raise (JR.newException "ClassNotFoundException" (JR.concat (JR.concat (JR.concat "My Bytes not loaded for: " _name) "\nwith: ") "loadClassBytes")))))
                (set! _myClass (JR.send this jm_defineClass_4 _name _classBytes 0 (JR.length _classBytes)))
                (when (JR.null? _myClass)
                    (begin
                    (raise (JR.newException "ClassNotFoundException" (JR.concat (JR.concat (JR.concat "My Class Not Defineable for: " _name) "\nwith: ") "loadClassBytes")))))
                (JR.send (AbeClassLoader.jstatic_classes) jm_put_2 _name _myClass))
                (begin
                (JR.send _logBuffer jm_add_1 (LogFactory.jm_getInstanceF_3 (JR.concat (JR.concat (JR.concat "Already Loaded: " _name) "\nwith: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this)))))
            (JR.send this jm_resolveClass_1 _myClass)
            (jreturn _myClass)))))
    (define/public (jm_loadClassBytesFromFile_1 _name)
    (let ([_in JR.null][_cname JR.null][_decrypted JR.null][_loadedWith JR.null])
      (let/ec jreturn
        (set! _in JR.null)
        (set! _cname (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.concat (JR.concat "(Before LogBuffer Output) Failure loading Encrypted: " _name) " File: ") _cname) "AbeClassLoader" "loadClassBytes" _e)))
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _in)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _loadedWith "loadClassBytes")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "(Before LogBuffer Output) Failed to Loaded Class: " _name) " File: ") _cname) "\nwith: ") _loadedWith) this "loadClassBytes" _e)))))][(lambda (jerror) (JR.catches? jerror "NoClassDefFoundError")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _loadedWith "loadClassBytes")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " _name) " File: ") _cname) "\nwith: ") _loadedWith) this "loadClassBytes")))))])
            (set! _cname (JR.concat (JR.concat (AbeClassLoader.jstatic_PATH) (JR.replace _name (char->integer #\.) (JR.get-field f_SEPARATORCHAR (AbPathData.jm_getInstance_0)))) (JR.get-field f_ENCRYPTED_EXTENSION this)))
            (set! _in (FileInputStream.jnew_1 _cname))
            (set! _decrypted (JR.send (JR.get-field f_abCryptUtil this) jm_decrypt_2 _in (JR.get-field f_key this)))
            (jreturn _decrypted))
        (jreturn JR.null))))
    (define/public (jm_oldLoadClass_2 _name _resolve)
    (let ([_loadedWith JR.null][_myClass JR.null][_normalClass JR.null][_classBytes JR.null])
      (let/ec jreturn
        (set! _loadedWith "findLoadedClass1")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Failure loading: " _name) "AbeClassLoader" (JR.get-field f_LOAD_CLASS this) _e)))
            (jreturn JR.null)))])
            (set! _myClass (JR.send this jm_findLoadedClass1_1 _name))
            (if (JR.null? _myClass)
                (begin
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "ClassNotFoundException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADER (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Failed Loaded Class: " _name) " with: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this))))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADER (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Failed Loaded Class: " _name) " with: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this))))))][(lambda (jerror) (JR.catches? jerror "NoClassDefFoundError")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADER (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Failed Loaded Class: " _name) " with: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this))))))])
                    (set! _loadedWith "super.loadClass")
                    (set! _normalClass (super jm_loadClass_2 _name _resolve))
                    (when (not (JR.null? _normalClass))
                        (begin
                        (jreturn _normalClass))))
                (set! _loadedWith "loadClassBytes")
                (set! _classBytes (JR.send this jm_loadClassBytesFromFile_1 _name))
                (when (JR.null? _classBytes)
                    (begin
                    (raise (JR.newException "ClassNotFoundException" (JR.concat "Bytes not loaded for: " _name)))))
                (set! _myClass (JR.send this jm_defineClass_4 _name _classBytes 0 (JR.length _classBytes)))
                (when (JR.null? _myClass)
                    (begin
                    (raise (JR.newException "ClassNotFoundException" (JR.concat "Class Not Defineable for: " _name)))))
                (JR.send (AbeClassLoader.jstatic_classes) jm_put_2 _name _myClass))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Already Loaded: " _name) " with: ") _loadedWith) this (JR.get-field f_LOAD_CLASS this))))))
            (JR.send this jm_resolveClass_1 _myClass)
            (jreturn _myClass)))))))
(define (AbeClassLoader.jclassValue) AbeClassLoader%)
(JR.registerType "AbeClassLoader" AbeClassLoader%)

(define AbeClassLoader.jcell_classes 'jnone)
(define (AbeClassLoader.jstatic_classes)
  (when (eq? AbeClassLoader.jcell_classes 'jnone) (set! AbeClassLoader.jcell_classes (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))
  AbeClassLoader.jcell_classes)
(define (AbeClassLoader.jsetstatic_classes value) (set! AbeClassLoader.jcell_classes value))

(define AbeClassLoader.jcell_PATH 'jnone)
(define (AbeClassLoader.jstatic_PATH)
  (when (eq? AbeClassLoader.jcell_PATH 'jnone) (set! AbeClassLoader.jcell_PATH JR.null))
  AbeClassLoader.jcell_PATH)
(define (AbeClassLoader.jsetstatic_PATH value) (set! AbeClassLoader.jcell_PATH value))

(define (AbeClassLoader.jinit_2 this _parent _key)
  (JR.superInit this 'jsuper_1 _parent)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abCryptUtil this (AbCryptUtil.jm_getInstance_0))
    (set-field! f_LOAD_CLASS this "loadClass")
    (set-field! f_ENCRYPTED_EXTENSION this (JR.concat (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)) "abc"))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_key this _key)
        (set! AbeClassLoader.jcell_PATH (JR.concat (URLGLOBALS.jm_getWebappPath_0) "WEB-INF/classes/")))))
(define (AbeClassLoader.jnew_2 _parent _key)
  (define this (new AbeClassLoader% [jclass "AbeClassLoader"]))
  (AbeClassLoader.jinit_2 this _parent _key)
  this)



