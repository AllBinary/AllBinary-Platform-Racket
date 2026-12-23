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
;; package org.allbinary.input.automation.robot

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/GraphicsDevice.rkt"
  "../../../../../java/awt/GraphicsEnvironment.rkt"
  "../../../../../java/util/Collection.rkt"
  "../../../../../java/util/Iterator.rkt"
  "../../../../../java/util/Set.rkt")
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/help/JavaHelpSetNotifier.rkt" (JavaHelpSetNotifier.jm_isNotified_1)])
(lazy-require ["../../../../../org/allbinary/logic/java/anyType/InterfaceUtil.rkt" (InterfaceUtil.jm_isImplemented_2)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./InputRobot.rkt" (InputRobot.jnew_1)])
(provide (all-defined-out))

(define InputRobotFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.InputRobotFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_hashtable JR.null])
    (field [f_helpSetListenerInterface JR.null])
    (define/public (jm_addListener_1 _helpSetListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_helpSetListenerInterface this _helpSetListenerInterface))))
    (define/public (jm_add_1 _inputRobotInterface)
    (let ([_helpSet JR.null][_helpSetEvent JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Adding InputRobotInterface: " (JR.send _inputRobotInterface jm_getName_0)) this "add")
        (JR.send (JR.send this jm_get_0) jm_put_2 (JR.send _inputRobotInterface jm_getName_0) _inputRobotInterface)
        (set! _helpSet (JR.send _inputRobotInterface jm_getHelpSet_0))
        (if (not (JR.null? (JR.get-field f_helpSetListenerInterface this)))
            (begin
            (if (not (JR.null? _helpSet))
                (begin
                (when (not (JavaHelpSetNotifier.jm_isNotified_1 _helpSet))
                    (begin
                    (set! _helpSetEvent (HelpSetEvent.jnew_3 this _helpSet (HelpSetEvent.jstatic_HELPSET_ADDED)))
                    (JR.send (JR.get-field f_helpSetListenerInterface this) jm_helpSetAdded_1 _helpSetEvent))))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Null HelpSet For: " (JR.send _inputRobotInterface jm_getName_0)) this "add"))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "No HelpSet Listener" this "add"))))))
    (define/public (jm_loadLibraries_0)
    (let ([_set JR.null][_nameArray JR.null][_size JR.null][_inputRobotInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _set (JR.send (JR.send this jm_get_0) jm_keySet_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Loading Libraries" this "loadLibraries")
        (set! _nameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _nameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _inputRobotInterface (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_1 (vector-ref _nameArray _index)))
            (InputRobotFactory.jm_loadLibrary_1 _inputRobotInterface))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_unloadLibraries_0)
    (let ([_set JR.null][_inputRobotInterface JR.null][_inputRobotArray JR.null][_size JR.null][_securedNativeLibraryInterface JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Unloading Libraries" this "unloadLibraries")
        (set! _set (JR.send (JR.send this jm_get_0) jm_keySet_0))
        (set! _inputRobotInterface JR.null)
        (set! _inputRobotArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _inputRobotArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _inputRobotInterface (JR.send this jm_get_1 (vector-ref _inputRobotArray _index)))
            (when (InterfaceUtil.jm_isImplemented_2 "org.allbinary.logic.system.loader.SecuredNativeLibraryInterface" _inputRobotInterface)
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Unloading Library: " (JR.send _inputRobotInterface jm_getName_0)) this "unloadLibraries")
                (set! _securedNativeLibraryInterface _inputRobotInterface)
                (JR.send _securedNativeLibraryInterface jm_unload_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hashtable this)))))
    (define/public (jm_get_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Getting Robot: " _name) this "getRobots")
        (jreturn (JR.send (JR.get-field f_hashtable this) jm_get_1 _name)))))))
(define (InputRobotFactory.jclassValue) InputRobotFactory%)
(JR.registerType "InputRobotFactory" InputRobotFactory%)

(define InputRobotFactory.jcell_inputRobotFactory 'jnone)
(define (InputRobotFactory.jstatic_inputRobotFactory)
  (when (eq? InputRobotFactory.jcell_inputRobotFactory 'jnone) (set! InputRobotFactory.jcell_inputRobotFactory (InputRobotFactory.jnew_0)))
  InputRobotFactory.jcell_inputRobotFactory)
(define (InputRobotFactory.jsetstatic_inputRobotFactory value) (set! InputRobotFactory.jcell_inputRobotFactory value))

(define (InputRobotFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    
    (let ([_graphenv JR.null][_screens JR.null][_inputRobotInterface JR.null][_i JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))])
            (set! _graphenv (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
            (set! _screens (JR.send _graphenv jm_getScreenDevices_0))
            (set! _inputRobotInterface JR.null)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _screens))
                    (let/ec jcontinue
                (set! _inputRobotInterface (InputRobot.jnew_1 (vector-ref _screens _i)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Adding Robot: " (JR.send _inputRobotInterface jm_getName_0)) this "getRobots")
                (JR.send (JR.send this jm_get_0) jm_put_2 (JR.send _inputRobotInterface jm_getName_0) _inputRobotInterface))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Robots: " (JR.str (JR.send (JR.get-field f_hashtable this) jm_size_0))) this "getRobots")))))
(define (InputRobotFactory.jnew_0)
  (define this (new InputRobotFactory% [jclass "InputRobotFactory"]))
  (InputRobotFactory.jinit_0 this)
  this)

(define (InputRobotFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputRobotFactory.jstatic_inputRobotFactory)))))

(define (InputRobotFactory.jm_loadLibraries_1 _collection)
    (let ([_logUtil JR.null][_iterator JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 "Loading Libraries" "InputRobotFactory" "loadLibraries")
        (set! _iterator (JR.send _collection jm_iterator_0))
        (let/ec jbreak (let jloop () (when (JR.send _iterator jm_hasNext_0)
                (let/ec jcontinue
            (InputRobotFactory.jm_loadLibrary_1 (JR.send _iterator jm_next_0))) (jloop)))))))

(define (InputRobotFactory.jm_loadLibrary_1 _inputRobotInterface)
    (let ([_logUtil JR.null][_securedNativeLibraryInterface JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (when (InterfaceUtil.jm_isImplemented_2 "org.allbinary.logic.system.loader.SecuredNativeLibraryInterface" _inputRobotInterface)
            (begin
            (JR.send _logUtil jm_putF_3 (JR.concat "Loading Library: " (JR.send _inputRobotInterface jm_getName_0)) "InputRobotFactory" "loadLibraries")
            (set! _securedNativeLibraryInterface _inputRobotInterface)
            (JR.send _securedNativeLibraryInterface jm_load_0))))))



