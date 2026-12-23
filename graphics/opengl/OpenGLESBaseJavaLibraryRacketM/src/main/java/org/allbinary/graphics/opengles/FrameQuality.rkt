#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; Sample only consecutive frames from the same driving scene. Times are monotonic milliseconds. 
(define FrameQuality%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.FrameQuality")
    (field [f_scene 0])
    (field [f_previous 0])
    (field [f_readyAt 0])
    (field [f_elapsed 0])
    (field [f_count 0])
    (field [f_late 0])
    (field [f_slowWindows 0])
    (field [f_averageMs 0])
    (field [f_latePercent 0])
    (define/public (jm_averageMs_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_averageMs this)))))
    (define/public (jm_latePercent_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_latePercent this)))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scene this (FrameQuality.jstatic_NONE))
        (JR.set-field! f_slowWindows this 0))))
    (define/public (jm_sample_4 _now _currentScene _targetMs _level)
    (let ([_delta JR.null][_slow JR.null])
      (let/ec jreturn
        (set! _delta (JR.i64 (- _now (JR.get-field f_previous this))))
        (JR.set-field! f_previous this _now)
        (when (or (or (or (not (= _currentScene (FrameQuality.jstatic_DEMO))) (not (= _currentScene (JR.get-field f_scene this)))) (<= _delta 0)) (> _delta 500))
            (begin
            (JR.set-field! f_scene this _currentScene)
            (JR.set-field! f_readyAt this (JR.i64 (+ _now (FrameQuality.jstatic_WINDOW_MS))))
            (JR.set-field! f_elapsed this 0)
            (JR.set-field! f_count this 0)
            (JR.set-field! f_late this 0)
            (JR.set-field! f_slowWindows this 0)
            (jreturn (JR.i32 (- 1)))))
        (when (< _now (JR.get-field f_readyAt this))
            (begin
            (jreturn (JR.i32 (- 1)))))
        (JR.update! (JR.get-field f_elapsed this) jold (JR.i64 (+ jold _delta)))
        (JR.update! (JR.get-field f_count this) jold (JR.i32 (+ jold 1)))
        (when (> _delta (JR.i32 (+ _targetMs (FrameQuality.jstatic_CLOCK_TOLERANCE_MS))))
            (begin
            (JR.update! (JR.get-field f_late this) jold (JR.i32 (+ jold 1)))))
        (when (< (JR.get-field f_elapsed this) (FrameQuality.jstatic_WINDOW_MS))
            (begin
            (jreturn (JR.i32 (- 1)))))
        (JR.set-field! f_averageMs this (JR.castIntegral 'INT (JR.ldiv (JR.i64 (+ (JR.get-field f_elapsed this) (JR.idiv (JR.get-field f_count this) 2))) (JR.get-field f_count this))))
        (JR.set-field! f_latePercent this (JR.idiv (JR.i32 (* (JR.get-field f_late this) 100)) (JR.get-field f_count this)))
        (set! _slow (or (>= (JR.get-field f_latePercent this) (FrameQuality.jstatic_LATE_LIMIT_PERCENT)) (and (>= (JR.get-field f_latePercent this) 10) (> (JR.get-field f_averageMs this) (JR.i32 (+ _targetMs (FrameQuality.jstatic_CLOCK_TOLERANCE_MS)))))))
        (JR.set-field! f_elapsed this 0)
        (JR.set-field! f_count this 0)
        (JR.set-field! f_late this 0)
        (when (not _slow)
            (begin
            (JR.set-field! f_slowWindows this 0)
            (jreturn _level)))
        (JR.update! (JR.get-field f_slowWindows this) jold (JR.i32 (+ jold 1)))
        (when (and (< (JR.get-field f_slowWindows this) 2) (< (JR.get-field f_averageMs this) (JR.idiv (JR.i32 (* _targetMs 3)) 2)))
            (begin
            (jreturn (JR.i32 (- 1)))))
        (JR.set-field! f_slowWindows this 0)
        (JR.set-field! f_readyAt this (JR.i64 (+ _now 750)))
        (jreturn (max (FrameQuality.jstatic_LEGACY) (JR.i32 (- _level 1)))))))))
(define (FrameQuality.jclassValue) FrameQuality%)
(JR.registerType "FrameQuality" FrameQuality%)

(define FrameQuality.jcell_LEGACY 'jnone)
(define (FrameQuality.jstatic_LEGACY)
  (when (eq? FrameQuality.jcell_LEGACY 'jnone) (set! FrameQuality.jcell_LEGACY 0))
  FrameQuality.jcell_LEGACY)
(define (FrameQuality.jsetstatic_LEGACY value) (set! FrameQuality.jcell_LEGACY value))

(define FrameQuality.jcell_LOW 'jnone)
(define (FrameQuality.jstatic_LOW)
  (when (eq? FrameQuality.jcell_LOW 'jnone) (set! FrameQuality.jcell_LOW 1))
  FrameQuality.jcell_LOW)
(define (FrameQuality.jsetstatic_LOW value) (set! FrameQuality.jcell_LOW value))

(define FrameQuality.jcell_MEDIUM 'jnone)
(define (FrameQuality.jstatic_MEDIUM)
  (when (eq? FrameQuality.jcell_MEDIUM 'jnone) (set! FrameQuality.jcell_MEDIUM 2))
  FrameQuality.jcell_MEDIUM)
(define (FrameQuality.jsetstatic_MEDIUM value) (set! FrameQuality.jcell_MEDIUM value))

(define FrameQuality.jcell_HIGH 'jnone)
(define (FrameQuality.jstatic_HIGH)
  (when (eq? FrameQuality.jcell_HIGH 'jnone) (set! FrameQuality.jcell_HIGH 3))
  FrameQuality.jcell_HIGH)
(define (FrameQuality.jsetstatic_HIGH value) (set! FrameQuality.jcell_HIGH value))

(define FrameQuality.jcell_ULTRA 'jnone)
(define (FrameQuality.jstatic_ULTRA)
  (when (eq? FrameQuality.jcell_ULTRA 'jnone) (set! FrameQuality.jcell_ULTRA 4))
  FrameQuality.jcell_ULTRA)
(define (FrameQuality.jsetstatic_ULTRA value) (set! FrameQuality.jcell_ULTRA value))

(define FrameQuality.jcell_NONE 'jnone)
(define (FrameQuality.jstatic_NONE)
  (when (eq? FrameQuality.jcell_NONE 'jnone) (set! FrameQuality.jcell_NONE 0))
  FrameQuality.jcell_NONE)
(define (FrameQuality.jsetstatic_NONE value) (set! FrameQuality.jcell_NONE value))

(define FrameQuality.jcell_DEMO 'jnone)
(define (FrameQuality.jstatic_DEMO)
  (when (eq? FrameQuality.jcell_DEMO 'jnone) (set! FrameQuality.jcell_DEMO 1))
  FrameQuality.jcell_DEMO)
(define (FrameQuality.jsetstatic_DEMO value) (set! FrameQuality.jcell_DEMO value))

(define FrameQuality.jcell_GAME_START 'jnone)
(define (FrameQuality.jstatic_GAME_START)
  (when (eq? FrameQuality.jcell_GAME_START 'jnone) (set! FrameQuality.jcell_GAME_START 2))
  FrameQuality.jcell_GAME_START)
(define (FrameQuality.jsetstatic_GAME_START value) (set! FrameQuality.jcell_GAME_START value))

(define FrameQuality.jcell_NAMES 'jnone)
(define (FrameQuality.jstatic_NAMES)
  (when (eq? FrameQuality.jcell_NAMES 'jnone) (set! FrameQuality.jcell_NAMES (vector "Legacy" "Low" "Medium" "High" "Ultra")))
  FrameQuality.jcell_NAMES)
(define (FrameQuality.jsetstatic_NAMES value) (set! FrameQuality.jcell_NAMES value))

(define FrameQuality.jcell_WINDOW_MS 'jnone)
(define (FrameQuality.jstatic_WINDOW_MS)
  (when (eq? FrameQuality.jcell_WINDOW_MS 'jnone) (set! FrameQuality.jcell_WINDOW_MS 3000))
  FrameQuality.jcell_WINDOW_MS)
(define (FrameQuality.jsetstatic_WINDOW_MS value) (set! FrameQuality.jcell_WINDOW_MS value))

(define FrameQuality.jcell_CLOCK_TOLERANCE_MS 'jnone)
(define (FrameQuality.jstatic_CLOCK_TOLERANCE_MS)
  (when (eq? FrameQuality.jcell_CLOCK_TOLERANCE_MS 'jnone) (set! FrameQuality.jcell_CLOCK_TOLERANCE_MS 1))
  FrameQuality.jcell_CLOCK_TOLERANCE_MS)
(define (FrameQuality.jsetstatic_CLOCK_TOLERANCE_MS value) (set! FrameQuality.jcell_CLOCK_TOLERANCE_MS value))

(define FrameQuality.jcell_LATE_LIMIT_PERCENT 'jnone)
(define (FrameQuality.jstatic_LATE_LIMIT_PERCENT)
  (when (eq? FrameQuality.jcell_LATE_LIMIT_PERCENT 'jnone) (set! FrameQuality.jcell_LATE_LIMIT_PERCENT 20))
  FrameQuality.jcell_LATE_LIMIT_PERCENT)
(define (FrameQuality.jsetstatic_LATE_LIMIT_PERCENT value) (set! FrameQuality.jcell_LATE_LIMIT_PERCENT value))

(define (FrameQuality.jinit_0 this)
    
    
    
    
    
    
    
    
    
  (void))
(define (FrameQuality.jnew_0)
  (define this (new FrameQuality% [jclass "FrameQuality"]))
  (FrameQuality.jinit_0 this)
  this)

(define (FrameQuality.jm_name_1 _level)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (FrameQuality.jstatic_NAMES) _level)))))



