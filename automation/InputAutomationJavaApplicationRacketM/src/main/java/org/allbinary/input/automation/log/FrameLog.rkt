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
;; package org.allbinary.input.automation.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/File.rkt"
  "../../../../../java/io/FileOutputStream.rkt"
  "../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/ImageOutputData.rkt" (ImageOutputData.jstatic_SAVE_PATH)])
(lazy-require ["../../../../../org/allbinary/logic/java/number/LongUtil.rkt" (LongUtil.jm_fillIn_1)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define FrameLog%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.log.FrameLog")
    (field [f_frame JR.null])
    (field [f_infoStringBuffer JR.null])
    (field [f_actionsStringBuffer JR.null])
    (define/public (jm_addInfo_1 _infoString)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_infoStringBuffer this) jm_append_1 _infoString))))
    (define/public (jm_addActions_1 _vectorOfStrings)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send _vectorOfStrings jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send this jm_addAction_1 (JR.send _vectorOfStrings jm_get_1 _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_addAction_1 _action)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_actionsStringBuffer this) jm_append_1 _action)
        (JR.send (JR.get-field f_actionsStringBuffer this) jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))))
    (define/public (jm_write_0)
    (let ([_filePathStringBuffer JR.null][_filePath JR.null][_fileOutputStream JR.null])
      (let/ec jreturn
        (set! _filePathStringBuffer (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer jm_append_1 (ImageOutputData.jstatic_SAVE_PATH))
        (JR.send _filePathStringBuffer jm_append_1 (LongUtil.jm_fillIn_1 (JR.str (JR.get-field f_frame this))))
        (JR.send _filePathStringBuffer jm_append_1 ".txt")
        (set! _filePath (JR.send _filePathStringBuffer jm_toString_0))
        (set! _fileOutputStream (FileOutputStream.jnew_1 (File.jnew_1 _filePath)))
        (JR.send _fileOutputStream jm_write_1 (FrameLog.jstatic_frameBytes))
        (JR.send _fileOutputStream jm_write_1 (JR.getBytes (JR.str (JR.send this jm_getFrame_0))))
        (JR.send _fileOutputStream jm_write_1 10)
        (JR.send _fileOutputStream jm_write_1 (FrameLog.jstatic_info))
        (JR.send _fileOutputStream jm_write_1 (JR.getBytes (JR.send (JR.get-field f_infoStringBuffer this) jm_toString_0)))
        (JR.send _fileOutputStream jm_write_1 10)
        (JR.send _fileOutputStream jm_write_1 (FrameLog.jstatic_actions))
        (JR.send _fileOutputStream jm_write_1 (JR.getBytes (JR.send (JR.get-field f_actionsStringBuffer this) jm_toString_0)))
        (JR.send _fileOutputStream jm_close_0))))
    (define/public (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))))
(define (FrameLog.jclassValue) FrameLog%)
(JR.registerType "FrameLog" FrameLog%)

(define FrameLog.jcell_frameBytes 'jnone)
(define (FrameLog.jstatic_frameBytes)
  (when (eq? FrameLog.jcell_frameBytes 'jnone) (set! FrameLog.jcell_frameBytes (JR.getBytes (JR.copyString "Frame: "))))
  FrameLog.jcell_frameBytes)
(define (FrameLog.jsetstatic_frameBytes value) (set! FrameLog.jcell_frameBytes value))

(define FrameLog.jcell_info 'jnone)
(define (FrameLog.jstatic_info)
  (when (eq? FrameLog.jcell_info 'jnone) (set! FrameLog.jcell_info (JR.getBytes (JR.copyString "Info: \n"))))
  FrameLog.jcell_info)
(define (FrameLog.jsetstatic_info value) (set! FrameLog.jcell_info value))

(define FrameLog.jcell_actions 'jnone)
(define (FrameLog.jstatic_actions)
  (when (eq? FrameLog.jcell_actions 'jnone) (set! FrameLog.jcell_actions (JR.getBytes (JR.copyString "Actions: \n"))))
  FrameLog.jcell_actions)
(define (FrameLog.jsetstatic_actions value) (set! FrameLog.jcell_actions value))

(define (FrameLog.jinit_1 this _frame)
    
    (set-field! f_infoStringBuffer this (StringMaker.jnew_0))
    (set-field! f_actionsStringBuffer this (StringMaker.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frame this _frame))))
(define (FrameLog.jnew_1 _frame)
  (define this (new FrameLog% [jclass "FrameLog"]))
  (FrameLog.jinit_1 this _frame)
  this)



