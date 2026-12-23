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
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "./JvmStatisticsMapping.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./JvmStatisticsData.rkt" (JvmStatisticsData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./JvmStatisticsMapping.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define JvmStatisticsView%
  (class JvmStatisticsMapping%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsView")
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JvmStatisticsData.jstatic_NAME) _hashMap))
        (jreturn _node))))))
(define (JvmStatisticsView.jclassValue) JvmStatisticsView%)
(JR.registerType "JvmStatisticsView" JvmStatisticsView%)

(JR.registerClass! JvmStatisticsView% JvmStatisticsMapping% #f)

(define (JvmStatisticsView.jinit_0 this)
  (JvmStatisticsMapping.jinit_0 this)
    (let ()
      (let/ec jreturn
        (void))))
(define (JvmStatisticsView.jnew_0)
  (JR.clinitChain JvmStatisticsMapping%)
  (define this (new JvmStatisticsView% [jclass "JvmStatisticsView"]))
  (JvmStatisticsView.jinit_0 this)
  this)



