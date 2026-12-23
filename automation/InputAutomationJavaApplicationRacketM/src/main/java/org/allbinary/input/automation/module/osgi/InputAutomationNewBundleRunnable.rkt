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
;; package org.allbinary.input.automation.module.osgi

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/File.rkt"
  "../../../../../../java/io/FileFilter.rkt"
  "../../../../../../java/io/FileInputStream.rkt"
  "../../../../../../java/net/URL.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/util/Set.rkt"
  "../../../../../../java/util/jar/JarInputStream.rkt"
  "../../../../../../java/util/jar/Manifest.rkt"
  "../../../../../../org/allbinary/thread/RunnableInterface.rkt"
  "../../../../../../java/lang/System.rkt"
  "../../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../../org/osgi/framework/Constants.rkt" (Constants.jstatic_BUNDLE_SYMBOLICNAME)])
(lazy-require ["../../../../../../bundle/input/automation/InputAutomationBundleActivator.rkt" (InputAutomationBundleActivator.jm_getBundleContext_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileWrapperUtil.rkt" (FileWrapperUtil.jm_wrapFile_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/directory/SubDirectory.rkt" (SubDirectory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/filter/BasicFileFilterUtil.rkt" (BasicFileFilterUtil.jm_getInstance_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/thread/RunnableInterface.rkt"))

(define InputAutomationNewBundleRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_inputAutomationBundleActivator JR.null])
    (field [f_running #f])
    (field [f_fileBasicArrayList JR.null])
    (define/public (jm_setThread_1 _thread)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_updateModules_0)
    (let ([_list JR.null][_size JR.null][_bundle JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "updateModules")
        (set! _list (JR.send this jm_findNewModules_0))
        (set! _size (JR.send _list jm_size_0))
        (set! _bundle JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _bundle (JR.send this jm_install_1 (JR.send _list jm_get_1 _index)))
            (when (not (JR.null? _bundle))
                (begin
                (JR.send _bundle jm_start_1 (InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getAllJarSymbolicNameHashMap_0)
    (let ([_hashMap JR.null][_jarFileBasicArrayList JR.null][_size JR.null][_file JR.null][_fileInputStream JR.null][_jarInputStream JR.null][_manifest JR.null][_symbolicName JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getAllJarSymbolicNameHashMap")
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _jarFileBasicArrayList (JR.send this jm_getJarModuleFileBasicArrayList_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Jar Module Files: " (JR.str _jarFileBasicArrayList)) this "getAllJarSymbolicNameHashMap")
        (set! _size (JR.send _jarFileBasicArrayList jm_size_0))
        (set! _file JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _file (JR.send _jarFileBasicArrayList jm_get_1 _index))
            (when (not (JR.send _file jm_isDirectory_0))
                (begin
                (set! _fileInputStream (FileInputStream.jnew_1 _file))
                (set! _jarInputStream (JarInputStream.jnew_1 _fileInputStream))
                (set! _manifest (JR.send _jarInputStream jm_getManifest_0))
                (if (JR.null? _manifest)
                    (begin
                    (void))
                    (begin
                    (set! _symbolicName (JR.send (JR.send _manifest jm_getMainAttributes_0) jm_getValue_1 (Constants.jstatic_BUNDLE_SYMBOLICNAME)))
                    (when (not (JR.null? _symbolicName))
                        (begin
                        (JR.send _hashMap jm_put_2 _symbolicName (URL.jnew_1 (JR.concat (InputAutomationNewBundleRunnable.jstatic_FILE) (JR.send _file jm_getAbsolutePath_0)))))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _hashMap))))
    (define/public (jm_getJarModuleFileBasicArrayList_0)
    (let ([_baseJarPath JR.null][_jarFileFilter JR.null][_path JR.null][_file JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getJarModuleFileBasicArrayList")
        (set! _baseJarPath (System.jm_getProperty_1 (InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP)))
        (when (JR.startsWith _baseJarPath (InputAutomationNewBundleRunnable.jstatic_FILE))
            (begin
            (set! _baseJarPath (JR.substring _baseJarPath (JR.valueCall (InputAutomationNewBundleRunnable.jstatic_FILE) 'jm_length_0)))))
        (set! _jarFileFilter (BasicFileFilterUtil.jm_getInstance_1 ".jar"))
        (set! _path (JR.concat _baseJarPath (InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Path: " _path) this "getJarModuleFileBasicArrayList")
        (set! _file (File.jnew_1 _path))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "File: " (JR.send _file jm_getAbsolutePath_0)) " isDirectory: ") (JR.boolean (JR.send _file jm_isDirectory_0))) this "getJarModuleFileBasicArrayList")
        (jreturn (JR.send (SubDirectory.jm_getInstance_0) jm_search_2 _jarFileFilter (FileWrapperUtil.jm_wrapFile_1 _file))))))
    (define/public (jm_getInstalledJarSymbolicNameBasicArrayList_0)
    (let ([_vector JR.null][_bundleContext JR.null][_bundleArray JR.null][_bundle JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getInstalledJarSymbolicNameBasicArrayList")
        (set! _vector (BasicArrayListD.jnew_0))
        (set! _bundleContext (InputAutomationBundleActivator.jm_getBundleContext_0))
        (set! _bundleArray (JR.send _bundleContext jm_getBundles_0))
        (when (not (JR.null? _bundleArray))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "bundleArray: " (JR.str (JR.length _bundleArray))) this "getInputAutomationModuleServices")
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _bundleArray))
                    (let/ec jcontinue
                (set! _bundle (vector-ref _bundleArray _index))
                (JR.send _vector jm_add_1 (JR.send _bundle jm_getSymbolicName_0)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _vector))))
    (define/public (jm_isInstalled_1 _symbolicName)
    (let ([_list JR.null][_size JR.null][_nextSymbolicName JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) _symbolicName) this "isInstalled")
        (set! _list (JR.send this jm_getInstalledJarSymbolicNameBasicArrayList_0))
        (set! _size (JR.send _list jm_size_0))
        (set! _nextSymbolicName JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextSymbolicName (JR.send _list jm_get_1 _index))
            (when (= (JR.compareTo _nextSymbolicName _symbolicName) 0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_findNewModules_0)
    (let ([_vector JR.null][_hashMap JR.null][_set JR.null][_symbolicNameArray JR.null][_size JR.null][_symbolicName JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "findNewModules")
        (set! _vector (BasicArrayListD.jnew_0))
        (set! _hashMap (JR.send this jm_getAllJarSymbolicNameHashMap_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "All: " (JR.str _hashMap)) this "findNewModules")
        (set! _set (JR.send _hashMap jm_keySet_0))
        (set! _symbolicNameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _symbolicNameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _symbolicName (vector-ref _symbolicNameArray _index))
            (when (not (JR.send this jm_isInstalled_1 _symbolicName))
                (begin
                (JR.send _vector jm_add_1 (JR.send _hashMap jm_get_1 _symbolicName)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _vector))))
    (define/public (jm_install_1 _url)
    (let ([_bundleContext JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) (JR.str _url)) this "install")
        (set! _bundleContext (InputAutomationBundleActivator.jm_getBundleContext_0))
        (jreturn (JR.send _bundleContext jm_installBundle_1 (JR.send _url jm_toString_0))))))
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (let/ec jbreak (let jloop () (when (JR.send this jm_isRunning_0)
                    (let/ec jcontinue
                (JR.send _timeHelper jm_setStartTimeTNT_0)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (JR.send this jm_updateModules_0)
                (jbreak (void))) (jloop))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (InputAutomationNewBundleRunnable.jclassValue) InputAutomationNewBundleRunnable%)
(JR.registerType "InputAutomationNewBundleRunnable" InputAutomationNewBundleRunnable%)

(define InputAutomationNewBundleRunnable.jcell_FILE 'jnone)
(define (InputAutomationNewBundleRunnable.jstatic_FILE)
  (when (eq? InputAutomationNewBundleRunnable.jcell_FILE 'jnone) (set! InputAutomationNewBundleRunnable.jcell_FILE "file:"))
  InputAutomationNewBundleRunnable.jcell_FILE)
(define (InputAutomationNewBundleRunnable.jsetstatic_FILE value) (set! InputAutomationNewBundleRunnable.jcell_FILE value))

(define InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP 'jnone)
(define (InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP)
  (when (eq? InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP 'jnone) (set! InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP "org.knopflerfish.gosg.jars"))
  InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP)
(define (InputAutomationNewBundleRunnable.jsetstatic_JAR_DIR_PROP value) (set! InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP value))

(define InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH 'jnone)
(define (InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)
  (when (eq? InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH 'jnone) (set! InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH "ia/auto"))
  InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)
(define (InputAutomationNewBundleRunnable.jsetstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH value) (set! InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH value))

(define InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL 'jnone)
(define (InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL)
  (when (eq? InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL 'jnone) (set! InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL 8))
  InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL)
(define (InputAutomationNewBundleRunnable.jsetstatic_MODULES_START_LEVEL value) (set! InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL value))

(define (InputAutomationNewBundleRunnable.jinit_1 this _inputAutomationBundleActivator)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationBundleActivator this _inputAutomationBundleActivator)
        (JR.set-field! f_fileBasicArrayList this (BasicArrayListD.jnew_0)))))
(define (InputAutomationNewBundleRunnable.jnew_1 _inputAutomationBundleActivator)
  (define this (new InputAutomationNewBundleRunnable% [jclass "InputAutomationNewBundleRunnable"]))
  (InputAutomationNewBundleRunnable.jinit_1 this _inputAutomationBundleActivator)
  this)



