cmake_minimum_required(VERSION 3.5)

project(ExponentialClient)

set(CMAKE_AUTOMOC ON)

find_package(QT NAMES Qt6 Qt5 REQUIRED COMPONENTS Core Network Gui)
find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Network Gui)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

add_library(${PROJECT_NAME}
  ExpAccessCapabilities.h
  ExpAccessChecks.h
  ExpAccessNode.h
  ExpAccessResult.h
  ExpAuthor.h
  ExpBinaryFile.h
  ExpContent.h
  ExpContentBase.h
  ExpContentClass.h
  ExpContentClassField.h
  ExpContentClassList.h
  ExpContentPage.h
  ExpContentReference.h
  ExpCountry.h
  ExpCurrencyPrice.h
  ExpEditorialApprovalApprove_request.h
  ExpEditorialApprovalComment_request.h
  ExpEditorialApprovalReject_request.h
  ExpEditorialCapabilities.h
  ExpEditorialContentCreate_request.h
  ExpEditorialContentResult.h
  ExpEditorialDiff.h
  ExpEditorialDiffField.h
  ExpEditorialDraftsCreate_request.h
  ExpEditorialDraftsPublish_request.h
  ExpEditorialDraftsUpdate_request.h
  ExpEditorialEditing.h
  ExpEditorialEditingItem.h
  ExpEditorialField.h
  ExpEditorialForm.h
  ExpEditorialFormField.h
  ExpEditorialFormField_account.h
  ExpEditorialFormField_settings.h
  ExpEditorialFormPage.h
  ExpEditorialFormPage_blocks_inner.h
  ExpEditorialForm_categories.h
  ExpEditorialForm_categories_names_inner.h
  ExpEditorialInbox.h
  ExpEditorialInboxItem.h
  ExpEditorialLocationAdd_request.h
  ExpEditorialLocationMove_request.h
  ExpEditorialLocationRemove_request.h
  ExpEditorialLock.h
  ExpEditorialLockAcquire_request.h
  ExpEditorialLockForceRelease_request.h
  ExpEditorialMyDraft.h
  ExpEditorialMyDraftPage.h
  ExpEditorialPreviewToken.h
  ExpEditorialPreviewToken_request.h
  ExpEditorialSchedule.h
  ExpEditorialScheduleResult.h
  ExpEditorialScheduleSet_request.h
  ExpEditorialSchedule_publish.h
  ExpEditorialSchedule_takeDown.h
  ExpEditorialTranslationAdd_request.h
  ExpEditorialVersion.h
  ExpEditorialVersionPage.h
  ExpEnhancedLink.h
  ExpEnumValue.h
  ExpGeoLocation.h
  ExpImage.h
  ExpImageFocalPoint.h
  ExpImageVariation.h
  ExpLink.h
  ExpLocation.h
  ExpMatrix.h
  ExpMediaAlias.h
  ExpMediaAliases.h
  ExpMediaCrop.h
  ExpMediaExifEntry.h
  ExpMediaFocalPoint.h
  ExpMediaFocalPointResult.h
  ExpMediaFocalPointSet_request.h
  ExpMediaImage.h
  ExpMediaMetadata.h
  ExpMediaUpload.h
  ExpMediaUploadCommit_request.h
  ExpMediaUploadSign_request.h
  ExpMediaUploadSigned.h
  ExpMediaVariation.h
  ExpMetadata.h
  ExpOperationProblem.h
  ExpOperationProblem_errors_inner.h
  ExpOperationProblem_errors_inner_oneOf.h
  ExpOption.h
  ExpOptionGroup.h
  ExpOptionList.h
  ExpPageLinks.h
  ExpPrice.h
  ExpProblem.h
  ExpRange.h
  ExpRating.h
  ExpRichText.h
  ExpRichTextCustomTag.h
  ExpRichTextCustomTagAttribute.h
  ExpRichTextLink.h
  ExpSelectionOption.h
  ExpTag.h
  ExpVersion.h
  ExpVersion_graphql.h
  ExpVersion_openapi.h
  ExpAccessApi.h
  ExpClassesApi.h
  ExpContentApi.h
  ExpContractApi.h
  ExpEditorialApi.h
  ExpMediaApi.h
  ExpHelpers.h
  ExpHttpRequest.h
  ExpObject.h
  ExpEnum.h
  ExpHttpFileElement.h
  ExpServerConfiguration.h
  ExpServerVariable.h
  ExpOauth.h
  ExpAccessCapabilities.cpp
  ExpAccessChecks.cpp
  ExpAccessNode.cpp
  ExpAccessResult.cpp
  ExpAuthor.cpp
  ExpBinaryFile.cpp
  ExpContent.cpp
  ExpContentBase.cpp
  ExpContentClass.cpp
  ExpContentClassField.cpp
  ExpContentClassList.cpp
  ExpContentPage.cpp
  ExpContentReference.cpp
  ExpCountry.cpp
  ExpCurrencyPrice.cpp
  ExpEditorialApprovalApprove_request.cpp
  ExpEditorialApprovalComment_request.cpp
  ExpEditorialApprovalReject_request.cpp
  ExpEditorialCapabilities.cpp
  ExpEditorialContentCreate_request.cpp
  ExpEditorialContentResult.cpp
  ExpEditorialDiff.cpp
  ExpEditorialDiffField.cpp
  ExpEditorialDraftsCreate_request.cpp
  ExpEditorialDraftsPublish_request.cpp
  ExpEditorialDraftsUpdate_request.cpp
  ExpEditorialEditing.cpp
  ExpEditorialEditingItem.cpp
  ExpEditorialField.cpp
  ExpEditorialForm.cpp
  ExpEditorialFormField.cpp
  ExpEditorialFormField_account.cpp
  ExpEditorialFormField_settings.cpp
  ExpEditorialFormPage.cpp
  ExpEditorialFormPage_blocks_inner.cpp
  ExpEditorialForm_categories.cpp
  ExpEditorialForm_categories_names_inner.cpp
  ExpEditorialInbox.cpp
  ExpEditorialInboxItem.cpp
  ExpEditorialLocationAdd_request.cpp
  ExpEditorialLocationMove_request.cpp
  ExpEditorialLocationRemove_request.cpp
  ExpEditorialLock.cpp
  ExpEditorialLockAcquire_request.cpp
  ExpEditorialLockForceRelease_request.cpp
  ExpEditorialMyDraft.cpp
  ExpEditorialMyDraftPage.cpp
  ExpEditorialPreviewToken.cpp
  ExpEditorialPreviewToken_request.cpp
  ExpEditorialSchedule.cpp
  ExpEditorialScheduleResult.cpp
  ExpEditorialScheduleSet_request.cpp
  ExpEditorialSchedule_publish.cpp
  ExpEditorialSchedule_takeDown.cpp
  ExpEditorialTranslationAdd_request.cpp
  ExpEditorialVersion.cpp
  ExpEditorialVersionPage.cpp
  ExpEnhancedLink.cpp
  ExpEnumValue.cpp
  ExpGeoLocation.cpp
  ExpImage.cpp
  ExpImageFocalPoint.cpp
  ExpImageVariation.cpp
  ExpLink.cpp
  ExpLocation.cpp
  ExpMatrix.cpp
  ExpMediaAlias.cpp
  ExpMediaAliases.cpp
  ExpMediaCrop.cpp
  ExpMediaExifEntry.cpp
  ExpMediaFocalPoint.cpp
  ExpMediaFocalPointResult.cpp
  ExpMediaFocalPointSet_request.cpp
  ExpMediaImage.cpp
  ExpMediaMetadata.cpp
  ExpMediaUpload.cpp
  ExpMediaUploadCommit_request.cpp
  ExpMediaUploadSign_request.cpp
  ExpMediaUploadSigned.cpp
  ExpMediaVariation.cpp
  ExpMetadata.cpp
  ExpOperationProblem.cpp
  ExpOperationProblem_errors_inner.cpp
  ExpOperationProblem_errors_inner_oneOf.cpp
  ExpOption.cpp
  ExpOptionGroup.cpp
  ExpOptionList.cpp
  ExpPageLinks.cpp
  ExpPrice.cpp
  ExpProblem.cpp
  ExpRange.cpp
  ExpRating.cpp
  ExpRichText.cpp
  ExpRichTextCustomTag.cpp
  ExpRichTextCustomTagAttribute.cpp
  ExpRichTextLink.cpp
  ExpSelectionOption.cpp
  ExpTag.cpp
  ExpVersion.cpp
  ExpVersion_graphql.cpp
  ExpVersion_openapi.cpp
  ExpAccessApi.cpp
  ExpClassesApi.cpp
  ExpContentApi.cpp
  ExpContractApi.cpp
  ExpEditorialApi.cpp
  ExpMediaApi.cpp
  ExpHelpers.cpp
  ExpHttpRequest.cpp
  ExpHttpFileElement.cpp
  ExpOauth.cpp
  )

target_include_directories(${PROJECT_NAME}
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

target_link_libraries(${PROJECT_NAME}
    PUBLIC
        Qt${QT_VERSION_MAJOR}::Core
        Qt${QT_VERSION_MAJOR}::Network
        Qt${QT_VERSION_MAJOR}::Gui

)

configure_package_config_file(${CMAKE_CURRENT_SOURCE_DIR}/Config.cmake.in
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    INSTALL_DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}"
)

install(
    TARGETS ${PROJECT_NAME}
    EXPORT ${PROJECT_NAME}Targets
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
    INCLUDES DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}"
)

file(GLOB HEADER_FILES "${CMAKE_CURRENT_SOURCE_DIR}/*.h")

install(
    FILES ${HEADER_FILES}
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}
)

install(
    FILES "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}
)

install(
    EXPORT ${PROJECT_NAME}Targets
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}
)
