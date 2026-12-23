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
  "../../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../../org/allbinary/business/init/LicenseInitInfo.rkt" (LicenseInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/LicenseInitInfoUtil.rkt" (LicenseInitInfoUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileFactory.rkt" (FileFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(provide (all-defined-out))

(define PrintLicenseInitInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo")
    (define/public (jm_getLicenseInitInfo_0)
    (let ([_licenseInitInfoUtil JR.null])
      (let/ec jreturn
        (set! _licenseInitInfoUtil (LicenseInitInfoUtil.jm_getInstance_0))
        (if (JR.send (FileFactory.jm_getInstance_0) jm_isFile_1 (JR.send _licenseInitInfoUtil jm_getFilePath_0))
            (begin
            (jreturn (JR.send _licenseInitInfoUtil jm_read_0)))
            (begin
            (JR.println (JR.concat "No Licence File at: " (JR.send _licenseInitInfoUtil jm_getFilePath_0)))
            (jreturn (LicenseInitInfo.jnew_0)))))))
    (define/public (jm_printInitInfo_0)
    (let ([_licenseInitInfo JR.null][_list JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.print (JR.concat "Error: " (JR.str _e)))
            (JR.send _e jm_printStackTrace_0)))])
            (set! _licenseInitInfo (JR.send this jm_getLicenseInitInfo_0))
            (JR.println (JR.concat "License ID: " (JR.send _licenseInitInfo jm_getLicenseId_0)))
            (set! _list (JR.send _licenseInitInfo jm_getServerList_0))
            (set! _size (JR.send _list jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.println (JR.concat "Lic Serv: " (JR.str (JR.send _list jm_get_1 _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))
(define (PrintLicenseInitInfo.jclassValue) PrintLicenseInitInfo%)
(JR.registerType "PrintLicenseInitInfo" PrintLicenseInitInfo%)

(define PrintLicenseInitInfo.jcell_PATH 'jnone)
(define (PrintLicenseInitInfo.jstatic_PATH)
  (when (eq? PrintLicenseInitInfo.jcell_PATH 'jnone) (set! PrintLicenseInitInfo.jcell_PATH "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"))
  PrintLicenseInitInfo.jcell_PATH)
(define (PrintLicenseInitInfo.jsetstatic_PATH value) (set! PrintLicenseInitInfo.jcell_PATH value))

(define (PrintLicenseInitInfo.jinit_1 this _options)
    (let ()
      (let/ec jreturn
        (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_setFilePath_1 (JR.concat (PrintLicenseInitInfo.jstatic_PATH) (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0)))))))
(define (PrintLicenseInitInfo.jnew_1 _options)
  (define this (new PrintLicenseInitInfo% [jclass "PrintLicenseInitInfo"]))
  (PrintLicenseInitInfo.jinit_1 this _options)
  this)

(define (PrintLicenseInitInfo.jm_main_1 _args)
    (let ([_initInfo JR.null])
      (let/ec jreturn
        (set! _initInfo (PrintLicenseInitInfo.jnew_1 _args))
        (JR.send _initInfo jm_printInitInfo_0))))



