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
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "../../../../../../../java/lang/Thread.rkt"
  "../../../../../../../java/lang/Runtime.rkt")
(provide (all-defined-out))

(define JvmStatistics%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.java.vm.stats.JvmStatistics")
    (field [f_runtime JR.null])
    (define/public (jm_getFreeMemoryBytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_runtime this) jm_freeMemory_0)))))
    (define/public (jm_getFreeMemoryKilobytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send this jm_getFreeMemoryBytes_0) 1024)))))
    (define/public (jm_getFreeMemoryMegabytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send this jm_getFreeMemoryKilobytes_0) 1024)))))
    (define/public (jm_getMaxMemoryBytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_runtime this) jm_maxMemory_0)))))
    (define/public (jm_getMaxMemoryKilobytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send this jm_getMaxMemoryBytes_0) 1024)))))
    (define/public (jm_getMaxMemoryMegabytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send this jm_getMaxMemoryKilobytes_0) 1024)))))
    (define/public (jm_getTotalMemoryBytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_runtime this) jm_totalMemory_0)))))
    (define/public (jm_getTotalMemoryKilobytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send this jm_getTotalMemoryBytes_0) 1024)))))
    (define/public (jm_getTotalMemoryMegabytes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send this jm_getTotalMemoryKilobytes_0) 1024)))))
    (define/public (jm_getFreeMemoryBytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getFreeMemoryBytes_0)))))
    (define/public (jm_getFreeMemoryKilobytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getFreeMemoryKilobytes_0)))))
    (define/public (jm_getFreeMemoryMegabytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getFreeMemoryMegabytes_0)))))
    (define/public (jm_getMaxMemoryBytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getMaxMemoryBytes_0)))))
    (define/public (jm_getMaxMemoryKilobytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getMaxMemoryKilobytes_0)))))
    (define/public (jm_getMaxMemoryMegabytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getMaxMemoryMegabytes_0)))))
    (define/public (jm_getTotalMemoryBytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getTotalMemoryBytes_0)))))
    (define/public (jm_getTotalMemoryKilobytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getTotalMemoryKilobytes_0)))))
    (define/public (jm_getTotalMemoryMegabytesLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getTotalMemoryMegabytes_0)))))
    (define/public (jm_getFreeMemoryBytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getFreeMemoryBytesLong_0))))))
    (define/public (jm_getFreeMemoryKilobytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getFreeMemoryKilobytesLong_0))))))
    (define/public (jm_getFreeMemoryMegabytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getFreeMemoryMegabytesLong_0))))))
    (define/public (jm_getMaxMemoryBytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getMaxMemoryBytesLong_0))))))
    (define/public (jm_getMaxMemoryKilobytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getMaxMemoryKilobytesLong_0))))))
    (define/public (jm_getMaxMemoryMegabytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getMaxMemoryMegabytesLong_0))))))
    (define/public (jm_getTotalMemoryBytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getTotalMemoryBytesLong_0))))))
    (define/public (jm_getTotalMemoryKilobytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getTotalMemoryKilobytesLong_0))))))
    (define/public (jm_getTotalMemoryMegabytesString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getTotalMemoryMegabytesLong_0))))))
    (define/public (jm_getNumberOfThreads_0)
    (let ()
      (let/ec jreturn
        (jreturn (Thread.jm_activeCount_0)))))
    (define/public (jm_getNumberOfThreadsLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getNumberOfThreads_0)))))
    (define/public (jm_getNumberOfThreadsString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getNumberOfThreadsLong_0))))))
    (define/public (jm_collectGarbage_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_runtime this) jm_gc_0))))))
(define (JvmStatistics.jclassValue) JvmStatistics%)
(JR.registerType "JvmStatistics" JvmStatistics%)

(define (JvmStatistics.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_runtime this (Runtime.jm_getRuntime_0)))))
(define (JvmStatistics.jnew_0)
  (define this (new JvmStatistics% [jclass "JvmStatistics"]))
  (JvmStatistics.jinit_0 this)
  this)



