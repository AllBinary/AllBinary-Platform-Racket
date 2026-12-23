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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/util/Set.rkt"
  "../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationWorker.rkt"
  "../../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType.rkt" (GenericProfileDataWorkerType.jstatic_COMPARISON GenericProfileDataWorkerType.jstatic_MOTION)])
(lazy-require ["../../../../../../org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton.rkt" (CapturedBufferedImagesCacheSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/comparison/ImageComparisonWorker.rkt" (ImageComparisonWorker.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/media/image/comparison/motion/MotionRectanglesWorker.rkt" (MotionRectanglesWorker.jnew_1)])
(lazy-require ["./GenericProfileCaptureWorkerFactory.rkt" (GenericProfileCaptureWorkerFactory.jm_getInstance_1)])
(lazy-require ["./CaptureWorkerUtil.rkt" (CaptureWorkerUtil.jm_processProfileActionConditions_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationWorker.rkt"))

(define GenericInputAutomationWorker%
  (class AbstractInputAutomationWorker%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.GenericInputAutomationWorker")
    (field [f_PROCESS_DATA_WORKER_RESULTS JR.null])
    (field [f_lastFrame JR.null])
    (field [f_frame JR.null])
    (field [f_genericProfile JR.null])
    (define/public (jm_processDataWorkerResults_0)
    (let ([_cacheInterface JR.null][_keyArray JR.null][_hashMap JR.null][_set JR.null][_actionNameArray JR.null][_size JR.null][_actionNameString JR.null][_genericProfileAction JR.null][_genericProfileActionScript JR.null][_vector JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this))
        (JR.send this jm_waitForDataWorkers_0)
        (set! _cacheInterface (CapturedBufferedImagesCacheSingleton.jm_getInstance_0))
        (set! _keyArray (JR.send (JR.send _cacheInterface jm_keySet_0) jm_toArray_0))
        (if (> (JR.length _keyArray) 0)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Image Available" this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this))
            (JR.send this jm_setFrame_1 (vector-ref _keyArray (JR.i32 (- (JR.length _keyArray) 1))))
            (when (> (JR.send this jm_getFrame_0) (JR.get-field f_lastFrame this))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Processing new frame: " (JR.str (JR.send this jm_getFrame_0))) this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this))
                (set! _hashMap (JR.send (JR.send (JR.send this jm_getGenericProfile_0) jm_getGenericProfileActions_0) jm_getHashMap_0))
                (set! _set (JR.send _hashMap jm_keySet_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Processing " (JR.str (JR.send _set jm_size_0))) "Actions") this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this))
                (set! _actionNameArray (JR.send _set jm_toArray_0))
                (set! _size (JR.length _actionNameArray))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _actionNameString (vector-ref _actionNameArray _index))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Processing Action: " _actionNameString) this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this))
                    (set! _genericProfileAction (JR.send _hashMap jm_get_1 _actionNameString))
                    (set! _genericProfileActionScript (JR.send _genericProfileAction jm_getGenericProfileActionScript_0))
                    (set! _vector (JR.send _genericProfileActionScript jm_getProfileActionConditionInterfaceVector_0))
                    (CaptureWorkerUtil.jm_processProfileActionConditions_2 _vector (JR.send this jm_getFrame_0)))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (JR.set-field! f_lastFrame this (JR.send this jm_getFrame_0)))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Image Not Available" this (JR.get-field f_PROCESS_DATA_WORKER_RESULTS this)))))))
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (JR.send this jm_startDataWorkers_0)
        (JR.send this jm_processDataWorkerResults_0))))
    (define/public (jm_getGenericProfile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfile this)))))
    (define/public (jm_setGenericProfile_1 _genericProfile)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfile this _genericProfile))))
    (define/public (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))
    (define/public (jm_setFrame_1 _frame)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frame this _frame))))))
(define (GenericInputAutomationWorker.jclassValue) GenericInputAutomationWorker%)
(JR.registerType "GenericInputAutomationWorker" GenericInputAutomationWorker%)

(JR.registerClass! GenericInputAutomationWorker% AbstractInputAutomationWorker% #f)

(define (GenericInputAutomationWorker.jinit_4 this _inputAutomationActionInterface _genericProfile _motionRectangleConstraintsInterface _imageComparatorConstraintsInterface)
  (AbstractInputAutomationWorker.jinit_1 this _inputAutomationActionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_PROCESS_DATA_WORKER_RESULTS this "processDataWorkerResults")
    (set-field! f_lastFrame this (JR.i32 (- 1)))
    
    
    (let ([_vector JR.null][_size JR.null][_genericProfileDataWorkerType JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_setCaptureWorker_1 (GenericProfileCaptureWorkerFactory.jm_getInstance_1 _genericProfile))
        (JR.send this jm_setInputAutomationActionInterface_1 _inputAutomationActionInterface)
        (JR.send this jm_setImageComparisonWorker_1 (ImageComparisonWorker.jnew_1 _imageComparatorConstraintsInterface))
        (JR.send this jm_setMotionRectanglesWorker_1 (MotionRectanglesWorker.jnew_1 _motionRectangleConstraintsInterface))
        (JR.send this jm_setGenericProfile_1 _genericProfile)
        (set! _vector (JR.send (JR.send this jm_getGenericProfile_0) jm_getGenericProfileDataWorkerTypeVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _genericProfileDataWorkerType (JR.send _vector jm_get_1 _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Adding Listener: " (JR.str _genericProfileDataWorkerType)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (if (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_COMPARISON))
                (begin
                (JR.send (JR.send this jm_getCaptureWorker_0) jm_addListenerInterface_1 (JR.send this jm_getImageComparisonWorker_0)))
                (when (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_MOTION))
                (begin
                (JR.send (JR.send this jm_getImageComparisonWorker_0) jm_addListenerInterface_1 (JR.send this jm_getMotionRectanglesWorker_0))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GenericInputAutomationWorker.jnew_4 _inputAutomationActionInterface _genericProfile _motionRectangleConstraintsInterface _imageComparatorConstraintsInterface)
  (JR.clinitChain AbstractInputAutomationWorker%)
  (define this (new GenericInputAutomationWorker% [jclass "GenericInputAutomationWorker"]))
  (GenericInputAutomationWorker.jinit_4 this _inputAutomationActionInterface _genericProfile _motionRectangleConstraintsInterface _imageComparatorConstraintsInterface)
  this)



