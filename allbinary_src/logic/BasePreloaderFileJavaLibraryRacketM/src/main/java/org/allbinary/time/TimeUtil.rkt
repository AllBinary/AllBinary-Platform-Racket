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
;; package org.allbinary.time

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Calendar.rkt"
  "../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define TimeUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.time.TimeUtil")
    (define/public (jm_setCalendar_5 _calendar _yearString _monthString _dayString _hourString)
    (let ([_year JR.null][_month JR.null][_day JR.null][_hour JR.null])
      (let/ec jreturn
        (set! _year (JR.i32 (JR.toIntegral _yearString)))
        (set! _month (JR.i32 (JR.toIntegral _monthString)))
        (set! _day (JR.i32 (JR.toIntegral _dayString)))
        (set! _hour (JR.i32 (JR.toIntegral _hourString)))
        (JR.send _calendar jm_set_5 _year _month _day _hour 0))))
    (define/public (jm_setCalendarWithTime_7 _calendar _yearString _monthString _dayString _hourString _minuteString _secondString)
    (let ([_year JR.null][_month JR.null][_day JR.null][_hour JR.null][_minute JR.null][_second JR.null])
      (let/ec jreturn
        (set! _year (JR.i32 (JR.toIntegral _yearString)))
        (set! _month (JR.i32 (JR.toIntegral _monthString)))
        (set! _day (JR.i32 (JR.toIntegral _dayString)))
        (set! _hour (JR.i32 (JR.toIntegral _hourString)))
        (set! _minute (JR.i32 (JR.toIntegral _minuteString)))
        (set! _second (JR.i32 (JR.toIntegral _secondString)))
        (JR.send _calendar jm_set_6 _year _month _day _hour _minute _second))))
    (define/public (jm_setExpirationCalendar_7 _calendar _yearsString _monthsString _daysString _hoursString _minutesString _secondsString)
    (let ([_year JR.null][_month JR.null][_day JR.null][_hour JR.null][_minute JR.null][_second JR.null])
      (let/ec jreturn
        (set! _year (JR.i32 (+ (JR.send _calendar jm_get_1 (Calendar.jstatic_YEAR)) (JR.i32 (JR.toIntegral _yearsString)))))
        (set! _month (JR.i32 (+ (JR.send _calendar jm_get_1 (Calendar.jstatic_MONTH)) (JR.i32 (JR.toIntegral _monthsString)))))
        (set! _day (JR.i32 (+ (JR.send _calendar jm_get_1 (Calendar.jstatic_DAY_OF_MONTH)) (JR.i32 (JR.toIntegral _daysString)))))
        (set! _hour (JR.i32 (+ (JR.send _calendar jm_get_1 (Calendar.jstatic_HOUR)) (JR.i32 (JR.toIntegral _hoursString)))))
        (set! _minute (JR.i32 (+ (JR.send _calendar jm_get_1 (Calendar.jstatic_MINUTE)) (JR.i32 (JR.toIntegral _minutesString)))))
        (set! _second (JR.i32 (+ (JR.send _calendar jm_get_1 (Calendar.jstatic_SECOND)) (JR.i32 (JR.toIntegral _secondsString)))))
        (JR.send _calendar jm_set_6 _year _month _day _hour _minute _second))))
    (define/public (jm_getTotalTime_6 _yearString _monthString _dayString _hourString _minuteString _secondString)
    (let ([_time JR.null][_timeDelta JR.null])
      (let/ec jreturn
        (set! _time (JR.send (TimeUtil.jstatic_calendar) jm_getTimeInMillis_0))
        (JR.send this jm_setExpirationCalendar_7 (TimeUtil.jstatic_calendar) _yearString _monthString _dayString _hourString _minuteString _secondString)
        (set! _timeDelta (JR.send (TimeUtil.jstatic_calendar) jm_getTimeInMillis_0))
        (jreturn (JR.i64 (- _timeDelta _time))))))))
(define (TimeUtil.jclassValue) TimeUtil%)
(JR.registerType "TimeUtil" TimeUtil%)

(define TimeUtil.jcell_instance 'jnone)
(define (TimeUtil.jstatic_instance)
  (when (eq? TimeUtil.jcell_instance 'jnone) (set! TimeUtil.jcell_instance (TimeUtil.jnew_0)))
  TimeUtil.jcell_instance)
(define (TimeUtil.jsetstatic_instance value) (set! TimeUtil.jcell_instance value))

(define TimeUtil.jcell_calendar 'jnone)
(define (TimeUtil.jstatic_calendar)
  (when (eq? TimeUtil.jcell_calendar 'jnone) (set! TimeUtil.jcell_calendar (Calendar.jm_getInstance_0)))
  TimeUtil.jcell_calendar)
(define (TimeUtil.jsetstatic_calendar value) (set! TimeUtil.jcell_calendar value))

(define (TimeUtil.jinit_0 this)
  (void))
(define (TimeUtil.jnew_0)
  (define this (new TimeUtil% [jclass "TimeUtil"]))
  (TimeUtil.jinit_0 this)
  this)

(define (TimeUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TimeUtil.jstatic_instance)))))



