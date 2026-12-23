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
;; package views.admin.inventory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/ByteArrayInputStream.rkt")
(lazy-require ["../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../org/allbinary/logic/communication/http/file/upload/media/UploadMediaSingleton.rkt" (UploadMediaSingleton.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/media/MediaData.rkt" (MediaData.jm_getDefault_0)])
(lazy-require ["../../../org/allbinary/logic/visual/media/MediaTypeData.rkt" (MediaTypeData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/media/MediaUtil.rkt" (MediaUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define InventoryUploadMediaUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.InventoryUploadMediaUtil")
    (field [f_logUtil JR.null])
    (field [f_mediaUtil JR.null])
    (field [f_LARGEWIDTH 0])
    (field [f_LARGEHEIGHT 0])
    (field [f_MEDIUMWIDTH 0])
    (field [f_MEDIUMHEIGHT 0])
    (field [f_SMALLWIDTH 0])
    (field [f_SMALLHEIGHT 0])
    (field [f_SMALL JR.null])
    (field [f_MEDIUM JR.null])
    (field [f_LARGE JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_itemInterface JR.null])
    (define/public (jm_saveFiles_3 _byteArray _fileName _mediaData)
    (let ([_fileUtil JR.null][_stringBuffer JR.null][_fullPath JR.null][_imageDirectoryFile JR.null][_originalImageFile JR.null][_uploadMedia JR.null][_isMediaSupported JR.null][_defaultMediaData JR.null][_isMediaResizable JR.null][_isConvertable JR.null][_smallImageFile JR.null][_mediumImageFile JR.null][_largeImageFile JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Start FileName: " _fileName) this "saveFiles()")))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _fileName)
            (begin
            (raise (JR.newException "Exception" "Image File Name Was Null"))))
        (set! _fileUtil (FileUtil.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHostNamePath_0))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0))
        (set! _fullPath (JR.send _stringBuffer jm_toString_0))
        (set! _imageDirectoryFile (AbFile.jm_createAbFile_1 _fullPath))
        (when (not (JR.send _imageDirectoryFile jm_isDirectory_0))
            (begin
            (raise (JR.newException "Exception" "Unable to save file to non existant directory"))))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _fullPath)
        (JR.send _stringBuffer jm_append_1 _fileName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send _mediaData jm_getName_0))
        (set! _originalImageFile (AbFile.jm_createAbFile_1 (JR.send _stringBuffer jm_toString_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Saving Original Image: " (JR.str _originalImageFile)) this "saveFiles()")))
        (JR.send _originalImageFile jm_createNewFile_0)
        (JR.send _fileUtil jm_write_2 (ByteArrayInputStream.jnew_1 _byteArray) _originalImageFile)
        (set! _uploadMedia (UploadMediaSingleton.jm_getInstance_0))
        (set! _isMediaSupported (or (JR.send _uploadMedia jm_isWriterSupported_1 (JR.send _mediaData jm_getName_0)) (JR.send _uploadMedia jm_isReaderSupported_1 (JR.send _mediaData jm_getName_0))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 "Is Image Type: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _mediaData jm_getName_0))
            (JR.send _stringBuffer jm_append_1 " supported: ")
            (JR.send _stringBuffer jm_appendboolean_1 _isMediaSupported)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "saveFiles()")))
        (set! _defaultMediaData (MediaData.jm_getDefault_0))
        (JR.send this jm_setFileNames_1 _fileName)
        (when _isMediaSupported
            (begin
            (set! _isMediaResizable (JR.send _uploadMedia jm_isWriterMedia_2 (JR.send _mediaData jm_getName_0) (JR.get-field f_RESIZABLE_MEDIA (MediaTypeData.jm_getInstance_0))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 "Is ")
                (JR.send _stringBuffer jm_append_1 (JR.send _mediaData jm_toString_0))
                (JR.send _stringBuffer jm_append_1 " Image Resize Supported:")
                (JR.send _stringBuffer jm_appendboolean_1 (JR.send _uploadMedia jm_isSupported_1 (JR.send _mediaData jm_getName_0)))
                (JR.send _stringBuffer jm_append_1 " WriterMedia: ")
                (JR.send _stringBuffer jm_appendboolean_1 _isMediaResizable)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "saveFiles()")))
            (if _isMediaResizable
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Saving Small Image: " (JR.send (JR.get-field f_itemInterface this) jm_getSmallImage_0)) this "saveFiles()")))
                (JR.send (JR.get-field f_mediaUtil this) jm_saveImageFile_6 _originalImageFile (JR.send (JR.get-field f_itemInterface this) jm_getSmallImage_0) _fullPath _mediaData (JR.get-field f_SMALLWIDTH this) (JR.get-field f_SMALLHEIGHT this))
                (JR.send (JR.get-field f_mediaUtil this) jm_saveImageFile_6 _originalImageFile (JR.send (JR.get-field f_itemInterface this) jm_getMediumImage_0) _fullPath _mediaData (JR.get-field f_MEDIUMWIDTH this) (JR.get-field f_MEDIUMHEIGHT this))
                (JR.send (JR.get-field f_mediaUtil this) jm_saveImageFile_6 _originalImageFile (JR.send (JR.get-field f_itemInterface this) jm_getLargeImage_0) _fullPath _mediaData (JR.get-field f_LARGEWIDTH this) (JR.get-field f_LARGEHEIGHT this)))
                (begin
                (set! _isConvertable (JR.send _mediaData jm_isConvertableTo_1 _defaultMediaData))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 "Converting: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _defaultMediaData jm_getName_0))
                    (JR.send _stringBuffer jm_append_1 " into ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _mediaData jm_getName_0))
                    (JR.send _stringBuffer jm_append_1 " if Convertable is it: ")
                    (JR.send _stringBuffer jm_appendboolean_1 _isConvertable)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "saveFiles()")))
                (if _isConvertable
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Saving Small Image: " (JR.send (JR.get-field f_itemInterface this) jm_getSmallImage_0)) this "saveFiles()")))
                    (JR.send (JR.get-field f_mediaUtil this) jm_saveImageFile_6 _originalImageFile (JR.send (JR.get-field f_itemInterface this) jm_getSmallImage_0) _fullPath _defaultMediaData (JR.get-field f_SMALLWIDTH this) (JR.get-field f_SMALLHEIGHT this))
                    (JR.send (JR.get-field f_mediaUtil this) jm_saveImageFile_6 _originalImageFile (JR.send (JR.get-field f_itemInterface this) jm_getMediumImage_0) _fullPath _defaultMediaData (JR.get-field f_MEDIUMWIDTH this) (JR.get-field f_MEDIUMHEIGHT this))
                    (JR.send (JR.get-field f_mediaUtil this) jm_saveImageFile_6 _originalImageFile (JR.send (JR.get-field f_itemInterface this) jm_getLargeImage_0) _fullPath _defaultMediaData (JR.get-field f_LARGEWIDTH this) (JR.get-field f_LARGEHEIGHT this)))
                    (begin
                    (set! _smallImageFile (AbFile.jm_createAbFile_1 (JR.send (JR.get-field f_itemInterface this) jm_getSmallImage_0)))
                    (JR.send _smallImageFile jm_createNewFile_0)
                    (JR.send _fileUtil jm_write_2 (ByteArrayInputStream.jnew_1 _byteArray) _smallImageFile)
                    (set! _mediumImageFile (AbFile.jm_createAbFile_1 (JR.send (JR.get-field f_itemInterface this) jm_getMediumImage_0)))
                    (JR.send _smallImageFile jm_createNewFile_0)
                    (JR.send _fileUtil jm_write_2 (ByteArrayInputStream.jnew_1 _byteArray) _mediumImageFile)
                    (set! _largeImageFile (AbFile.jm_createAbFile_1 (JR.send (JR.get-field f_itemInterface this) jm_getSmallImage_0)))
                    (JR.send _largeImageFile jm_createNewFile_0)
                    (JR.send _fileUtil jm_write_2 (ByteArrayInputStream.jnew_1 _byteArray) _largeImageFile)))))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END _commonStrings) this "saveFiles()")))
        (jreturn (JR.get-field f_itemInterface this)))))
    (define/public (jm_setFileNames_1 _fileName)
    (let ([_stringBuffer JR.null][_END JR.null][_newImageFileName JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getId_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send (MediaData.jm_getDefault_0) jm_getName_0))
        (set! _END (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _fileName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SMALL this))
        (JR.send _stringBuffer jm_append_1 _END)
        (set! _newImageFileName (JR.send _stringBuffer jm_toString_0))
        (JR.send (JR.get-field f_itemInterface this) jm_setSmallImage_1 _newImageFileName)
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _fileName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MEDIUM this))
        (JR.send _stringBuffer jm_append_1 _END)
        (set! _newImageFileName (JR.send _stringBuffer jm_toString_0))
        (JR.send (JR.get-field f_itemInterface this) jm_setMediumImage_1 _newImageFileName)
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 _fileName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LARGE this))
        (JR.send _stringBuffer jm_append_1 _END)
        (set! _newImageFileName (JR.send _stringBuffer jm_toString_0))
        (JR.send (JR.get-field f_itemInterface this) jm_setLargeImage_1 _newImageFileName))))))
(define (InventoryUploadMediaUtil.jclassValue) InventoryUploadMediaUtil%)
(JR.registerType "InventoryUploadMediaUtil" InventoryUploadMediaUtil%)

(define (InventoryUploadMediaUtil.jinit_2 this _storeFrontInterface _itemInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_mediaUtil this (MediaUtil.jm_getInstance_0))
    (set-field! f_LARGEWIDTH this 1024)
    (set-field! f_LARGEHEIGHT this 1024)
    (set-field! f_MEDIUMWIDTH this 256)
    (set-field! f_MEDIUMHEIGHT this 256)
    (set-field! f_SMALLWIDTH this 128)
    (set-field! f_SMALLHEIGHT this 128)
    (set-field! f_SMALL this "Small")
    (set-field! f_MEDIUM this "Medium")
    (set-field! f_LARGE this "Large")
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFrontInterface this _storeFrontInterface)
        (JR.set-field! f_itemInterface this _itemInterface))))
(define (InventoryUploadMediaUtil.jnew_2 _storeFrontInterface _itemInterface)
  (define this (new InventoryUploadMediaUtil% [jclass "InventoryUploadMediaUtil"]))
  (InventoryUploadMediaUtil.jinit_2 this _storeFrontInterface _itemInterface)
  this)



