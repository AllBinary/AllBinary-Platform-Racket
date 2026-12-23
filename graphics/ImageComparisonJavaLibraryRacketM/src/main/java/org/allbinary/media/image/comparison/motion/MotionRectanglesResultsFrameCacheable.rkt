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
  "../../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"
  "../../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define MotionRectanglesResultsFrameCacheable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable")
    (field [f_motionRectangles JR.null])
    (field [f_frame JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))
    (define/public (jm_getMotionRectangles_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionRectangles this)))))
    (define/public (jm_setMotionRectangles_1 _motionRectangles)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionRectangles this _motionRectangles))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.javaClass this))
        (JR.send _stringBuffer jm_append_1 " Frame: ")
        (JR.send _stringBuffer jm_append_1 (JR.toString (JR.send this jm_getKey_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (MotionRectanglesResultsFrameCacheable.jclassValue) MotionRectanglesResultsFrameCacheable%)
(JR.registerType "MotionRectanglesResultsFrameCacheable" MotionRectanglesResultsFrameCacheable%)

(define (MotionRectanglesResultsFrameCacheable.jinit_2 this _motionRectangles _frame)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frame this _frame)
        (JR.send this jm_setMotionRectangles_1 _motionRectangles))))
(define (MotionRectanglesResultsFrameCacheable.jnew_2 _motionRectangles _frame)
  (define this (new MotionRectanglesResultsFrameCacheable% [jclass "MotionRectanglesResultsFrameCacheable"]))
  (MotionRectanglesResultsFrameCacheable.jinit_2 this _motionRectangles _frame)
  this)



