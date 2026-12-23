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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/java/bool/BooleanUtil.rkt" (BooleanUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./InitInfoEntity.rkt" (InitInfoEntity.jnew_0)])
(provide (all-defined-out))

(define InitInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InitInfo")
    (field [f_TESTING JR.null])
    (field [f_MAINPATH JR.null])
    (field [f_TESTHTMLPATH JR.null])
    (field [f_testing JR.null])
    (field [f_mainPath JR.null])
    (field [f_testHtmlPath JR.null])
    (field [f_hasRead #f])
    (define/public (jm_set_0)
    (let ([_initInfoEntity JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "set()" _e)))))])
            (set! _initInfoEntity (InitInfoEntity.jnew_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_put_3 "created entity" "InitInfo" "set()")))
            (if (not (JR.send _initInfoEntity jm_is_0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (PreLogUtil.jm_put_3 "adding" "InitInfo" "set()")))
                (JR.send _initInfoEntity jm_add_0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (PreLogUtil.jm_put_3 "update" "InitInfo" "set()")))
                (JR.send _initInfoEntity jm_update_0)))
            (JR.set-field! f_hasRead this #f)))))
    (define/public (jm_set_1 _hashMap)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "set()" _e)))))])
            (JR.set-field! f_testing this (JR.send _hashMap jm_get_1 (JR.get-field f_TESTING this)))
            (JR.set-field! f_mainPath this (AbPath.jnew_2 (JR.send _hashMap jm_get_1 (JR.get-field f_MAINPATH this)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (JR.set-field! f_testHtmlPath this (AbPath.jnew_2 (JR.send _hashMap jm_get_1 (JR.get-field f_TESTHTMLPATH this)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
    (define/public (jm_get_0)
    (let ([_initInfoEntity JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "set()" _e)))
            (jreturn (void))))])
            (JR.set-field! f_testing this JR.null)
            (JR.set-field! f_mainPath this JR.null)
            (JR.set-field! f_testHtmlPath this JR.null)
            (set! _initInfoEntity (InitInfoEntity.jnew_0))
            (JR.send _initInfoEntity jm_get_0)))))
    (define/public (jm_setHasRead_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hasRead this _value))))
    (define/public (jm_updateIfNeeded_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "updateIfNeeded()" _e)))
            (jreturn (void))))])
            (when (not (JR.get-field f_hasRead this))
                (begin
                (JR.set-field! f_hasRead this #t)
                (JR.send this jm_get_0)))))))
    (define/public (jm_isTesting_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "updateIfNeeded()" _e)))
            (jreturn #f)))])
            (JR.send this jm_updateIfNeeded_0)
            (jreturn (JR.send (BooleanUtil.jm_getInstance_0) jm_getFromString_1 (JR.get-field f_testing this)))))))
    (define/public (jm_getTesting_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (jreturn (JR.get-field f_testing this)))))
    (define/public (jm_getTestHtmlPath_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (if (not (JR.null? (JR.get-field f_testHtmlPath this)))
            (begin
            (jreturn (JR.send (JR.get-field f_testHtmlPath this) jm_toString_0)))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_getMainPath_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (if (not (JR.null? (JR.get-field f_mainPath this)))
            (begin
            (jreturn (JR.send (JR.get-field f_mainPath this) jm_toString_0)))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_setTesting_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testing this _value))))
    (define/public (jm_setTestHtmlPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testHtmlPath this _value))))
    (define/public (jm_setMainPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mainPath this _value))))
    (define/public (jm_isMainPathValid_1 _abPath)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_isTestHtmlPathValid_1 _abPath)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_isTestingValid_1 _testing)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (BooleanUtil.jm_getInstance_0) jm_isStringBoolean_1 _testing)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TESTING this) (JR.send this jm_getTesting_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_MAINPATH this) (JR.send this jm_getMainPath_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TESTHTMLPATH this) (JR.send this jm_getTestHtmlPath_0))
        (jreturn _hashMap))))))
(define (InitInfo.jclassValue) InitInfo%)
(JR.registerType "InitInfo" InitInfo%)

(define InitInfo.jcell_instance 'jnone)
(define (InitInfo.jstatic_instance)
  (when (eq? InitInfo.jcell_instance 'jnone) (set! InitInfo.jcell_instance (InitInfo.jnew_0)))
  InitInfo.jcell_instance)
(define (InitInfo.jsetstatic_instance value) (set! InitInfo.jcell_instance value))

(define (InitInfo.jinit_0 this)
    (set-field! f_TESTING this "TESTING")
    (set-field! f_MAINPATH this "MAINPATH")
    (set-field! f_TESTHTMLPATH this "TESTHTMLPATH")
    (set-field! f_testing this JR.null)
    (set-field! f_mainPath this JR.null)
    (set-field! f_testHtmlPath this JR.null)
    (set-field! f_hasRead this #f)
    (let ()
      (let/ec jreturn (void))))
(define (InitInfo.jnew_0)
  (define this (new InitInfo% [jclass "InitInfo"]))
  (InitInfo.jinit_0 this)
  this)

(define (InitInfo.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InitInfo.jstatic_instance)))))



