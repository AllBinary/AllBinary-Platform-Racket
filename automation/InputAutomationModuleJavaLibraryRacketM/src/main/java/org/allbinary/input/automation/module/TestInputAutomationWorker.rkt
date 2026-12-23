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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/input/media/image/capture/ScreenCaptureImagesWorker.rkt" (ScreenCaptureImagesWorker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/image/comparison/SaveImageComparisonWorker.rkt" (SaveImageComparisonWorker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/image/comparison/motion/SaveMotionRectanglesResultsWorker.rkt" (SaveMotionRectanglesResultsWorker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/image/comparison/motion/TestInputForMotionRectanglesResultsWorker.rkt" (TestInputForMotionRectanglesResultsWorker.jnew_0)])
(provide (all-defined-out))

(define TestInputAutomationWorker%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.TestInputAutomationWorker")
    (field [f_captureWorker JR.null])
    (field [f_imageComparisonWorker JR.null])
    (field [f_motionRectanglesWorker JR.null])
    (field [f_changedPixelsImageComparisonResultsWorker JR.null])
    (field [f_saveMotionRectanglesAsImagesWorker JR.null])
    (field [f_moveMouseToFirstMotionRectanglesResultsWorker JR.null])))
(define (TestInputAutomationWorker.jclassValue) TestInputAutomationWorker%)
(JR.registerType "TestInputAutomationWorker" TestInputAutomationWorker%)

(define (TestInputAutomationWorker.jinit_0 this)
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_captureWorker this (ScreenCaptureImagesWorker.jnew_0))
        (JR.set-field! f_changedPixelsImageComparisonResultsWorker this (SaveImageComparisonWorker.jnew_0))
        (JR.set-field! f_saveMotionRectanglesAsImagesWorker this (SaveMotionRectanglesResultsWorker.jnew_0))
        (JR.set-field! f_moveMouseToFirstMotionRectanglesResultsWorker this (TestInputForMotionRectanglesResultsWorker.jnew_0))
        (JR.send (JR.get-field f_motionRectanglesWorker this) jm_addListenerInterface_1 (JR.get-field f_saveMotionRectanglesAsImagesWorker this))
        (JR.send (JR.get-field f_motionRectanglesWorker this) jm_addListenerInterface_1 (JR.get-field f_moveMouseToFirstMotionRectanglesResultsWorker this))
        (JR.send (JR.get-field f_imageComparisonWorker this) jm_addListenerInterface_1 (JR.get-field f_changedPixelsImageComparisonResultsWorker this))
        (JR.send (JR.get-field f_imageComparisonWorker this) jm_addListenerInterface_1 (JR.get-field f_motionRectanglesWorker this))
        (JR.send (JR.get-field f_captureWorker this) jm_addListenerInterface_1 (JR.get-field f_imageComparisonWorker this)))))
(define (TestInputAutomationWorker.jnew_0)
  (define this (new TestInputAutomationWorker% [jclass "TestInputAutomationWorker"]))
  (TestInputAutomationWorker.jinit_0 this)
  this)



