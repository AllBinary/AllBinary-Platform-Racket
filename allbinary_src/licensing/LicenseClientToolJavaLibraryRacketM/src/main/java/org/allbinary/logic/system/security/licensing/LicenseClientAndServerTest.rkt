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
  "../../../../../../java/io/File.rkt"
  "../../../../../../java/io/FileReader.rkt"
  "../../../../../../java/io/LineNumberReader.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/LicenseInitInfo.rkt" (LicenseInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/LicenseInitInfoUtil.rkt" (LicenseInitInfoUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/licensing/client/XmlRpcAbeLicenseRetrievalClient.rkt" (XmlRpcAbeLicenseRetrievalClient.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./PrintLicenseInitInfo.rkt" (PrintLicenseInitInfo.jstatic_PATH)])
(lazy-require ["./AbeClientInformationInterfaceFactory.rkt" (AbeClientInformationInterfaceFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define LicenseClientAndServerTest%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest")
    (field [f_logUtil JR.null])
    (field [f_vector JR.null])
    (define/public (jm_test_0)
    (let ([_stringBuffer JR.null][_list JR.null][_TESTING JR.null][_PROCESSING JR.null][_END JR.null][_RESULT JR.null][_size JR.null][_serverName JR.null][_licenseInitInfo JR.null][_abeClientInformation JR.null][_xmlRpcAbeLicenseClient JR.null][_abeLicenseInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Test Error: " (JR.send _stringBuffer jm_toString_0)) this "test" _e)))])
            (set! _list (BasicArrayListD.jnew_0))
            (set! _TESTING "Testing with new licence:<br/>")
            (set! _PROCESSING "Processing: <br/>")
            (set! _END "<br/>End<br/>")
            (set! _RESULT "Test Result: ")
            (set! _size (JR.send (JR.get-field f_vector this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 _TESTING)
                (set! _serverName (JR.send (JR.get-field f_vector this) jm_get_1 _index))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (JR.send _list jm_add_1 _serverName)
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Test Error: " (JR.send _stringBuffer jm_toString_0)) this "test" _e)))])
                    (set! _licenseInitInfo (LicenseInitInfo.jnew_0))
                    (JR.send _licenseInitInfo jm_addServer_1 _serverName)
                    (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_write_1 _licenseInitInfo)
                    (set! _abeClientInformation (AbeClientInformationInterfaceFactory.jm_getInstance_0))
                    (set! _xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient.jnew_1 _abeClientInformation))
                    (set! _abeLicenseInterface (JR.send _xmlRpcAbeLicenseClient jm_get_1 JR.null))
                    (when (not (JR.null? _abeLicenseInterface))
                        (begin
                        (JR.send _stringBuffer jm_append_1 _PROCESSING)
                        (JR.send _stringBuffer jm_append_1 (JR.send _abeLicenseInterface jm_toString_0))))
                    (JR.send _stringBuffer jm_append_1 _END)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat _RESULT (JR.send _stringBuffer jm_toString_0)) this "test")
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Total Servers Failed: " (JR.str (JR.send _list jm_size_0))) " Failed Servers: ") (JR.send _list jm_toString_0)) this "test")))))))
(define (LicenseClientAndServerTest.jclassValue) LicenseClientAndServerTest%)
(JR.registerType "LicenseClientAndServerTest" LicenseClientAndServerTest%)

(define (LicenseClientAndServerTest.jinit_1 this _options)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_vector this (BasicArrayListD.jnew_0))
    (let ([_index JR.null][_file JR.null][_reader JR.null][_lineNumberReader JR.null])
      (let/ec jreturn
        (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_setFilePath_1 (JR.concat (PrintLicenseInitInfo.jstatic_PATH) (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0))))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _options))
                (let/ec jcontinue
            (JR.send (JR.get-field f_vector this) jm_add_1 (vector-ref _options _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (< (JR.length _options) 2)
            (begin
            (set! _file (File.jnew_1 (JR.concat (PrintLicenseInitInfo.jstatic_PATH) "testlicenseservers.txt")))
            (set! _reader (FileReader.jnew_1 _file))
            (set! _lineNumberReader (LineNumberReader.jnew_1 _reader))
            (let/ec jbreak (let jloop () (when (JR.send _lineNumberReader jm_ready_0)
                    (let/ec jcontinue
                (JR.send (JR.get-field f_vector this) jm_add_1 (JR.send _lineNumberReader jm_readLine_0))) (jloop)))))))))
(define (LicenseClientAndServerTest.jnew_1 _options)
  (define this (new LicenseClientAndServerTest% [jclass "LicenseClientAndServerTest"]))
  (LicenseClientAndServerTest.jinit_1 this _options)
  this)

(define (LicenseClientAndServerTest.jm_main_1 _args)
    (let ([_licensingTest JR.null][_logUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION (CommonStrings.jm_getInstance_0)) "main()" "main()" _e)))])
            (set! _licensingTest (LicenseClientAndServerTest.jnew_1 _args))
            (JR.send _licensingTest jm_test_0)))))



