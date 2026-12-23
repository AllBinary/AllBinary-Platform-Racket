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
;; package org.allbinary.game.ag.life

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./LifeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./LifeInterface.rkt"))

(define Life%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.life.Life")
    (field [f_lives 0])
    (field [f_startLives 0])
    (field [f_maxlives 0])
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lives this)))))
    (define/public (jm_set_1 _lives)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lives this _lives))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lives this (JR.get-field f_startLives this)))))
    (define/public (jm_add_1 _lives)
    (let ()
      (let/ec jreturn
        (when (not (JR.send this jm_reachedLimit_0))
            (begin
            (if (<= (JR.i32 (+ (JR.get-field f_lives this) _lives)) (JR.send this jm_getMaxlives_0))
                (begin
                (JR.set-field! f_lives this (JR.castIntegral 'SHORT (JR.i32 (+ (JR.get-field f_lives this) _lives)))))
                (begin
                (JR.set-field! f_lives this (JR.send this jm_getMaxlives_0)))))))))
    (define/public (jm_isAlive_0)
    (let ()
      (let/ec jreturn
        (if (<= (JR.get-field f_lives this) 0)
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_getMaxlives_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxlives this)))))
    (define/public (jm_reachedLimit_0)
    (let ()
      (let/ec jreturn
        (if (or (> (JR.get-field f_lives this) (JR.get-field f_maxlives this)) (< (JR.get-field f_lives this) 0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_deaths_1 _lives)
    (let ()
      (let/ec jreturn
        (when (not (JR.send this jm_reachedLimit_0))
            (begin
            (if (>= (JR.i32 (- (JR.get-field f_lives this) _lives)) 0)
                (begin
                (JR.set-field! f_lives this (JR.castIntegral 'SHORT (JR.i32 (- (JR.get-field f_lives this) _lives)))))
                (begin
                (JR.set-field! f_lives this 0))))))))
    (define/public (jm_getStartLives_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_startLives this)))))
    (define/public (jm_setStartLives_1 _startLives)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_startLives this _startLives))))))
(define (Life.jclassValue) Life%)
(JR.registerType "Life" Life%)

(define Life.jcell_NO_LIFE 'jnone)
(define (Life.jstatic_NO_LIFE)
  (when (eq? Life.jcell_NO_LIFE 'jnone) (set! Life.jcell_NO_LIFE (Life.jm_createLife_0)))
  Life.jcell_NO_LIFE)
(define (Life.jsetstatic_NO_LIFE value) (set! Life.jcell_NO_LIFE value))

(define (Life.jinit_2 this _lives _maxlives)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxlives this _maxlives)
        (when (> _lives (JR.get-field f_maxlives this))
            (begin
            (raise (JR.newException "Exception" "To Many Lives"))))
        (JR.set-field! f_lives this _lives)
        (JR.set-field! f_startLives this _lives))))
(define (Life.jnew_2 _lives _maxlives)
  (define this (new Life% [jclass "Life"]))
  (Life.jinit_2 this _lives _maxlives)
  this)

(define (Life.jm_createLife_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise (JR.newException "RuntimeException"))))])
            (jreturn (Life.jnew_2 (JR.castIntegral 'SHORT 0) (JR.castIntegral 'SHORT 0)))))))



