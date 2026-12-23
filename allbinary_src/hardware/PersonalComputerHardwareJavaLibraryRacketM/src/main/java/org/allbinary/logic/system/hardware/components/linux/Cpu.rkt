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
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/io/FileReader.rkt"
  "../../../../../../../java/io/LineNumberReader.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/CpuInterface.rkt"
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/FilePathData.rkt" (FilePathData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/directory/SubDirectory.rkt" (SubDirectory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./CpuInfo.rkt" (CpuInfo.jstatic_PROCESSOR CpuInfo.jstatic_VENDORID CpuInfo.jstatic_CPUFAMILY CpuInfo.jstatic_MODEL CpuInfo.jstatic_MODELNAME CpuInfo.jstatic_STEPPING CpuInfo.jstatic_CPUMHZ CpuInfo.jstatic_CACHESIZE)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/CpuInterface.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt"))

(define Cpu%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.components.linux.Cpu")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_CPUFILE JR.null])
    (field [f_cpuHashMap JR.null])
    (define/public (jm_init_1 _filePath)
    (let ([_lineNumberReader JR.null])
      (let/ec jreturn
        (set! _lineNumberReader JR.null)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Cpu Data: ") jm_append_1 (JR.send this jm_toString_0)) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (JR.send this jm_init_2 _lineNumberReader _filePath)))))
    (define/public (jm_init_2 _lineNumberReader _filePath)
    (let ([_fileReader JR.null][_fileVector JR.null][_file JR.null][_nextLine JR.null][_index JR.null][_key JR.null][_valueIndex JR.null][_value JR.null])
      (let/ec jreturn
        (dynamic-wind void (lambda () (begin
            (set! _fileReader (FileReader.jnew_1 _filePath))
            (set! _lineNumberReader (LineNumberReader.jnew_1 _fileReader))
            (JR.set-field! f_cpuHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (when (JR.null? _lineNumberReader)
                (begin
                (set! _fileVector (JR.send (SubDirectory.jm_getInstance_0) jm_search_2 _filePath (AbFile.jm_createAbFile_1 (JR.get-field f_PATH_START (FilePathData.jm_getInstance_0)))))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OS (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Cpu File BasicArrayList Size: ") jm_appendint_1 (JR.send _fileVector jm_size_0)) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
                (when (not (JR.send _fileVector jm_isEmpty_0))
                    (begin
                    (set! _file (JR.send _fileVector jm_get_1 0))
                    (set! _lineNumberReader (LineNumberReader.jnew_1 (FileReader.jnew_1 (JR.send _file jm_getPath_0))))))))
            (when (not (JR.null? _lineNumberReader))
                (begin
                (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))
                (let/ec jbreak (let jloop () (when (not (JR.null? _nextLine))
                        (let/ec jcontinue
                    (set! _index (JR.indexOf _nextLine (char->integer #\:)))
                    (when (>= _index 0)
                        (begin
                        (set! _key (JR.substring _nextLine 0 _index))
                        (set! _valueIndex (JR.i32 (+ _index 1)))
                        (set! _value (JR.substring _nextLine _valueIndex (string-length _nextLine)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_PROCESSOR))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_PROCESSOR) _value)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_VENDORID))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_VENDORID) _value)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_CPUFAMILY))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_CPUFAMILY) _value)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_MODEL))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_MODEL) _value)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_MODELNAME))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_MODELNAME) _value)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_STEPPING))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_STEPPING) _value)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_CPUMHZ))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_CPUMHZ) _value)))
                        (when (>= (JR.indexOf _key (JR.toString (CpuInfo.jstatic_CACHESIZE))) 0)
                            (begin
                            (JR.send (JR.get-field f_cpuHashMap this) jm_put_2 (CpuInfo.jstatic_CACHESIZE) _value)))))
                    (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))) (jloop))))))))
            (lambda ()
            (when (not (JR.null? _lineNumberReader))
                (begin
                (JR.send _lineNumberReader jm_close_0))))))))
    (define/public (jm_getProcessor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_PROCESSOR))))))
    (define/public (jm_getVendorId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_VENDORID))))))
    (define/public (jm_getCpuFamily_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_CPUFAMILY))))))
    (define/public (jm_getModel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_MODEL))))))
    (define/public (jm_getModelName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_MODELNAME))))))
    (define/public (jm_getStepping_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_STEPPING))))))
    (define/public (jm_getCpuSpeed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_CPUMHZ))))))
    (define/public (jm_getCacheSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuHashMap this) jm_get_1 (CpuInfo.jstatic_CACHESIZE))))))
    (define/public (jm_compareTo_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "CpuInterface"))
         ((lambda (_cpuInterface)
    (let ()
      (let/ec jreturn
        (jreturn #t)))) jp1)]
        [else
         ((lambda (_componentInterface)
    (let ()
      (let/ec jreturn
        (jreturn #t)))) jp1)]))
    (define/override (jm_toString_0)
    (let ([_commonLabels JR.null][_commonSeps JR.null][_stringMaker JR.null])
      (let/ec jreturn
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _stringMaker (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_PROCESSOR))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getProcessor_0))
        (JR.send _stringMaker jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_VENDORID))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getVendorId_0))
        (JR.send _stringMaker jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_CPUFAMILY))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getCpuFamily_0))
        (JR.send _stringMaker jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_MODEL))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getModel_0))
        (JR.send _stringMaker jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_MODELNAME))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getModelName_0))
        (JR.send _stringMaker jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_STEPPING))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getStepping_0))
        (JR.send _stringMaker jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_CPUMHZ))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getCpuSpeed_0))
        (JR.send _stringMaker jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.toString (CpuInfo.jstatic_CACHESIZE))) jm_append_1 (JR.get-field f_COLON_SEP _commonLabels)) jm_append_1 (JR.send this jm_getCacheSize_0))
        (jreturn (JR.send _stringMaker jm_toString_0)))))))
(define (Cpu.jclassValue) Cpu%)
(JR.registerType "Cpu" Cpu%)

(define (Cpu.jinit_1 this _filePath)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_CPUFILE this "/proc/cpuinfo")
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_1 _filePath))))
(define (Cpu.jnew_1 _filePath)
  (define this (new Cpu% [jclass "Cpu"]))
  (Cpu.jinit_1 this _filePath)
  this)

(define (Cpu.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_CPUFILE this "/proc/cpuinfo")
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_1 (JR.get-field f_CPUFILE this)))))
(define (Cpu.jnew_0)
  (define this (new Cpu% [jclass "Cpu"]))
  (Cpu.jinit_0 this)
  this)



