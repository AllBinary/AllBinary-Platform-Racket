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
;; package org.allbinary.input.automation.module.generic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType.rkt" (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE)])
(lazy-require ["../../../../../../org/allbinary/input/media/image/capture/ScreenCaptureImagesWorker.rkt" (ScreenCaptureImagesWorker.jnew_0)])
(lazy-require ["./SavedCaptureImagesWorker.rkt" (SavedCaptureImagesWorker.jnew_1)])
(provide (all-defined-out))

(define GenericProfileCaptureWorkerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory")))
(define (GenericProfileCaptureWorkerFactory.jclassValue) GenericProfileCaptureWorkerFactory%)
(JR.registerType "GenericProfileCaptureWorkerFactory" GenericProfileCaptureWorkerFactory%)

(define (GenericProfileCaptureWorkerFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileCaptureWorkerFactory.jnew_0)
  (define this (new GenericProfileCaptureWorkerFactory% [jclass "GenericProfileCaptureWorkerFactory"]))
  (GenericProfileCaptureWorkerFactory.jinit_0 this)
  this)

(define (GenericProfileCaptureWorkerFactory.jm_getInstance_1 _genericProfile)
    (let ([_vector JR.null][_size JR.null][_genericProfileDataWorkerType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (JR.send _genericProfile jm_getGenericProfileDataWorkerTypeVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _genericProfileDataWorkerType (JR.send _vector jm_get_1 _index))
            (if (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (begin
                (jreturn (ScreenCaptureImagesWorker.jnew_0)))
                (when (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (begin
                (jreturn (SavedCaptureImagesWorker.jnew_1 _genericProfileDataWorkerType))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" "No CaptureWorkerInterface specified in GenericProfile")))))



