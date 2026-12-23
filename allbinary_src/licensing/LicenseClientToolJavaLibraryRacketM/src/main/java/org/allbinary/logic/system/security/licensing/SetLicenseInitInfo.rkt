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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/BufferedReader.rkt"
  "../../../../../../java/io/InputStreamReader.rkt"
  "../../../../../../java/io/File.rkt"
  "../../../../../../java/io/FileReader.rkt"
  "../../../../../../java/io/LineNumberReader.rkt"
  "../../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../../org/allbinary/business/init/LicenseInitInfo.rkt" (LicenseInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/LicenseInitInfoUtil.rkt" (LicenseInitInfoUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileFactory.rkt" (FileFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["./BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./PrintLicenseInitInfo.rkt" (PrintLicenseInitInfo.jstatic_PATH)])
(provide (all-defined-out))

(define SetLicenseInitInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.SetLicenseInitInfo")
    (field [f_vector JR.null])
    (define/public (jm_getLicenseInitInfo_0)
    (let ([_licenseInitInfoUtil JR.null])
      (let/ec jreturn
        (set! _licenseInitInfoUtil (LicenseInitInfoUtil.jm_getInstance_0))
        (if (JR.send (FileFactory.jm_getInstance_0) jm_isFile_1 (JR.get-field f_INITFILENAME _licenseInitInfoUtil))
            (begin
            (jreturn (JR.send _licenseInitInfoUtil jm_read_0)))
            (begin
            (jreturn (LicenseInitInfo.jnew_0)))))))
    (define/public (jm_createNewLicenseInitInfo_1 _licenceServerVector)
    (let ([_licenseInitInfo JR.null][_file JR.null][_reader JR.null][_lineNumberReader JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.print (JR.concat "Error: " (JR.str _e)))
            (JR.send _e jm_printStackTrace_0)))])
            (when (JR.null? _licenceServerVector)
                (begin
                (raise (JR.newException "Exception" "null BasicArrayList Passed - Just Make Empty if you want"))))
            (set! _licenseInitInfo (JR.send this jm_getLicenseInitInfo_0))
            (JR.println "License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
            (JR.send _licenseInitInfo jm_clearServers_0)
            (set! _file (File.jnew_1 (JR.concat (PrintLicenseInitInfo.jstatic_PATH) "licenseservers.txt")))
            (set! _reader (FileReader.jnew_1 _file))
            (set! _lineNumberReader (LineNumberReader.jnew_1 _reader))
            (let/ec jbreak (let jloop () (when (JR.send _lineNumberReader jm_ready_0)
                    (let/ec jcontinue
                (JR.send _licenseInitInfo jm_addServer_1 (JR.send _lineNumberReader jm_readLine_0))) (jloop))))
            (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_write_1 _licenseInitInfo)
            (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_read_0)))))))
(define (SetLicenseInitInfo.jclassValue) SetLicenseInitInfo%)
(JR.registerType "SetLicenseInitInfo" SetLicenseInitInfo%)

(define SetLicenseInitInfo.jcell_stdinput 'jnone)
(define (SetLicenseInitInfo.jstatic_stdinput)
  (when (eq? SetLicenseInitInfo.jcell_stdinput 'jnone) (set! SetLicenseInitInfo.jcell_stdinput (BufferedReader.jnew_1 (InputStreamReader.jnew_1 (System.jstatic_in)))))
  SetLicenseInitInfo.jcell_stdinput)
(define (SetLicenseInitInfo.jsetstatic_stdinput value) (set! SetLicenseInitInfo.jcell_stdinput value))

(define (SetLicenseInitInfo.jinit_1 this _options)
    (set-field! f_vector this (BasicArrayListD.jnew_0))
    (let ([_index JR.null])
      (let/ec jreturn
        (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_setFilePath_1 (JR.concat (PrintLicenseInitInfo.jstatic_PATH) (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0))))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _options))
                (let/ec jcontinue
            (JR.send (JR.get-field f_vector this) jm_add_1 (vector-ref _options _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (SetLicenseInitInfo.jnew_1 _options)
  (define this (new SetLicenseInitInfo% [jclass "SetLicenseInitInfo"]))
  (SetLicenseInitInfo.jinit_1 this _options)
  this)

(define (SetLicenseInitInfo.jm_main_1 _args)
    (let ([_initInfo JR.null])
      (let/ec jreturn
        (set! _initInfo (SetLicenseInitInfo.jnew_1 _args))
        (JR.send _initInfo jm_createNewLicenseInitInfo_1 (BasicArrayListD.jnew_0)))))



