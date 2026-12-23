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
;; package org.allbinary.logic.communication.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/globals/Globals.rkt" (Globals.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define TestRemoteLogUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.TestRemoteLogUtil")))
(define (TestRemoteLogUtil.jclassValue) TestRemoteLogUtil%)
(JR.registerType "TestRemoteLogUtil" TestRemoteLogUtil%)

(define TestRemoteLogUtil.jcell_PATH 'jnone)
(define (TestRemoteLogUtil.jstatic_PATH)
  (when (eq? TestRemoteLogUtil.jcell_PATH 'jnone) (set! TestRemoteLogUtil.jcell_PATH "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"))
  TestRemoteLogUtil.jcell_PATH)
(define (TestRemoteLogUtil.jsetstatic_PATH value) (set! TestRemoteLogUtil.jcell_PATH value))

(define (TestRemoteLogUtil.jinit_0 this)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (JR.send (Globals.jm_getInstance_0) jm_init_2 (JR.classCall (JR.javaClass this) 'jm_getClassLoader_0) (TestRemoteLogUtil.jstatic_PATH))
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "Test" "TestClass" (JR.newException "Exception" "Pretend Exception")))))
(define (TestRemoteLogUtil.jnew_0)
  (define this (new TestRemoteLogUtil% [jclass "TestRemoteLogUtil"]))
  (TestRemoteLogUtil.jinit_0 this)
  this)

(define (TestRemoteLogUtil.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (TestRemoteLogUtil.jnew_0))))



