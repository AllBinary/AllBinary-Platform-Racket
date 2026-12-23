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
;; package org.allbinary.input.automation.module.game.test

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/util/Set.rkt"
  "../../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationWorker.rkt")
(lazy-require ["../../../../../../../org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton.rkt" (CapturedBufferedImagesCacheSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationWorker.rkt"))

(define TestInputAutomationCaptureWorker%
  (class AbstractInputAutomationWorker%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker")
    (field [f_genericProfileActions JR.null])
    (field [f_MESSAGE JR.null])
    (field [f_PROCESS_DATA_WORKER_RESULTS JR.null])
    (field [f_IMAGE_AVAILABLE_SO_PROCESSING JR.null])
    (field [f_IMAGE_NOT_AVAILABLE JR.null])
    (define/public (jm_processDataWorkerResults_0)
    (let ([_cacheInterface JR.null][_anyType JR.null][_hashMap JR.null][_set JR.null][_actionNameArray JR.null][_size JR.null][_actionNameString JR.null][_genericProfileAction JR.null][_genericProfileActionScript JR.null][_vector JR.null][_index JR.null])
      (let/ec jreturn
        (set! _cacheInterface (CapturedBufferedImagesCacheSingleton.jm_getInstance_0))
        (if (> (JR.send (JR.send _cacheInterface jm_keySet_0) jm_size_0) 0)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_IMAGE_AVAILABLE_SO_PROCESSING this) this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this))
            (set! _anyType (vector-ref (JR.send (JR.send _cacheInterface jm_keySet_0) jm_toArray_0) 0))
            (set! _hashMap (JR.send (JR.send this jm_getGenericProfileActions_0) jm_getHashMap_0))
            (set! _set (JR.send _hashMap jm_keySet_0))
            (set! _actionNameArray (JR.send _set jm_toArray_0))
            (set! _size (JR.length _actionNameArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _actionNameString (vector-ref _actionNameArray _index))
                (set! _genericProfileAction (JR.send _hashMap jm_get_1 _actionNameString))
                (set! _genericProfileActionScript (JR.send _genericProfileAction jm_getGenericProfileActionScript_0))
                (set! _vector (JR.send _genericProfileActionScript jm_getProfileActionConditionInterfaceVector_0)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _cacheInterface jm_get_1 _anyType))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_IMAGE_NOT_AVAILABLE this) this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this)))))))
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (JR.send this jm_startDataWorkers_0)
        (JR.send this jm_processDataWorkerResults_0))))
    (define/public (jm_getGenericProfileActions_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActions this)))))
    (define/public (jm_setGenericProfileActions_1 _genericProfileActions)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActions this _genericProfileActions))))))
(define (TestInputAutomationCaptureWorker.jclassValue) TestInputAutomationCaptureWorker%)
(JR.registerType "TestInputAutomationCaptureWorker" TestInputAutomationCaptureWorker%)

(JR.registerClass! TestInputAutomationCaptureWorker% AbstractInputAutomationWorker% #f)

(define (TestInputAutomationCaptureWorker.jinit_4 this _inputAutomationActionInterface _genericProfileActions _imageComparatorConstraintsInterface _motionRectangleConstraintsInterface)
  (AbstractInputAutomationWorker.jinit_1 this _inputAutomationActionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (set-field! f_MESSAGE this "GenericInputAutomationCaptureWorker")
    (set-field! f_PROCESS_DATA_WORKER_RESULTS this "processDataWorkerResults")
    (set-field! f_IMAGE_AVAILABLE_SO_PROCESSING this "Image Available so processing")
    (set-field! f_IMAGE_NOT_AVAILABLE this "Image Not Available")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_MESSAGE this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_setGenericProfileActions_1 _genericProfileActions))))
(define (TestInputAutomationCaptureWorker.jnew_4 _inputAutomationActionInterface _genericProfileActions _imageComparatorConstraintsInterface _motionRectangleConstraintsInterface)
  (JR.clinitChain AbstractInputAutomationWorker%)
  (define this (new TestInputAutomationCaptureWorker% [jclass "TestInputAutomationCaptureWorker"]))
  (TestInputAutomationCaptureWorker.jinit_4 this _inputAutomationActionInterface _genericProfileActions _imageComparatorConstraintsInterface _motionRectangleConstraintsInterface)
  this)



