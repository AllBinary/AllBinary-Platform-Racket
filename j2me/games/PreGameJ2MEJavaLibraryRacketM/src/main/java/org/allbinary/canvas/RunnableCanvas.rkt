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
  "../../../org/allbinary/graphics/displayable/MyCanvas.rkt"
  "../../../org/allbinary/thread/RunnableInterface.rkt"
  "../../../java/lang/Thread.rkt")
(lazy-require ["../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/displayable/canvas/NullWaitGameRunnable.rkt" (NullWaitGameRunnable.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/ABSystemWrapper.rkt" (ABSystemWrapper.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/thread/NullThread.rkt" (NullThread.jstatic_NULL_THREAD)])
(lazy-require ["../../../org/allbinary/thread/ThreadObjectUtil.rkt" (ThreadObjectUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./Processor.rkt" (Processor.jm_getInstance_0)])
(lazy-require ["./RunnableCanvasRefreshHelper.rkt" (RunnableCanvasRefreshHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/graphics/displayable/MyCanvas.rkt"))
(provide (all-from-out "../../../org/allbinary/thread/RunnableInterface.rkt"))

(define RunnableCanvas%
  (class MyCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.canvas.RunnableCanvas")
    (field [f_nullUtil JR.null])
    (field [f_stdUtil JR.null])
    (field [f_systemWrapper JR.null])
    (field [f_tsUtil JR.null])
    (field [f_thread JR.null])
    (field [f_currentThread JR.null])
    (field [f_running #f])
    (field [f_loopTimeHelper JR.null])
    (field [f_runnableCanvasRefreshHelper JR.null])
    (field [f_commonLabels JR.null])
    (field [f_threadObjectUtil JR.null])
    (field [f_SET_RUNNING JR.null])
    (field [f_IS_RUNNING JR.null])
    (field [f_THREAD JR.null])
    (field [f_NOT_EQUAL JR.null])
    (field [f_PAUSE_SLEEP JR.null])
    (field [f_START_PAUSE JR.null])
    (field [f_END_PAUSE JR.null])
    (field [f_PROCESS_LOOP_SLEEP JR.null])
    (field [f_pauseWait 0])
    (field [f_notified #f])
    (define/public (jm_initCommands_1 _cmdListener)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)) this "initCommands"))))
    (define/public (jm_isMainCanvas_0)
    (let ()
      (let/ec jreturn
        (if (not (JR.null? (JR.send this jm_getCustomCommandListener_0)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_setThread_1 _thread)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_thread this _thread))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running)
        (when (not (JR.get-field f_running this))
            (begin
            (JR.set-field! f_thread this (NullThread.jstatic_NULL_THREAD))
            (JR.synchronized this (lambda () (void)
                (JR.send (JR.get-field f_threadObjectUtil this) jm_notifyObject_1 this)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_IS_RUNNING this)) jm_appendboolean_1 (JR.get-field f_running this)) jm_toString_0) this (JR.get-field f_SET_RUNNING this)))))
    (define/public (jm_isRunning_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (if (eq? (JR.get-field f_thread this) (JR.get-field f_currentThread this))
            (begin
            (jreturn (JR.get-field f_running this)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_THREAD this))
            (when (not (JR.null? (JR.get-field f_thread this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_thread this) jm_toString_0))))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_NOT_EQUAL this))
            (when (not (JR.null? (JR.get-field f_currentThread this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.get-field f_currentThread this)))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_RUNNING this))
            (jreturn #f))))))
    (define/public (jm_getLoopTimeHelperP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_loopTimeHelper this)))))
    (define/public (jm_setWait_1 _wait)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_delay (JR.get-field f_loopTimeHelper this) _wait)
        (JR.set-field! f_pauseWait this (JR.i64 (* (JR.castIntegral 'LONG _wait) 3)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "setWait - delay: ") jm_appendint_1 (JR.get-field f_delay (JR.get-field f_loopTimeHelper this))) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
    (define/public (jm_getWait_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_delay (JR.get-field f_loopTimeHelper this))))))
    (define/public (jm_setCurrentThread_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentThread this (Thread.jm_currentThread_0)))))
    (define/public (jm_setCurrentThreadFake_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentThread this (JR.get-field f_thread this)))))
    (define/override (jm_showNotify_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "showNotify" _e)))])
            (JR.send this jm_stopWaiting_0)))))
    (define/public (jm_stopWaiting_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_notified this #t)
        (JR.synchronized this (lambda () (void)
            (JR.send (JR.get-field f_threadObjectUtil this) jm_notifyObject_1 this)))
        (JR.send this jm_repaint_0))))
    (define/override (jm_waitOnNotify_1 _wait)
      (if (and (exact-integer? _wait)) (let () 
    (let ()
      (let/ec jreturn
        (when (not (JR.get-field f_notified this))
            (begin
            (if (> _wait 0)
                (begin
                (JR.send (JR.get-field f_threadObjectUtil this) jm_waitObjectFor_2 this (JR.castIntegral 'LONG _wait)))
                (begin
                (JR.send (JR.get-field f_threadObjectUtil this) jm_waitObject_1 this)))))))) (super jm_waitOnNotify_1 _wait)))
    (define/public (jm_processSleep_0)
    (let ()
      (let/ec jreturn
        (Thread.jm_sleep_1 (JR.get-field f_pauseWait this)))))
    (define/public (jm_isPausable_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_processGameSleep_1 _sleep)
    (let ()
      (let/ec jreturn
        (Thread.jm_sleep_1 _sleep))))
    (define/public (jm_processLoopSleep_0)
    (let ([_stringMaker JR.null][_currentTimeMillis JR.null][_elapsedTime JR.null][_wait JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_runnableCanvasRefreshHelper this) jm_process_0)
        (when (JR.send this jm_isPaused_0)
            (begin
            (set! _stringMaker (StringMaker.jnew_0))
            (when (and (JR.send this jm_isRunning_0) (not (JR.send this jm_isSingleThread_0)))
                (begin
                (JR.send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
                (set! _currentTimeMillis (JR.send (JR.get-field f_systemWrapper this) jm_currentTimeMillis_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.get-field f_START_PAUSE this)) jm_appendlong_1 _currentTimeMillis) jm_append_1 (JR.get-field f_PAUSE_SLEEP this)) jm_appendlong_1 (JR.get-field f_pauseWait this)) jm_toString_0) this (JR.get-field f_PROCESS_LOOP_SLEEP this))
                (let/ec jbreak (let jloop () (when (and (and (JR.send this jm_isPaused_0) (JR.send this jm_isRunning_0)) (not (JR.send this jm_isSingleThread_0)))
                        (let/ec jcontinue
                    (JR.send this jm_processSleep_0)
                    (when (not (JR.send this jm_isPausable_0))
                        (begin
                        (JR.send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.get-field f_END_PAUSE this)) jm_appendlong_1 _currentTimeMillis) jm_toString_0) this (JR.get-field f_PROCESS_LOOP_SLEEP this))
                        (jreturn (void))))) (jloop))))))))
        (set! _elapsedTime (JR.send (JR.get-field f_loopTimeHelper this) jm_getElapsedTNT_0))
        (set! _wait (JR.castIntegral 'LONG (JR.get-field f_delay (JR.get-field f_loopTimeHelper this))))
        (if (> _elapsedTime _wait)
            (begin
            (set! _elapsedTime _wait))
            (begin
            (JR.send this jm_processGameSleep_1 (JR.i64 (- _wait _elapsedTime))))))))
    (define/public (jm_isSingleThread_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setCurrentThread_0))))
    (define/public (jm_end2_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))))
(define (RunnableCanvas.jclassValue) RunnableCanvas%)
(JR.registerType "RunnableCanvas" RunnableCanvas%)

(JR.registerClass! RunnableCanvas% MyCanvas% #f)

(define (RunnableCanvas.jinit_3 this _commandListener _childNameList _hasParam)
  (MyCanvas.jinit_2 this (JR.get-field f_UNKNOWN (CommonStrings.jm_getInstance_0)) _childNameList)
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_stdUtil this (StdUtil.jm_getInstance_0))
    (set-field! f_systemWrapper this (ABSystemWrapper.jm_getInstance_0))
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (set-field! f_thread this (NullThread.jstatic_NULL_THREAD))
    (set-field! f_currentThread this (NullThread.jstatic_NULL_THREAD))
    
    (set-field! f_loopTimeHelper this (TimeDelayHelper.jnew_1 (JR.get-field f_WAIT (NullWaitGameRunnable.jm_getInstance_0))))
    (set-field! f_runnableCanvasRefreshHelper this (Processor.jm_getInstance_0))
    (set-field! f_commonLabels this (CommonLabels.jm_getInstance_0))
    (set-field! f_threadObjectUtil this (ThreadObjectUtil.jm_getInstance_0))
    (set-field! f_SET_RUNNING this "setRunning")
    (set-field! f_IS_RUNNING this "isRunning")
    (set-field! f_THREAD this "Thread: ")
    (set-field! f_NOT_EQUAL this " != ")
    (set-field! f_PAUSE_SLEEP this "pause sleep")
    (set-field! f_START_PAUSE this "start pause - game thread sleep at: ")
    (set-field! f_END_PAUSE this "end pause - game thread sleep at: ")
    (set-field! f_PROCESS_LOOP_SLEEP this "processLoopSleep")
    (set-field! f_pauseWait this 0)
    (set-field! f_notified this #f)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "RunnableCanvas delay: ") jm_appendint_1 (JR.get-field f_delay (JR.get-field f_loopTimeHelper this))) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_runnableCanvasRefreshHelper this (RunnableCanvasRefreshHelper.jnew_1 this))
        (if (not (JR.null? _commandListener))
            (begin
            (JR.send this jm_initCommands_1 _commandListener))
            (when _hasParam
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "commandListener was null" this "initCommands")))))))
(define (RunnableCanvas.jnew_3 _commandListener _childNameList _hasParam)
  (JR.clinitChain MyCanvas%)
  (define this (new RunnableCanvas% [jclass "RunnableCanvas"]))
  (RunnableCanvas.jinit_3 this _commandListener _childNameList _hasParam)
  this)



