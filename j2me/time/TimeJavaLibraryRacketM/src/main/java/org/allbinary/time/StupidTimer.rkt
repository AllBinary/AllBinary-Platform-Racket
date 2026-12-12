#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.time

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Boolean.rkt")
(lazy-require ["../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/thread/ThreadObjectUtil.rkt" (ThreadObjectUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define StupidTimer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.time.StupidTimer")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_nullUtil JR.null])
    (field [f_threadObjectUtil JR.null])
    (define/public (jm_visitBool_1 _visitorInterface)
    (let ([_result JR.null][_result2 JR.null])
      (let/ec jreturn
        (set! _result (JR.send _visitorInterface jm_visit_1 (JR.get-field f_NULL_OBJECT (JR.get-field f_nullUtil this))))
        (set! _result2 _result)
        (jreturn _result2))))
    (define/public (jm_visit_2 _visitorInterface _timeDelayHelper)
    (let ([_tookTooLong JR.null][_WAITING_FOR JR.null][_index JR.null])
      (let/ec jreturn
        (set! _tookTooLong #f)
        (set! _WAITING_FOR "Waiting for: ")
        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _WAITING_FOR) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _visitorInterface)) jm_toString_0) this (JR.get-field f_VISIT (JR.get-field f_commonStrings this)))
        (set! _index 0)
        (let/ec jbreak (let jloop () (when (JR.send this jm_visitBool_1 _visitorInterface)
                (let/ec jcontinue
            (when (= (remainder _index 10) 0)
                (begin
                (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _WAITING_FOR) jm_appendint_1 _index) jm_toString_0) this (JR.get-field f_VISIT (JR.get-field f_commonStrings this)))))
            (set! _index (JR.i32 (+ _index 1)))
            (JR.synchronized this (lambda () (void)
                (JR.send (JR.get-field f_threadObjectUtil this) jm_waitObjectFor_2 this 1800)))
            (when (JR.send _timeDelayHelper jm_isTimeTNT_0)
                (begin
                (set! _tookTooLong #t)
                (jbreak (void))))) (jloop))))
        (if _tookTooLong
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_VISIT (JR.get-field f_commonStrings this)) (JR.newException "Exception" (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Took Too Long: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _visitorInterface)) jm_toString_0))))
            (begin
            (PreLogUtil.jm_put_3 (JR.send _timeDelayHelper jm_toString_0) this (JR.get-field f_VISIT (JR.get-field f_commonStrings this))))))))
    (define/public (jm_stopWaiting_0)
    (let ()
      (let/ec jreturn
        (JR.synchronized this (lambda () (void)
            (JR.send (JR.get-field f_threadObjectUtil this) jm_notifyObject_1 this))))))))
(define (StupidTimer.jclassValue) StupidTimer%)
(JR.registerType "StupidTimer" StupidTimer%)

(define (StupidTimer.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_threadObjectUtil this (ThreadObjectUtil.jm_getInstance_0))
  (void))
(define (StupidTimer.jnew_0)
  (define this (new StupidTimer% [jclass "StupidTimer"]))
  (StupidTimer.jinit_0 this)
  this)



