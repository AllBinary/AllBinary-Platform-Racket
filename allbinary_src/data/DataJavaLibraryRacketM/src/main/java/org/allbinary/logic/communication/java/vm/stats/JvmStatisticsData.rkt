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
;; package org.allbinary.logic.communication.java.vm.stats

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define JvmStatisticsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData")))
(define (JvmStatisticsData.jclassValue) JvmStatisticsData%)
(JR.registerType "JvmStatisticsData" JvmStatisticsData%)

(define JvmStatisticsData.jcell_JVM_STATISTICS 'jnone)
(define (JvmStatisticsData.jstatic_JVM_STATISTICS)
  (when (eq? JvmStatisticsData.jcell_JVM_STATISTICS 'jnone) (set! JvmStatisticsData.jcell_JVM_STATISTICS "JVM_STATISTICS_"))
  JvmStatisticsData.jcell_JVM_STATISTICS)
(define (JvmStatisticsData.jsetstatic_JVM_STATISTICS value) (set! JvmStatisticsData.jcell_JVM_STATISTICS value))

(define JvmStatisticsData.jcell_NAME 'jnone)
(define (JvmStatisticsData.jstatic_NAME)
  (when (eq? JvmStatisticsData.jcell_NAME 'jnone) (set! JvmStatisticsData.jcell_NAME (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "NAME")))
  JvmStatisticsData.jcell_NAME)
(define (JvmStatisticsData.jsetstatic_NAME value) (set! JvmStatisticsData.jcell_NAME value))

(define JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES 'jnone)
(define (JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES)
  (when (eq? JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES 'jnone) (set! JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "TOTAL_MEMORY_BYTES")))
  JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES)
(define (JvmStatisticsData.jsetstatic_TOTAL_MEMORY_BYTES value) (set! JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES value))

(define JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES 'jnone)
(define (JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES)
  (when (eq? JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES 'jnone) (set! JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "TOTAL_MEMORY_KILOBYTES")))
  JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES)
(define (JvmStatisticsData.jsetstatic_TOTAL_MEMORY_KILOBYTES value) (set! JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES value))

(define JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES 'jnone)
(define (JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES)
  (when (eq? JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES 'jnone) (set! JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "TOTAL_MEMORY_MEGABYTES")))
  JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES)
(define (JvmStatisticsData.jsetstatic_TOTAL_MEMORY_MEGABYTES value) (set! JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES value))

(define JvmStatisticsData.jcell_FREE_MEMORY_BYTES 'jnone)
(define (JvmStatisticsData.jstatic_FREE_MEMORY_BYTES)
  (when (eq? JvmStatisticsData.jcell_FREE_MEMORY_BYTES 'jnone) (set! JvmStatisticsData.jcell_FREE_MEMORY_BYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "FREE_MEMORY_BYTES")))
  JvmStatisticsData.jcell_FREE_MEMORY_BYTES)
(define (JvmStatisticsData.jsetstatic_FREE_MEMORY_BYTES value) (set! JvmStatisticsData.jcell_FREE_MEMORY_BYTES value))

(define JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES 'jnone)
(define (JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES)
  (when (eq? JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES 'jnone) (set! JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "FREE_MEMORY_KILOBYTES")))
  JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES)
(define (JvmStatisticsData.jsetstatic_FREE_MEMORY_KILOBYTES value) (set! JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES value))

(define JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES 'jnone)
(define (JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES)
  (when (eq? JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES 'jnone) (set! JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "FREE_MEMORY_MEGABYTES")))
  JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES)
(define (JvmStatisticsData.jsetstatic_FREE_MEMORY_MEGABYTES value) (set! JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES value))

(define JvmStatisticsData.jcell_MAX_MEMORY_BYTES 'jnone)
(define (JvmStatisticsData.jstatic_MAX_MEMORY_BYTES)
  (when (eq? JvmStatisticsData.jcell_MAX_MEMORY_BYTES 'jnone) (set! JvmStatisticsData.jcell_MAX_MEMORY_BYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "MAX_MEMORY_BYTES")))
  JvmStatisticsData.jcell_MAX_MEMORY_BYTES)
(define (JvmStatisticsData.jsetstatic_MAX_MEMORY_BYTES value) (set! JvmStatisticsData.jcell_MAX_MEMORY_BYTES value))

(define JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES 'jnone)
(define (JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES)
  (when (eq? JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES 'jnone) (set! JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "MAX_MEMORY_KILOBYTES")))
  JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES)
(define (JvmStatisticsData.jsetstatic_MAX_MEMORY_KILOBYTES value) (set! JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES value))

(define JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES 'jnone)
(define (JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES)
  (when (eq? JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES 'jnone) (set! JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "MAX_MEMORY_MEGABYTES")))
  JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES)
(define (JvmStatisticsData.jsetstatic_MAX_MEMORY_MEGABYTES value) (set! JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES value))

(define JvmStatisticsData.jcell_NUMBER_OF_THREADS 'jnone)
(define (JvmStatisticsData.jstatic_NUMBER_OF_THREADS)
  (when (eq? JvmStatisticsData.jcell_NUMBER_OF_THREADS 'jnone) (set! JvmStatisticsData.jcell_NUMBER_OF_THREADS (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "NUMBER_OF_THREADS")))
  JvmStatisticsData.jcell_NUMBER_OF_THREADS)
(define (JvmStatisticsData.jsetstatic_NUMBER_OF_THREADS value) (set! JvmStatisticsData.jcell_NUMBER_OF_THREADS value))

(define (JvmStatisticsData.jinit_0 this)
  (void)
    (let ()
      (let/ec jreturn
        (void))))
(define (JvmStatisticsData.jnew_0)
  (define this (new JvmStatisticsData% [jclass "JvmStatisticsData"]))
  (JvmStatisticsData.jinit_0 this)
  this)



