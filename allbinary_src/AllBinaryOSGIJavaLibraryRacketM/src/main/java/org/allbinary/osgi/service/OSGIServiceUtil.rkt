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
;; package org.allbinary.osgi.service

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define OSGIServiceUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.osgi.service.OSGIServiceUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_getServicesObjectVector_2 _bundleContext _serviceReferences)
    (let ([_vector JR.null][_size JR.null][_serviceReference JR.null][_osgiServiceInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (when (not (JR.null? _serviceReferences))
            (begin
            (set! _size (JR.length _serviceReferences))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Service References: " (JR.str _size)) this "getServicesObjectVector")
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _serviceReference (vector-ref _serviceReferences _index))
                (when (not (JR.null? _serviceReference))
                    (begin
                    (set! _osgiServiceInterface (JR.send _bundleContext jm_getService_1 _serviceReference))
                    (when (JR.null? _osgiServiceInterface)
                        (begin
                        (raise (JR.newException "Exception" "No Service For Reference"))))
                    (JR.send _vector jm_add_1 _osgiServiceInterface))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _vector))))))
(define (OSGIServiceUtil.jclassValue) OSGIServiceUtil%)
(JR.registerType "OSGIServiceUtil" OSGIServiceUtil%)

(define OSGIServiceUtil.jcell_instance 'jnone)
(define (OSGIServiceUtil.jstatic_instance)
  (when (eq? OSGIServiceUtil.jcell_instance 'jnone) (set! OSGIServiceUtil.jcell_instance (OSGIServiceUtil.jnew_0)))
  OSGIServiceUtil.jcell_instance)
(define (OSGIServiceUtil.jsetstatic_instance value) (set! OSGIServiceUtil.jcell_instance value))

(define (OSGIServiceUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (OSGIServiceUtil.jnew_0)
  (define this (new OSGIServiceUtil% [jclass "OSGIServiceUtil"]))
  (OSGIServiceUtil.jinit_0 this)
  this)

(define (OSGIServiceUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OSGIServiceUtil.jstatic_instance)))))



