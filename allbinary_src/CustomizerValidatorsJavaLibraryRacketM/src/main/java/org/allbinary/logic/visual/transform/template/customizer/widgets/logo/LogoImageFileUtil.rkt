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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/io/ByteArrayInputStream.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(provide (all-defined-out))

(define LogoImageFileUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil")
    (field [f_directory JR.null])
    (field [f_fileName JR.null])
    (field [f_imageFileAbPath JR.null])
    (define/public (jm_saveFiles_1 _fileItem)
    (let ([_originalImageFile JR.null])
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_fileName this))
            (begin
            (raise (JR.newException "Exception" "Image File Name Was Null"))))
        (when (not (JR.send (JR.get-field f_directory this) jm_create_1 (JR.get-field f_imageFileAbPath this)))
            (begin
            (raise (JR.newException "Exception" "Unable to save file to non creatable directory"))))
        (set! _originalImageFile (AbFile.jm_createAbFile_1 (JR.concat (JR.send (JR.get-field f_imageFileAbPath this) jm_toString_0) (JR.get-field f_fileName this))))
        (JR.send _originalImageFile jm_createNewFile_0)
        (JR.send (FileUtil.jm_getInstance_0) jm_write_2 (ByteArrayInputStream.jnew_1 (JR.send _fileItem jm_get_0)) _originalImageFile))))))
(define (LogoImageFileUtil.jclassValue) LogoImageFileUtil%)
(JR.registerType "LogoImageFileUtil" LogoImageFileUtil%)

(define (LogoImageFileUtil.jinit_2 this _imageAbPath _imageFile)
    (set-field! f_directory this (Directory.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileName this _imageFile)
        (JR.set-field! f_imageFileAbPath this _imageAbPath))))
(define (LogoImageFileUtil.jnew_2 _imageAbPath _imageFile)
  (define this (new LogoImageFileUtil% [jclass "LogoImageFileUtil"]))
  (LogoImageFileUtil.jinit_2 this _imageAbPath _imageFile)
  this)



