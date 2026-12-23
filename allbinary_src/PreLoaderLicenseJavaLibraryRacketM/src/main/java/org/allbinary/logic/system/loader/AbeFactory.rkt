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
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/anyType/ConstructorUtil.rkt" (ConstructorUtil.jm_view_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/AbKeys.rkt" (AbKeys.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./WebappClassLoaderInfo.rkt" (WebappClassLoaderInfo.jm_getLoader_0)])
(lazy-require ["./AbeClassLoader.rkt" (AbeClassLoader.jnew_2)])
(provide (all-defined-out))

(define AbeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.loader.AbeFactory")
    (field [f_logUtil JR.null])
    (field [f_useCustomLoader #f])
    (define/public (jm_getInstance_2 _abeClientInformation _className)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Failure for: " _className) this "getInstance(classname)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Failure for: " _className) this "getInstance(classname)" _e)))
            (jreturn JR.null)))])
            (jreturn (JR.classCall (JR.send this jm_getClass_2 _abeClientInformation _className) 'jm_newInstance_0))))))
    (define/public (jm_getInstance_4 _abeClientInformation _className _classes _params)
    (let ([_constructor JR.null][_parent JR.null][_myClass JR.null][_loader JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _constructor JR.null)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Failure for: ")
                (JR.send _stringBuffer jm_append_1 _className)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
                (JR.send _stringBuffer jm_append_1 (ConstructorUtil.jm_view_2 _constructor (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this "getInstance(className,params)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Failure for: ")
                (JR.send _stringBuffer jm_append_1 _className)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
                (JR.send _stringBuffer jm_append_1 (ConstructorUtil.jm_view_2 _constructor (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this "getInstance(className,params)" _e)))
            (jreturn JR.null)))])
            (set! _parent (WebappClassLoaderInfo.jm_getLoader_0))
            (if (JR.get-field f_useCustomLoader this)
                (begin
                (set! _loader (AbeClassLoader.jnew_2 _parent (JR.send (AbKeys.jm_getInstance_0) jm_getKey_2 _abeClientInformation _className)))
                (set! _myClass (JR.send _loader jm_loadClass_1 _className))
                (set! _constructor (JR.send _myClass jm_getConstructor_1 _classes))
                (jreturn (JR.send _constructor jm_newInstance_1 _params)))
                (begin
                (set! _myClass (JR.send _parent jm_loadClass_1 _className))
                (set! _constructor (JR.send _myClass jm_getConstructor_1 _classes))
                (jreturn (JR.send _constructor jm_newInstance_1 _params))))))))
    (define/public (jm_getClass_2 _abeClientInformation _className)
    (let ([_parent JR.null][_c JR.null][_loader JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Failure for: " _className) this "getClass(className)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Failure for: " _className) this "getClass(className)" _e)))
            (jreturn JR.null)))])
            (set! _parent (WebappClassLoaderInfo.jm_getLoader_0))
            (if (JR.get-field f_useCustomLoader this)
                (begin
                (set! _loader (AbeClassLoader.jnew_2 _parent (JR.send (AbKeys.jm_getInstance_0) jm_getKey_2 _abeClientInformation _className)))
                (set! _c (JR.send _loader jm_loadClass_1 _className))
                (jreturn _c))
                (begin
                (set! _c (JR.send _parent jm_loadClass_1 _className))
                (jreturn _c)))))))))
(define (AbeFactory.jclassValue) AbeFactory%)
(JR.registerType "AbeFactory" AbeFactory%)

(define AbeFactory.jcell_instance 'jnone)
(define (AbeFactory.jstatic_instance)
  (when (eq? AbeFactory.jcell_instance 'jnone) (set! AbeFactory.jcell_instance (AbeFactory.jnew_0)))
  AbeFactory.jcell_instance)
(define (AbeFactory.jsetstatic_instance value) (set! AbeFactory.jcell_instance value))

(define (AbeFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_useCustomLoader this #f)
    (let ()
      (let/ec jreturn (void))))
(define (AbeFactory.jnew_0)
  (define this (new AbeFactory% [jclass "AbeFactory"]))
  (AbeFactory.jinit_0 this)
  this)

(define (AbeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbeFactory.jstatic_instance)))))



