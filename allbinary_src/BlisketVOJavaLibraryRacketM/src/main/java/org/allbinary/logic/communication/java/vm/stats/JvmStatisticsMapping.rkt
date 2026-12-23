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
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "./JvmStatistics.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./JvmStatisticsData.rkt" (JvmStatisticsData.jstatic_FREE_MEMORY_BYTES JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES JvmStatisticsData.jstatic_MAX_MEMORY_BYTES JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES JvmStatisticsData.jstatic_NUMBER_OF_THREADS JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES JvmStatisticsData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./JvmStatistics.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define JvmStatisticsMapping%
  (class JvmStatistics%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsMapping")
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_FREE_MEMORY_BYTES) (JR.send this jm_getFreeMemoryBytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES) (JR.send this jm_getFreeMemoryKilobytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES) (JR.send this jm_getFreeMemoryMegabytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_MAX_MEMORY_BYTES) (JR.send this jm_getMaxMemoryBytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES) (JR.send this jm_getMaxMemoryKilobytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES) (JR.send this jm_getMaxMemoryMegabytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_NUMBER_OF_THREADS) (JR.send this jm_getNumberOfThreadsString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES) (JR.send this jm_getTotalMemoryBytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES) (JR.send this jm_getTotalMemoryKilobytesString_0))
        (JR.send _hashMap jm_put_2 (JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES) (JR.send this jm_getTotalMemoryMegabytesString_0))
        (jreturn _hashMap))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JvmStatisticsData.jstatic_NAME)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getFreeMemoryBytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getFreeMemoryKilobytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getFreeMemoryMegabytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getMaxMemoryBytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getMaxMemoryKilobytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getMaxMemoryMegabytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getNumberOfThreadsString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getTotalMemoryBytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getTotalMemoryKilobytesString_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getTotalMemoryMegabytesString_0))
        (jreturn _vector))))))
(define (JvmStatisticsMapping.jclassValue) JvmStatisticsMapping%)
(JR.registerType "JvmStatisticsMapping" JvmStatisticsMapping%)

(JR.registerClass! JvmStatisticsMapping% JvmStatistics% #f)

(define (JvmStatisticsMapping.jinit_0 this)
  (JvmStatistics.jinit_0 this)
    (let ()
      (let/ec jreturn
        (void))))
(define (JvmStatisticsMapping.jnew_0)
  (JR.clinitChain JvmStatistics%)
  (define this (new JvmStatisticsMapping% [jclass "JvmStatisticsMapping"]))
  (JvmStatisticsMapping.jinit_0 this)
  this)



