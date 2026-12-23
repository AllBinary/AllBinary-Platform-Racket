#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.time

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Calendar.rkt")
(provide (all-defined-out))

(define TimeTypeUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.time.TimeTypeUtil")
    (field [f_NIGHT JR.null])
    (field [f_DAY JR.null])
    (define/public (jm_isNight_0)
    (let ([_hoursOfDay JR.null])
      (let/ec jreturn
        (set! _hoursOfDay (JR.send this jm_getHourOfDay_0))
        (jreturn (or (< _hoursOfDay 6) (> _hoursOfDay 18))))))
    (define/public (jm_getHourOfDay_0)
    (let ([_calendar JR.null])
      (let/ec jreturn
        (set! _calendar (Calendar.jm_getInstance_0))
        (jreturn (JR.send _calendar jm_get_1 (Calendar.jstatic_HOUR_OF_DAY))))))
    (define/public (jm_getNightOrDay_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send this jm_isNight_0) (JR.get-field f_NIGHT this) (JR.get-field f_DAY this))))))
    (define/public (jm_getHourOfDay_1 _timeInMillis)
    (let ([_calendar JR.null])
      (let/ec jreturn
        (set! _calendar (Calendar.jm_getInstance_0))
        (JR.send _calendar jm_setTimeInMillis_1 _timeInMillis)
        (jreturn (JR.send _calendar jm_get_1 (Calendar.jstatic_HOUR_OF_DAY))))))
    (define/public (jm_isNight_1 _timeInMillis)
    (let ([_hoursOfDay JR.null])
      (let/ec jreturn
        (set! _hoursOfDay (JR.send this jm_getHourOfDay_1 _timeInMillis))
        (jreturn (or (< _hoursOfDay 6) (> _hoursOfDay 18))))))
    (define/public (jm_getNightOrDay_1 _timeInMillis)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send this jm_isNight_1 _timeInMillis) (JR.get-field f_NIGHT this) (JR.get-field f_DAY this))))))))
(define (TimeTypeUtil.jclassValue) TimeTypeUtil%)
(JR.registerType "TimeTypeUtil" TimeTypeUtil%)

(define TimeTypeUtil.jcell_instance 'jnone)
(define (TimeTypeUtil.jstatic_instance)
  (when (eq? TimeTypeUtil.jcell_instance 'jnone) (set! TimeTypeUtil.jcell_instance (TimeTypeUtil.jnew_0)))
  TimeTypeUtil.jcell_instance)
(define (TimeTypeUtil.jsetstatic_instance value) (set! TimeTypeUtil.jcell_instance value))

(define (TimeTypeUtil.jinit_0 this)
    (set-field! f_NIGHT this "Night")
    (set-field! f_DAY this "Day")
  (void))
(define (TimeTypeUtil.jnew_0)
  (define this (new TimeTypeUtil% [jclass "TimeTypeUtil"]))
  (TimeTypeUtil.jinit_0 this)
  this)

(define (TimeTypeUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TimeTypeUtil.jstatic_instance)))))



