#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.time

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Calendar.rkt"
  "./TimeTypeUtil.rkt")
(lazy-require ["../../../org/junit/jupiter/api/Assertions.rkt" (Assertions.jm_assertEquals_3 Assertions.jm_assertTrue_2 Assertions.jm_assertFalse_2 Assertions.jm_assertFalse_1 Assertions.jm_assertEquals_2 Assertions.jm_assertSame_2)])
(provide (all-defined-out))

(define TimeTypeTest%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.time.TimeTypeTest")
    (define/public (jm_isNight_returnsTrue_for_hours_less_than_6_0)
    (let ([_util JR.null][_h JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.typedArray #\I (vector 0 1 2 3 4 5)) (lambda (_h)
                (let/ec jcontinue
            (set! _util (TimeTypeTest_TestableTimeTypeUtil.jnew_1 _h))
            (Assertions.jm_assertTrue_2 (JR.send _util jm_isNight_0) (JR.concat "Expected night for hour=" (JR.str _h))))))))))
    (define/public (jm_isNight_returnsTrue_for_hours_greater_than_18_0)
    (let ([_util JR.null][_h JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.typedArray #\I (vector 19 20 21 22 23)) (lambda (_h)
                (let/ec jcontinue
            (set! _util (TimeTypeTest_TestableTimeTypeUtil.jnew_1 _h))
            (Assertions.jm_assertTrue_2 (JR.send _util jm_isNight_0) (JR.concat "Expected night for hour=" (JR.str _h))))))))))
    (define/public (jm_isNight_returnsFalse_for_boundary_hours_6_and_18_0)
    (let ([_util JR.null][_h JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.typedArray #\I (vector 6 18)) (lambda (_h)
                (let/ec jcontinue
            (set! _util (TimeTypeTest_TestableTimeTypeUtil.jnew_1 _h))
            (Assertions.jm_assertFalse_2 (JR.send _util jm_isNight_0) (JR.concat "Expected day for boundary hour=" (JR.str _h))))))))))
    (define/public (jm_getNightOrDay_returns_expected_label_0)
    (let ([_nightUtil JR.null][_dayUtil JR.null])
      (let/ec jreturn
        (set! _nightUtil (TimeTypeTest_TestableTimeTypeUtil.jnew_1 0))
        (Assertions.jm_assertEquals_2 (JR.get-field f_NIGHT _nightUtil) (JR.send _nightUtil jm_getNightOrDay_0))
        (set! _dayUtil (TimeTypeTest_TestableTimeTypeUtil.jnew_1 12))
        (Assertions.jm_assertEquals_2 (JR.get-field f_DAY _dayUtil) (JR.send _dayUtil jm_getNightOrDay_0)))))
    (define/public (jm_getHourOfDay_long_converts_epoch_to_local_hour_0)
    (let ([_util JR.null][_millis JR.null][_h JR.null])
      (let/ec jreturn
        (set! _util (TimeTypeUtil.jnew_0))
        (let/ec jbreak (JR.forEach (JR.typedArray #\I (vector 0 6 12 18 23)) (lambda (_h)
                (let/ec jcontinue
            (set! _millis (TimeTypeTest.jm_millisForHourLocal_1 _h))
            (Assertions.jm_assertEquals_3 _h (JR.send _util jm_getHourOfDay_1 _millis) (JR.concat "Hour mismatch for h=" (JR.str _h))))))))))
    (define/public (jm_isNight_long_expected_ranges_0)
    (let ([_util JR.null][_millis JR.null][_h JR.null])
      (let/ec jreturn
        (set! _util (TimeTypeUtil.jnew_0))
        (let/ec jbreak (JR.forEach (JR.typedArray #\I (vector 0 1 2 3 4 5 19 20 21 22 23)) (lambda (_h)
                (let/ec jcontinue
            (set! _millis (TimeTypeTest.jm_millisForHourLocal_1 _h))
            (Assertions.jm_assertTrue_2 (JR.send _util jm_isNight_1 _millis) (JR.concat "Expected night for hour=" (JR.str _h)))))))
        (let/ec jbreak (JR.forEach (JR.typedArray #\I (vector 6 7 12 18)) (lambda (_h)
                (let/ec jcontinue
            (set! _millis (TimeTypeTest.jm_millisForHourLocal_1 _h))
            (Assertions.jm_assertFalse_2 (JR.send _util jm_isNight_1 _millis) (JR.concat "Expected day for hour=" (JR.str _h))))))))))
    (define/public (jm_getNightOrDay_long_consistency_0)
    (let ([_util JR.null][_nightMillis JR.null][_dayMillis JR.null])
      (let/ec jreturn
        (set! _util (TimeTypeUtil.jnew_0))
        (set! _nightMillis (TimeTypeTest.jm_millisForHourLocal_1 0))
        (set! _dayMillis (TimeTypeTest.jm_millisForHourLocal_1 12))
        (Assertions.jm_assertEquals_2 (JR.get-field f_NIGHT _util) (JR.send _util jm_getNightOrDay_1 _nightMillis))
        (Assertions.jm_assertEquals_2 (JR.get-field f_DAY _util) (JR.send _util jm_getNightOrDay_1 _dayMillis)))))
    (define/public (jm_boundaries_day_for_long_based_api_0)
    (let ([_util JR.null][_millis JR.null][_h JR.null])
      (let/ec jreturn
        (set! _util (TimeTypeUtil.jnew_0))
        (let/ec jbreak (JR.forEach (JR.typedArray #\I (vector 6 18)) (lambda (_h)
                (let/ec jcontinue
            (set! _millis (TimeTypeTest.jm_millisForHourLocal_1 _h))
            (Assertions.jm_assertFalse_1 (JR.send _util jm_isNight_1 _millis))
            (Assertions.jm_assertEquals_2 (JR.get-field f_DAY _util) (JR.send _util jm_getNightOrDay_1 _millis)))))))))
    (define/public (jm_constants_accessible_and_stable_0)
    (let ([_util JR.null])
      (let/ec jreturn
        (set! _util (TimeTypeUtil.jnew_0))
        (Assertions.jm_assertEquals_2 "Night" (JR.get-field f_NIGHT _util))
        (Assertions.jm_assertEquals_2 "Day" (JR.get-field f_DAY _util)))))
    (define/public (jm_getInstance_returns_same_singleton_0)
    (let ([_a JR.null][_b JR.null])
      (let/ec jreturn
        (set! _a (TimeTypeUtil.jm_getInstance_0))
        (set! _b (TimeTypeUtil.jm_getInstance_0))
        (Assertions.jm_assertSame_2 _a _b))))))
(define (TimeTypeTest.jclassValue) TimeTypeTest%)
(JR.registerType "TimeTypeTest" TimeTypeTest%)

(define (TimeTypeTest.jinit_0 this)
  (void))
(define (TimeTypeTest.jnew_0)
  (define this (new TimeTypeTest% [jclass "TimeTypeTest"]))
  (TimeTypeTest.jinit_0 this)
  this)

(define (TimeTypeTest.jm_millisForHourLocal_1 _hour)
    (let ([_cal JR.null])
      (let/ec jreturn
        (set! _cal (Calendar.jm_getInstance_0))
        (JR.send _cal jm_set_2 (Calendar.jstatic_HOUR_OF_DAY) _hour)
        (JR.send _cal jm_set_2 (Calendar.jstatic_MINUTE) 0)
        (JR.send _cal jm_set_2 (Calendar.jstatic_SECOND) 0)
        (JR.send _cal jm_set_2 (Calendar.jstatic_MILLISECOND) 0)
        (jreturn (JR.send _cal jm_getTimeInMillis_0)))))

(define TimeTypeTest_TestableTimeTypeUtil%
  (class TimeTypeUtil%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.time.TimeTypeTest_TestableTimeTypeUtil")
    (field [f_hour 0])
    (define/override (jm_getHourOfDay_0)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_hour this)))))))
(define (TimeTypeTest_TestableTimeTypeUtil.jclassValue) TimeTypeTest_TestableTimeTypeUtil%)
(JR.registerType "TimeTypeTest_TestableTimeTypeUtil" TimeTypeTest_TestableTimeTypeUtil%)

(JR.registerClass! TimeTypeTest_TestableTimeTypeUtil% TimeTypeUtil% #f)

(define (TimeTypeTest_TestableTimeTypeUtil.jinit_1 this _hour)
  (TimeTypeUtil.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_hour this _hour))))
(define (TimeTypeTest_TestableTimeTypeUtil.jnew_1 _hour)
  (JR.clinitChain TimeTypeUtil%)
  (define this (new TimeTypeTest_TestableTimeTypeUtil% [jclass "TimeTypeTest_TestableTimeTypeUtil"]))
  (TimeTypeTest_TestableTimeTypeUtil.jinit_1 this _hour)
  this)




