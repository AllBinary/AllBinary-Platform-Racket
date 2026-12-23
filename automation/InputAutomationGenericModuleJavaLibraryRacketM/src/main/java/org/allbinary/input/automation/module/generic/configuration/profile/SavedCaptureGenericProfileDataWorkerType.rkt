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
;; package org.allbinary.input.automation.module.generic.configuration.profile

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "./GenericProfileDataWorkerType.rkt")
(lazy-require ["../../../../../../../../org/allbinary/input/media/image/InputImageType.rkt" (InputImageType.jstatic_CAPTURE)])
(provide (all-defined-out))
(provide (all-from-out "./GenericProfileDataWorkerType.rkt"))

(define SavedCaptureGenericProfileDataWorkerType%
  (class GenericProfileDataWorkerType%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType")
    (field [f_path JR.null])
    (field [f_lastFrame 0])
    (define/public (jm_getPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_path this)))))
    (define/public (jm_setPath_1 _path)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_path this _path))))
    (define/public (jm_getLastFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastFrame this)))))
    (define/public (jm_setLastFrame_1 _lastFrame)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lastFrame this _lastFrame))))))
(define (SavedCaptureGenericProfileDataWorkerType.jclassValue) SavedCaptureGenericProfileDataWorkerType%)
(JR.registerType "SavedCaptureGenericProfileDataWorkerType" SavedCaptureGenericProfileDataWorkerType%)

(JR.registerClass! SavedCaptureGenericProfileDataWorkerType% GenericProfileDataWorkerType% #f)

(define SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE 'jnone)
(define (SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE)
  (JR.clinitChain GenericProfileDataWorkerType%)
  (when (eq? SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE 'jnone) (set! SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE (SavedCaptureGenericProfileDataWorkerType.jnew_3 (JR.concat "Saved " (JR.send (InputImageType.jstatic_CAPTURE) jm_getName_0)) "c:\\share\\captures\\2\\" 100)))
  SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE)
(define (SavedCaptureGenericProfileDataWorkerType.jsetstatic_SAVED_CAPTURE value)
  (JR.clinitChain GenericProfileDataWorkerType%) (set! SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE value))

(define (SavedCaptureGenericProfileDataWorkerType.jinit_3 this _name _path _lastFrame)
  (GenericProfileDataWorkerType.jinit_1 this _name)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setPath_1 _path)
        (JR.send this jm_setLastFrame_1 _lastFrame))))
(define (SavedCaptureGenericProfileDataWorkerType.jnew_3 _name _path _lastFrame)
  (JR.clinitChain GenericProfileDataWorkerType%)
  (define this (new SavedCaptureGenericProfileDataWorkerType% [jclass "SavedCaptureGenericProfileDataWorkerType"]))
  (SavedCaptureGenericProfileDataWorkerType.jinit_3 this _name _path _lastFrame)
  this)



