#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2019 AllBinary 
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
;; package org.allbinary.android

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/List.rkt")
(lazy-require ["../../../android/content/Context.rkt" (Context.jstatic_ACTIVITY_SERVICE)])
(lazy-require ["../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define AndroidServicesUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.AndroidServicesUtil")
    (field [f_logUtil JR.null])
    (field [f_resourceUtil JR.null])
    (field [f_SERVICE_LIMIT_MAX 0])
    (field [f_IS_SERVICE_RUNNING JR.null])
    (field [f_SERVICE_NOT_FOUND_RUNNING JR.null])
    (define/public (jm_isServiceRunning_1 _name)
    (let ([_activityManager JR.null][_runningServicesList JR.null][_runningServiceInfo JR.null][_serviceComponent JR.null][_serviceName JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _activityManager (JR.send (JR.send (JR.get-field f_resourceUtil this) jm_getContext_0) jm_getSystemService_1 (Context.jstatic_ACTIVITY_SERVICE)))
        (set! _runningServicesList (JR.send _activityManager jm_getRunningServices_1 (JR.get-field f_SERVICE_LIMIT_MAX this)))
        (set! _runningServiceInfo JR.null)
        (set! _serviceComponent JR.null)
        (set! _serviceName JR.null)
        (set! _size (JR.send _runningServicesList jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _runningServiceInfo (JR.send _runningServicesList jm_get_1 _index))
            (set! _serviceComponent (JR.get-field f_service _runningServiceInfo))
            (set! _serviceName (JR.send _serviceComponent jm_toString_0))
            (when (>= (JR.indexOf _serviceName _name) 0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_SERVICE_NOT_FOUND_RUNNING this) _name) this (JR.get-field f_IS_SERVICE_RUNNING this))
        (jreturn #f))))))
(define (AndroidServicesUtil.jclassValue) AndroidServicesUtil%)
(JR.registerType "AndroidServicesUtil" AndroidServicesUtil%)

(define AndroidServicesUtil.jcell_instance 'jnone)
(define (AndroidServicesUtil.jstatic_instance)
  (when (eq? AndroidServicesUtil.jcell_instance 'jnone) (set! AndroidServicesUtil.jcell_instance (AndroidServicesUtil.jnew_0)))
  AndroidServicesUtil.jcell_instance)
(define (AndroidServicesUtil.jsetstatic_instance value) (set! AndroidServicesUtil.jcell_instance value))

(define (AndroidServicesUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_resourceUtil this (ResourceUtil.jm_getInstance_0))
    (set-field! f_SERVICE_LIMIT_MAX this 1000)
    (set-field! f_IS_SERVICE_RUNNING this "isServiceRunning")
    (set-field! f_SERVICE_NOT_FOUND_RUNNING this "Service not found Running: ")
  (void))
(define (AndroidServicesUtil.jnew_0)
  (define this (new AndroidServicesUtil% [jclass "AndroidServicesUtil"]))
  (AndroidServicesUtil.jinit_0 this)
  this)

(define (AndroidServicesUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AndroidServicesUtil.jstatic_instance)))))



