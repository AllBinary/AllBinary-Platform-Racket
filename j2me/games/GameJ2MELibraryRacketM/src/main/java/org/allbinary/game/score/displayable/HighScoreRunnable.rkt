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
;; package org.allbinary.game.score.displayable

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/thread/ARunnable.rkt")
(lazy-require ["../../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../../org/allbinary/logic/ABSystemWrapper.rkt" (ABSystemWrapper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/thread/ARunnable.rkt"))

(define HighScoreRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.displayable.HighScoreRunnable")
    (field [f_highScoresCanvas JR.null])
    (define/override (jm_run_0)
    (let ([_commonStrings JR.null][_logUtil JR.null][_highScoresCanvas JR.null][_isHTML JR.null][_stringMaker JR.null][_systemWrapper JR.null][_currentTimeMillis JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _highScoresCanvas (JR.get-field f_highScoresCanvas this))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (set! _isHTML (J2MEUtil.jm_isHTML_0))
            (when (not _isHTML)
                (begin
                (let/ec jbreak (let jloop () (when (not (JR.get-field f_hasPainted _highScoresCanvas))
                        (let/ec jcontinue
                    (void)) (jloop))))
                (JR.set-field! f_hasPainted _highScoresCanvas #f)))
            (set! _stringMaker (StringMaker.jnew_0))
            (set! _systemWrapper (ABSystemWrapper.jm_getInstance_0))
            (set! _currentTimeMillis (JR.send _systemWrapper jm_currentTimeMillis_0))
            (JR.send _logUtil jm_putF_3 (JR.send (JR.send (JR.send _stringMaker jm_append_1 "HighScoresCanvas - Request repaint to be sure: ") jm_appendlong_1 _currentTimeMillis) jm_toString_0) this (JR.get-field f_RUN _commonStrings))
            (JR.send (JR.get-field f_repaintBehavior _highScoresCanvas) jm_onChangeRepaint_1 _highScoresCanvas)
            (when (not _isHTML)
                (begin
                (let/ec jbreak (let jloop () (when (not (JR.get-field f_hasPainted _highScoresCanvas))
                        (let/ec jcontinue
                    (void)) (jloop))))))
            (JR.send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
            (JR.send _logUtil jm_putF_3 (JR.send (JR.send (JR.send _stringMaker jm_append_1 "HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ") jm_appendlong_1 _currentTimeMillis) jm_toString_0) this (JR.get-field f_RUN _commonStrings))
            (JR.send _highScoresCanvas jm_executeUpdate_0)))))))
(define (HighScoreRunnable.jclassValue) HighScoreRunnable%)
(JR.registerType "HighScoreRunnable" HighScoreRunnable%)

(JR.registerClass! HighScoreRunnable% ARunnable% #f)

(define (HighScoreRunnable.jinit_1 this _highScoresCanvas)
  (ARunnable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_highScoresCanvas this _highScoresCanvas))))
(define (HighScoreRunnable.jnew_1 _highScoresCanvas)
  (JR.clinitChain ARunnable%)
  (define this (new HighScoreRunnable% [jclass "HighScoreRunnable"]))
  (HighScoreRunnable.jinit_1 this _highScoresCanvas)
  this)



