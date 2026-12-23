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
  "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"
  "../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define MotionRectanglesResultsEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent")
    (field [f_frame JR.null])
    (field [f_motionRectangles JR.null])
    (define/public (jm_getMotionRectangles_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionRectangles this)))))
    (define/public (jm_setMotionRectangles_1 _motionRectangles)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionRectangles this _motionRectangles))))
    (define/public (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))))
(define (MotionRectanglesResultsEvent.jclassValue) MotionRectanglesResultsEvent%)
(JR.registerType "MotionRectanglesResultsEvent" MotionRectanglesResultsEvent%)

(JR.registerClass! MotionRectanglesResultsEvent% AllBinaryEventObject% #f)

(define (MotionRectanglesResultsEvent.jinit_3 this _anyType _frame _motionRectangles)
  (AllBinaryEventObject.jinit_1 this _anyType)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_frame this _frame)
        (JR.send this jm_setMotionRectangles_1 _motionRectangles))))
(define (MotionRectanglesResultsEvent.jnew_3 _anyType _frame _motionRectangles)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new MotionRectanglesResultsEvent% [jclass "MotionRectanglesResultsEvent"]))
  (MotionRectanglesResultsEvent.jinit_3 this _anyType _frame _motionRectangles)
  this)



