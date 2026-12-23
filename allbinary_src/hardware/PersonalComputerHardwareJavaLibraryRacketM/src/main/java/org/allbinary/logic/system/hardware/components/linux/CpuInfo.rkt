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
;; package org.allbinary.logic.system.hardware.components.linux

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CpuInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.components.linux.CpuInfo")
    (field [f_name JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (CpuInfo.jclassValue) CpuInfo%)
(JR.registerType "CpuInfo" CpuInfo%)

(define CpuInfo.jcell_PROCESSOR 'jnone)
(define (CpuInfo.jstatic_PROCESSOR)
  (when (eq? CpuInfo.jcell_PROCESSOR 'jnone) (set! CpuInfo.jcell_PROCESSOR (CpuInfo.jnew_1 "processor")))
  CpuInfo.jcell_PROCESSOR)
(define (CpuInfo.jsetstatic_PROCESSOR value) (set! CpuInfo.jcell_PROCESSOR value))

(define CpuInfo.jcell_VENDORID 'jnone)
(define (CpuInfo.jstatic_VENDORID)
  (when (eq? CpuInfo.jcell_VENDORID 'jnone) (set! CpuInfo.jcell_VENDORID (CpuInfo.jnew_1 "vendor_id")))
  CpuInfo.jcell_VENDORID)
(define (CpuInfo.jsetstatic_VENDORID value) (set! CpuInfo.jcell_VENDORID value))

(define CpuInfo.jcell_CPUFAMILY 'jnone)
(define (CpuInfo.jstatic_CPUFAMILY)
  (when (eq? CpuInfo.jcell_CPUFAMILY 'jnone) (set! CpuInfo.jcell_CPUFAMILY (CpuInfo.jnew_1 "cpu family")))
  CpuInfo.jcell_CPUFAMILY)
(define (CpuInfo.jsetstatic_CPUFAMILY value) (set! CpuInfo.jcell_CPUFAMILY value))

(define CpuInfo.jcell_MODEL 'jnone)
(define (CpuInfo.jstatic_MODEL)
  (when (eq? CpuInfo.jcell_MODEL 'jnone) (set! CpuInfo.jcell_MODEL (CpuInfo.jnew_1 "model")))
  CpuInfo.jcell_MODEL)
(define (CpuInfo.jsetstatic_MODEL value) (set! CpuInfo.jcell_MODEL value))

(define CpuInfo.jcell_MODELNAME 'jnone)
(define (CpuInfo.jstatic_MODELNAME)
  (when (eq? CpuInfo.jcell_MODELNAME 'jnone) (set! CpuInfo.jcell_MODELNAME (CpuInfo.jnew_1 "model name")))
  CpuInfo.jcell_MODELNAME)
(define (CpuInfo.jsetstatic_MODELNAME value) (set! CpuInfo.jcell_MODELNAME value))

(define CpuInfo.jcell_STEPPING 'jnone)
(define (CpuInfo.jstatic_STEPPING)
  (when (eq? CpuInfo.jcell_STEPPING 'jnone) (set! CpuInfo.jcell_STEPPING (CpuInfo.jnew_1 "stepping")))
  CpuInfo.jcell_STEPPING)
(define (CpuInfo.jsetstatic_STEPPING value) (set! CpuInfo.jcell_STEPPING value))

(define CpuInfo.jcell_CPUMHZ 'jnone)
(define (CpuInfo.jstatic_CPUMHZ)
  (when (eq? CpuInfo.jcell_CPUMHZ 'jnone) (set! CpuInfo.jcell_CPUMHZ (CpuInfo.jnew_1 "cpu MHz")))
  CpuInfo.jcell_CPUMHZ)
(define (CpuInfo.jsetstatic_CPUMHZ value) (set! CpuInfo.jcell_CPUMHZ value))

(define CpuInfo.jcell_CACHESIZE 'jnone)
(define (CpuInfo.jstatic_CACHESIZE)
  (when (eq? CpuInfo.jcell_CACHESIZE 'jnone) (set! CpuInfo.jcell_CACHESIZE (CpuInfo.jnew_1 "cache size")))
  CpuInfo.jcell_CACHESIZE)
(define (CpuInfo.jsetstatic_CACHESIZE value) (set! CpuInfo.jcell_CACHESIZE value))

(define CpuInfo.jcell_FDIVBUG 'jnone)
(define (CpuInfo.jstatic_FDIVBUG)
  (when (eq? CpuInfo.jcell_FDIVBUG 'jnone) (set! CpuInfo.jcell_FDIVBUG (CpuInfo.jnew_1 "fdiv_bug")))
  CpuInfo.jcell_FDIVBUG)
(define (CpuInfo.jsetstatic_FDIVBUG value) (set! CpuInfo.jcell_FDIVBUG value))

(define CpuInfo.jcell_HLTBUG 'jnone)
(define (CpuInfo.jstatic_HLTBUG)
  (when (eq? CpuInfo.jcell_HLTBUG 'jnone) (set! CpuInfo.jcell_HLTBUG (CpuInfo.jnew_1 "hlt_bug")))
  CpuInfo.jcell_HLTBUG)
(define (CpuInfo.jsetstatic_HLTBUG value) (set! CpuInfo.jcell_HLTBUG value))

(define CpuInfo.jcell_F00FBUG 'jnone)
(define (CpuInfo.jstatic_F00FBUG)
  (when (eq? CpuInfo.jcell_F00FBUG 'jnone) (set! CpuInfo.jcell_F00FBUG (CpuInfo.jnew_1 "f00f_bug")))
  CpuInfo.jcell_F00FBUG)
(define (CpuInfo.jsetstatic_F00FBUG value) (set! CpuInfo.jcell_F00FBUG value))

(define CpuInfo.jcell_COMABUG 'jnone)
(define (CpuInfo.jstatic_COMABUG)
  (when (eq? CpuInfo.jcell_COMABUG 'jnone) (set! CpuInfo.jcell_COMABUG (CpuInfo.jnew_1 "coma_bug")))
  CpuInfo.jcell_COMABUG)
(define (CpuInfo.jsetstatic_COMABUG value) (set! CpuInfo.jcell_COMABUG value))

(define CpuInfo.jcell_FPU 'jnone)
(define (CpuInfo.jstatic_FPU)
  (when (eq? CpuInfo.jcell_FPU 'jnone) (set! CpuInfo.jcell_FPU (CpuInfo.jnew_1 "fpu")))
  CpuInfo.jcell_FPU)
(define (CpuInfo.jsetstatic_FPU value) (set! CpuInfo.jcell_FPU value))

(define CpuInfo.jcell_FPUEXCEPTION 'jnone)
(define (CpuInfo.jstatic_FPUEXCEPTION)
  (when (eq? CpuInfo.jcell_FPUEXCEPTION 'jnone) (set! CpuInfo.jcell_FPUEXCEPTION (CpuInfo.jnew_1 "fpu_exception")))
  CpuInfo.jcell_FPUEXCEPTION)
(define (CpuInfo.jsetstatic_FPUEXCEPTION value) (set! CpuInfo.jcell_FPUEXCEPTION value))

(define CpuInfo.jcell_CPUIDLEVEL 'jnone)
(define (CpuInfo.jstatic_CPUIDLEVEL)
  (when (eq? CpuInfo.jcell_CPUIDLEVEL 'jnone) (set! CpuInfo.jcell_CPUIDLEVEL (CpuInfo.jnew_1 "cache size")))
  CpuInfo.jcell_CPUIDLEVEL)
(define (CpuInfo.jsetstatic_CPUIDLEVEL value) (set! CpuInfo.jcell_CPUIDLEVEL value))

(define CpuInfo.jcell_WP 'jnone)
(define (CpuInfo.jstatic_WP)
  (when (eq? CpuInfo.jcell_WP 'jnone) (set! CpuInfo.jcell_WP (CpuInfo.jnew_1 "yes")))
  CpuInfo.jcell_WP)
(define (CpuInfo.jsetstatic_WP value) (set! CpuInfo.jcell_WP value))

(define CpuInfo.jcell_FLAGS 'jnone)
(define (CpuInfo.jstatic_FLAGS)
  (when (eq? CpuInfo.jcell_FLAGS 'jnone) (set! CpuInfo.jcell_FLAGS (CpuInfo.jnew_1 "flags")))
  CpuInfo.jcell_FLAGS)
(define (CpuInfo.jsetstatic_FLAGS value) (set! CpuInfo.jcell_FLAGS value))

(define CpuInfo.jcell_BOGOMIPS 'jnone)
(define (CpuInfo.jstatic_BOGOMIPS)
  (when (eq? CpuInfo.jcell_BOGOMIPS 'jnone) (set! CpuInfo.jcell_BOGOMIPS (CpuInfo.jnew_1 "bogomips")))
  CpuInfo.jcell_BOGOMIPS)
(define (CpuInfo.jsetstatic_BOGOMIPS value) (set! CpuInfo.jcell_BOGOMIPS value))

(define (CpuInfo.jinit_1 this _name)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (CpuInfo.jnew_1 _name)
  (define this (new CpuInfo% [jclass "CpuInfo"]))
  (CpuInfo.jinit_1 this _name)
  this)



