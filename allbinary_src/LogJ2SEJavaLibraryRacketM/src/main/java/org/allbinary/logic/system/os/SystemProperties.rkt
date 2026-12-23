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
;; package org.allbinary.logic.system.os

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define SystemProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.SystemProperties")
    (field [f_commonStrings JR.null])
    (field [f_OS_NAME JR.null])
    (field [f_OS_ARCH JR.null])
    (field [f_OS_VERSION JR.null])
    (field [f_USER_HOME JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (System.jm_getProperty_1 (JR.get-field f_OS_NAME this))))))
    (define/public (jm_getArch_0)
    (let ()
      (let/ec jreturn
        (jreturn (System.jm_getProperty_1 (JR.get-field f_OS_ARCH this))))))
    (define/public (jm_getVersion_0)
    (let ()
      (let/ec jreturn
        (jreturn (System.jm_getProperty_1 (JR.get-field f_OS_VERSION this))))))
    (define/public (jm_getUserHomePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (System.jm_getProperty_1 (JR.get-field f_USER_HOME this))))))
    (define/public (jm_getJavaHome_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getJavaHome()" _e)
            (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))])
            (jreturn (System.jm_getProperty_1 "java.java.home"))))))
    (define/public (jm_getTempDir_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getTempDir()" _e)
            (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))])
            (jreturn (System.jm_getProperty_1 "java.io.tmpdir"))))))
    (define/public (jm_getLibraryPath_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getLibraryPath()" _e)
            (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))])
            (jreturn (System.jm_getProperty_1 "java.library.path"))))))
    (define/public (jm_getClassPath_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getClassPath()" _e)
            (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))])
            (jreturn (System.jm_getProperty_1 "java.class.path"))))))
    (define/public (jm_getUserHome_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getUserHome()" _e)
            (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))])
            (jreturn (System.jm_getProperty_1 "user.home"))))))
    (define/public (jm_getUserDir_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getUserDir()" _e)
            (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))])
            (jreturn (System.jm_getProperty_1 "user.dir"))))))
    (define/public (jm_printUsage_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.println (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Usage: java -cp ") jm_append_1 (JR.send this jm_getClassPath_0)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.javaClass _anyType)) jm_toString_0)))))))
(define (SystemProperties.jclassValue) SystemProperties%)
(JR.registerType "SystemProperties" SystemProperties%)

(define SystemProperties.jcell_instance 'jnone)
(define (SystemProperties.jstatic_instance)
  (when (eq? SystemProperties.jcell_instance 'jnone) (set! SystemProperties.jcell_instance (SystemProperties.jnew_0)))
  SystemProperties.jcell_instance)
(define (SystemProperties.jsetstatic_instance value) (set! SystemProperties.jcell_instance value))

(define (SystemProperties.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_OS_NAME this "os.name")
    (set-field! f_OS_ARCH this "os.arch")
    (set-field! f_OS_VERSION this "os.version")
    (set-field! f_USER_HOME this "user.home")
    (let ()
      (let/ec jreturn (void))))
(define (SystemProperties.jnew_0)
  (define this (new SystemProperties% [jclass "SystemProperties"]))
  (SystemProperties.jinit_0 this)
  this)

(define (SystemProperties.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SystemProperties.jstatic_instance)))))



