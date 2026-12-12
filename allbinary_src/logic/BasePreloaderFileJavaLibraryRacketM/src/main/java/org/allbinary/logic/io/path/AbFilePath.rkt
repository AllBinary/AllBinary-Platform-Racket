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
;; package org.allbinary.logic.io.path

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./AbPath.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["./PathUtil.rkt" (PathUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AbPath.rkt"))

(define AbFilePath%
  (class AbPath%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.path.AbFilePath")))
(define (AbFilePath.jclassValue) AbFilePath%)
(JR.registerType "AbFilePath" AbFilePath%)

(JR.registerClass! AbFilePath% AbPath% #f)

(define (AbFilePath.jinit_1 this _aPath)
  (AbPath.jinit_2 this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ([_pathData JR.null][_abPathUtil JR.null])
      (let/ec jreturn
        (void)
        (set! _pathData (AbPathData.jm_getInstance_0))
        (set! _abPathUtil (PathUtil.jm_getInstance_0))
        (JR.set-field! f_schema this (JR.send this jm_getSchema_1 _aPath))
        (JR.send this jm_setName_1 (JR.send _pathData jm_getNameFromPath_1 _aPath))
        (JR.send this jm_setPath_1 (JR.send _abPathUtil jm_adjust_1 (JR.send this jm_getPathFromPath_1 (JR.toString (JR.send _abPathUtil jm_removeNameFromPath_1 _aPath))))))))
(define (AbFilePath.jnew_1 _aPath)
  (JR.clinitChain AbPath%)
  (define this (new AbFilePath% [jclass "AbFilePath"]))
  (AbFilePath.jinit_1 this _aPath)
  this)



