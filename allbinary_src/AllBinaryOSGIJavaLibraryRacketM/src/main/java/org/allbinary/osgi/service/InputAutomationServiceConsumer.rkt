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
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./OSGIServiceUtil.rkt" (OSGIServiceUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define InputAutomationServiceConsumer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.osgi.service.InputAutomationServiceConsumer")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_osgiServiceUtil JR.null])
    (field [f_registryName JR.null])
    (field [f_bundleContext JR.null])
    (field [f_osgiServiceVisitorInterface JR.null])
    (define/public (jm_process_0)
    (let ([_vector JR.null][_size JR.null][_osgiServiceInterface JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (set! _vector (JR.send (JR.get-field f_osgiServiceUtil this) jm_getServicesObjectVector_2 (JR.send this jm_getBundleContext_0) (JR.send this jm_getServiceReferences_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Processing " (JR.str (JR.send _vector jm_size_0))) " Services") this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (set! _size (JR.send _vector jm_size_0))
        (set! _osgiServiceInterface JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _osgiServiceInterface (JR.send _vector jm_get_1 _index))
            (when (not (JR.send (JR.send this jm_getOsgiServiceVisitorInterface_0) jm_visit_1 _osgiServiceInterface))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Unable to process service: " (JR.str _osgiServiceInterface)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getServiceReferences_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_getBundleContext_0) jm_getServiceReferences_2 (JR.send this jm_getRegistryName_0) JR.null)))))
    (define/public (jm_getBundleContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bundleContext this)))))
    (define/public (jm_setBundleContext_1 _aBundleContext)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_bundleContext this _aBundleContext))))
    (define/public (jm_getRegistryName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_registryName this)))))
    (define/public (jm_setRegistryName_1 _registryName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_registryName this _registryName))))
    (define/public (jm_getOsgiServiceVisitorInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_osgiServiceVisitorInterface this)))))
    (define/public (jm_setOsgiServiceVisitorInterface_1 _osgiServiceVisitorInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_osgiServiceVisitorInterface this _osgiServiceVisitorInterface))))))
(define (InputAutomationServiceConsumer.jclassValue) InputAutomationServiceConsumer%)
(JR.registerType "InputAutomationServiceConsumer" InputAutomationServiceConsumer%)

(define (InputAutomationServiceConsumer.jinit_3 this _registryName _bundleContext _osgiServiceVisitorInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_osgiServiceUtil this (OSGIServiceUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRegistryName_1 _registryName)
        (JR.send this jm_setBundleContext_1 _bundleContext)
        (JR.send this jm_setOsgiServiceVisitorInterface_1 _osgiServiceVisitorInterface))))
(define (InputAutomationServiceConsumer.jnew_3 _registryName _bundleContext _osgiServiceVisitorInterface)
  (define this (new InputAutomationServiceConsumer% [jclass "InputAutomationServiceConsumer"]))
  (InputAutomationServiceConsumer.jinit_3 this _registryName _bundleContext _osgiServiceVisitorInterface)
  this)



