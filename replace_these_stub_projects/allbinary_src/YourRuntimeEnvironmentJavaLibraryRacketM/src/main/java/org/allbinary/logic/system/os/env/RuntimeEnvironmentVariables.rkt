#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.system.os.env

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/BufferedReader.rkt"
  "../../../../../../java/io/InputStreamReader.rkt"
  "../../../../../../java/util/Properties.rkt"
  "../../../../../../java/lang/System.rkt"
  "../../../../../../java/lang/Runtime.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/OperatingSystemFactory.rkt" (OperatingSystemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/OperatingSystems.rkt" (OperatingSystems.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define RuntimeEnvironmentVariables%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getTest1_0)
    (let ()
      (let/ec jreturn
        (jreturn (System.jm_getProperty_1 "java.java.home")))))
    (define/public (jm_getVariable_1 _var)
    (let ([_environmentVariables JR.null])
      (let/ec jreturn
        (set! _environmentVariables (JR.send this jm_get_0))
        (jreturn (JR.send _environmentVariables jm_getProperty_1 _var)))))
    (define/public (jm_get_0)
    (let ([_process JR.null][_environmentVariables JR.null][_operatingSystemInterface JR.null][_osName JR.null][_linuxCommand JR.null][_windowsCommand JR.null][_solarisCommand JR.null][_operatingSystems JR.null][_processInputStreamReader JR.null][_bufferedReader JR.null][_keyValuePair JR.null][_index JR.null][_key JR.null][_value JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "get()" _e)))
            (jreturn JR.null)))])
            (set! _process JR.null)
            (set! _environmentVariables (Properties.jnew_0))
            (set! _operatingSystemInterface (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0))
            (set! _osName (JR.send _operatingSystemInterface jm_getName_0))
            (set! _linuxCommand "env")
            (set! _windowsCommand "cmd.exe /c set")
            (set! _solarisCommand _linuxCommand)
            (set! _operatingSystems (OperatingSystems.jm_getInstance_0))
            (if (eq? (JR.compareTo _osName (JR.get-field f_LINUX _operatingSystems)) 0)
                (begin
                (set! _process (JR.send (Runtime.jm_getRuntime_0) jm_exec_1 _linuxCommand)))
                (if (>= (JR.indexOf _osName (JR.get-field f_WINDOWS _operatingSystems)) 0)
                (begin
                (set! _process (JR.send (Runtime.jm_getRuntime_0) jm_exec_1 _windowsCommand)))
                (if (eq? (JR.compareTo _osName (JR.get-field f_SOLARIS _operatingSystems)) 0)
                (begin
                (set! _process (JR.send (Runtime.jm_getRuntime_0) jm_exec_1 _solarisCommand)))
                (begin
                (raise (JR.newException "Exception"))))))
            (set! _processInputStreamReader (InputStreamReader.jnew_1 (JR.send _process jm_getInputStream_0)))
            (set! _bufferedReader (BufferedReader.jnew_1 _processInputStreamReader))
            (set! _keyValuePair JR.null)
            (let/ec jbreak (let jloop () (when (not (JR.null? (let ([jvalue (JR.send _bufferedReader jm_readLine_0)]) (set! _keyValuePair jvalue) jvalue)))
                    (let/ec jcontinue
                (set! _index (JR.indexOf _keyValuePair (char->integer #\=)))
                (set! _key (JR.substring _keyValuePair 0 _index))
                (set! _value (JR.substring _keyValuePair (JR.i32 (+ _index 1))))
                (JR.send _environmentVariables jm_put_2 _key _value)) (jloop))))
            (jreturn _environmentVariables)))))
    (define/public (jm_getTempDir_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getTempDir()" _e)))
            (jreturn JR.null)))])
            (jreturn (System.jm_getProperty_1 "java.io.tmpdir"))))))
    (define/public (jm_getLibraryPath_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getLibraryPath()" _e)))
            (jreturn JR.null)))])
            (jreturn (System.jm_getProperty_1 "java.library.path"))))))
    (define/public (jm_getClassPath_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getClassPath()" _e)))
            (jreturn JR.null)))])
            (jreturn (System.jm_getProperty_1 "java.class.path"))))))
    (define/public (jm_updateLibraryPath_1 _libPath)
    (let ([_existingPath JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "updateLibraryPath()" _e)))))])
            (set! _existingPath (JR.send this jm_getLibraryPath_0))
            (System.jm_setProperty_2 "java.library.path" (JR.concat (JR.concat _libPath ":") _existingPath))))))
    (define/public (jm_getUserHome_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getUserHome()" _e)))
            (jreturn JR.null)))])
            (jreturn (System.jm_getProperty_1 "user.home"))))))
    (define/public (jm_getUserDir_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getUserDir()" _e)))
            (jreturn JR.null)))])
            (jreturn (System.jm_getProperty_1 "user.dir"))))))
    (define/public (jm_set_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "get()" _e)))))])
            (void)))))
    (define/public (jm_setVariable_2 _var _val)
    (let ([_process JR.null][_operatingSystemInterface JR.null][_operatingSystems JR.null][_osName JR.null][_windowsCommand JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setVariable()" _e)))))])
            (set! _process JR.null)
            (set! _operatingSystemInterface (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0))
            (set! _operatingSystems (OperatingSystems.jm_getInstance_0))
            (set! _osName (JR.send _operatingSystemInterface jm_getName_0))
            (set! _windowsCommand (JR.concat (JR.concat (JR.concat "cmd.exe /c set" _var) "=") _val))
            (if (eq? (JR.compareTo _osName (JR.get-field f_LINUX _operatingSystems)) 0)
                (begin
                (raise (JR.newException "Exception")))
                (if (>= (JR.indexOf _osName (JR.get-field f_WINDOWS _operatingSystems)) 0)
                (begin
                (set! _process (JR.send (Runtime.jm_getRuntime_0) jm_exec_1 _windowsCommand)))
                (if (eq? (JR.compareTo _osName (JR.get-field f_SOLARIS _operatingSystems)) 0)
                (begin
                (raise (JR.newException "Exception")))
                (begin
                (raise (JR.newException "Exception"))))))))))))
(define (RuntimeEnvironmentVariables.jclassValue) RuntimeEnvironmentVariables%)
(JR.registerType "RuntimeEnvironmentVariables" RuntimeEnvironmentVariables%)

(define (RuntimeEnvironmentVariables.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (RuntimeEnvironmentVariables.jnew_0)
  (define this (new RuntimeEnvironmentVariables% [jclass "RuntimeEnvironmentVariables"]))
  (RuntimeEnvironmentVariables.jinit_0 this)
  this)



