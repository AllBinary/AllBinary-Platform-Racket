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
;; package org.allbinary.media.image.comparison.motion

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/BasicEventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/BasicEventListenerInterface.rkt"))

(define MotionRectanglesResultsListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener")
    (define/public (jm_onMotionRectanglesImageComparisonResultsEvent_1 _motionRectanglesImageComparisonResultsEvent)
      (raise (JR.newException "AbstractMethodError" "onMotionRectanglesImageComparisonResultsEvent")))))
(define (MotionRectanglesResultsListener.jclassValue) MotionRectanglesResultsListener%)
(JR.registerType "MotionRectanglesResultsListener" MotionRectanglesResultsListener%)

(define (MotionRectanglesResultsListener.jinit_0 this)
  (void))
(define (MotionRectanglesResultsListener.jnew_0)
  (define this (new MotionRectanglesResultsListener% [jclass "MotionRectanglesResultsListener"]))
  (MotionRectanglesResultsListener.jinit_0 this)
  this)



