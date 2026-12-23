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
;; package org.allbinary.logic.system.hardware.android

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/Closeable.rkt"
  "../../../../../../java/io/FileReader.rkt"
  "../../../../../../java/io/LineNumberReader.rkt"
  "../../../../../../org/allbinary/logic/system/hardware/HardwareInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/io/NullCloseable.rkt" (NullCloseable.jstatic_NULL_CLOSEABLE)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/android/UnknownHardware.rkt" (UnknownHardware.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/system/hardware/HardwareInterface.rkt"))

(define AndroidHardware%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.android.AndroidHardware")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_componentInterfaceVector JR.null])
    (field [f_PROC_BUS_INPUT_DIRECTORY JR.null])
    (field [f_DEVICES JR.null])
    (field [f_MINHARDWARE 0])
    (define/public (jm_init_1 _filePath)
    (let ([_lineNumberReader JR.null])
      (let/ec jreturn
        (set! _lineNumberReader (NullCloseable.jstatic_NULL_CLOSEABLE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Hardware Data: " (JR.send this jm_toString_0)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)
            (raise _e)))])
            (set! _lineNumberReader (JR.send this jm_get_1 _filePath))))
            (lambda ()
            (when (not (JR.null? _lineNumberReader))
                (begin
                (JR.send _lineNumberReader jm_close_0))))))))
    (define/public (jm_get_1 _filePath)
    (let ([_pciFile JR.null][_lineNumberReader JR.null][_nextLine JR.null])
      (let/ec jreturn
        (JR.set-field! f_componentInterfaceVector this (BasicArrayListD.jnew_0))
        (set! _pciFile (FileReader.jnew_1 _filePath))
        (set! _lineNumberReader (LineNumberReader.jnew_1 _pciFile))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "File Found" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))
        (let/ec jbreak (let jloop () (when (not (JR.null? _nextLine))
                (let/ec jcontinue
            (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))
            (when (not (JR.null? _nextLine))
                (begin
                (JR.send (JR.get-field f_componentInterfaceVector this) jm_add_1 (UnknownHardware.jnew_1 _nextLine))))) (jloop))))
        (jreturn _lineNumberReader))))
    (define/public (jm_getComponent_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_componentInterfaceVector this) jm_get_1 _index)))))
    (define/override (jm_toString_0)
    (let ([_stringBuilder JR.null][_size JR.null][_componentInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuilder (StringMaker.jnew_0))
        (set! _size (JR.send (JR.get-field f_componentInterfaceVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _componentInterface (JR.send (JR.get-field f_componentInterfaceVector this) jm_get_1 _index))
            (JR.send _stringBuilder jm_append_1 (JR.send _componentInterface jm_toString_0))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuilder jm_toString_0)))))
    (define/public (jm_compareTo_1 _hardwareInterface)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_difference_1 _hardwareInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NULL_TABLE (StdUtil.jm_getInstance_0))))))))
(define (AndroidHardware.jclassValue) AndroidHardware%)
(JR.registerType "AndroidHardware" AndroidHardware%)

(define (AndroidHardware.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_componentInterfaceVector this (BasicArrayListD.jnew_0))
    (set-field! f_PROC_BUS_INPUT_DIRECTORY this "/proc/bus/input/")
    (set-field! f_DEVICES this (JR.concat (JR.get-field f_PROC_BUS_INPUT_DIRECTORY this) "devices/"))
    (set-field! f_MINHARDWARE this 3)
    (let ([_size JR.null])
      (let/ec jreturn
        (JR.send this jm_init_1 (JR.get-field f_DEVICES this))
        (set! _size (JR.send (JR.get-field f_componentInterfaceVector this) jm_size_0))
        (when (< _size (JR.get-field f_MINHARDWARE this))
            (begin
            (raise (JR.newException "Exception" "Not Enough Data For A Valid License On Linux")))))))
(define (AndroidHardware.jnew_0)
  (define this (new AndroidHardware% [jclass "AndroidHardware"]))
  (AndroidHardware.jinit_0 this)
  this)



