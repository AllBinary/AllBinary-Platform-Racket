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
;; package org.allbinary.canvas

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Long.rkt"
  "./BaseGameStatistics.rkt")
(lazy-require ["../../../org/allbinary/android/view/BaseViewWrapper.rkt" (BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER)])
(lazy-require ["../../../org/allbinary/android/view/ViewWrapper.rkt" (ViewWrapper.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseGameStatistics.rkt"))

(define AndroidGameStatistics%
  (class BaseGameStatistics%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.canvas.AndroidGameStatistics")
    (inherit/super jm_init_0 jm_toStringAt_1)
    (field [f_view JR.null])
    (field [f_totalOnDraws 0])
    (field [f_ANDROID_STRING_ARRAY JR.null])
    (field [f_TOTAL_ONDRAWS JR.null])
    (field [f_ONDRAWS_RATE JR.null])
    (define/public (jm_initView_1 _view)
    (let ()
      (let/ec jreturn
        (super jm_init_0)
        (JR.set-field! f_view this (ViewWrapper.jnew_1 _view))
        (JR.set-field! f_totalOnDraws this 0))))
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_view this) jm_postInvalidate_0))))
    (define/public (jm_nextOnDraw_0)
    (let ()
      (let/ec jreturn
        (JR.update! (JR.get-field f_totalOnDraws this) jold (JR.i64 (+ jold 1))))))
    (define/override (jm_toStringArray_0)
    (let ([_stringArray JR.null][_index JR.null][_totalTime JR.null])
      (let/ec jreturn
        (set! _stringArray (super jm_toStringArray_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _stringArray))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_ANDROID_STRING_ARRAY this) _index (vector-ref _stringArray _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _totalTime (JR.send (JR.send this jm_getTimeDelayHelper_0) jm_getElapsed_1 (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this))))
        (set! _totalTime (JR.ldiv _totalTime 10000))
        (vector-set! (JR.get-field f_ANDROID_STRING_ARRAY this) 10 (JR.get-field f_TOTAL_ONDRAWS this))
        (vector-set! (JR.get-field f_ANDROID_STRING_ARRAY this) 11 (JR.str (JR.get-field f_totalOnDraws this)))
        (vector-set! (JR.get-field f_ANDROID_STRING_ARRAY this) 12 (JR.get-field f_ONDRAWS_RATE this))
        (vector-set! (JR.get-field f_ANDROID_STRING_ARRAY this) 13 (JR.str (JR.ldiv (JR.get-field f_totalOnDraws this) _totalTime)))
        (jreturn (JR.get-field f_ANDROID_STRING_ARRAY this)))))
    (define/override (jm_toString_0)
    (let ([_totalTime JR.null][_stringBuffer JR.null][_drawsOverTime JR.null])
      (let/ec jreturn
        (set! _totalTime (JR.send (JR.send this jm_getTimeDelayHelper_0) jm_getElapsed_1 (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this))))
        (set! _totalTime (JR.ldiv _totalTime 1000))
        (if (> _totalTime 0)
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (super jm_toStringAt_1 _totalTime))
            (when (> (JR.get-field f_totalOnDraws this) 0)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_TOTAL_ONDRAWS this))
                (JR.send _stringBuffer jm_append_1 (JR.str (JR.get-field f_totalOnDraws this)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_ONDRAWS_RATE this))
                (set! _drawsOverTime (JR.str (JR.ldiv (JR.get-field f_totalOnDraws this) _totalTime)))
                (JR.send _stringBuffer jm_append_1 _drawsOverTime)))
            (jreturn (JR.send _stringBuffer jm_toString_0)))
            (begin
            (jreturn (JR.get-field f_NOT this)))))))))
(define (AndroidGameStatistics.jclassValue) AndroidGameStatistics%)
(JR.registerType "AndroidGameStatistics" AndroidGameStatistics%)

(JR.registerClass! AndroidGameStatistics% BaseGameStatistics% #f)

(define (AndroidGameStatistics.jinit_0 this)
  (BaseGameStatistics.jinit_0 this)
    (set-field! f_view this (BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER))
    
    (set-field! f_ANDROID_STRING_ARRAY this (JR.newArray JR.null 14))
    (set-field! f_TOTAL_ONDRAWS this " Total onDraws: ")
    (set-field! f_ONDRAWS_RATE this " onDraws(/10) Sec: ")
    (let ([_stringUtil JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_ANDROID_STRING_ARRAY this)))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_ANDROID_STRING_ARRAY this) _index (JR.get-field f_EMPTY_STRING _stringUtil)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (AndroidGameStatistics.jnew_0)
  (JR.clinitChain BaseGameStatistics%)
  (define this (new AndroidGameStatistics% [jclass "AndroidGameStatistics"]))
  (AndroidGameStatistics.jinit_0 this)
  this)



