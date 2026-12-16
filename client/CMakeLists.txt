cmake_minimum_required(VERSION 3.5)

project(ExponentialClient)

set(CMAKE_AUTOMOC ON)

find_package(QT NAMES Qt6 Qt5 REQUIRED COMPONENTS Core Network Gui)
find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Network Gui)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

add_library(${PROJECT_NAME}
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
  ExpEnhancedLink.h
  ExpEnumValue.h
  ExpGeoLocation.h
  ExpImage.h
  ExpImageFocalPoint.h
  ExpImageVariation.h
  ExpLink.h
  ExpLocation.h
  ExpMatrix.h
  ExpMetadata.h
  ExpOption.h
  ExpOptionGroup.h
  ExpOptionList.h
  ExpPageLinks.h
  ExpPrice.h
  ExpProblem.h
  ExpRange.h
  ExpRating.h
  ExpRichText.h
  ExpRichTextLink.h
  ExpSelectionOption.h
  ExpVersion.h
  ExpVersion_graphql.h
  ExpVersion_openapi.h
  ExpClassesApi.h
  ExpContentApi.h
  ExpContractApi.h
  ExpHelpers.h
  ExpHttpRequest.h
  ExpObject.h
  ExpEnum.h
  ExpHttpFileElement.h
  ExpServerConfiguration.h
  ExpServerVariable.h
  ExpOauth.h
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
  ExpEnhancedLink.cpp
  ExpEnumValue.cpp
  ExpGeoLocation.cpp
  ExpImage.cpp
  ExpImageFocalPoint.cpp
  ExpImageVariation.cpp
  ExpLink.cpp
  ExpLocation.cpp
  ExpMatrix.cpp
  ExpMetadata.cpp
  ExpOption.cpp
  ExpOptionGroup.cpp
  ExpOptionList.cpp
  ExpPageLinks.cpp
  ExpPrice.cpp
  ExpProblem.cpp
  ExpRange.cpp
  ExpRating.cpp
  ExpRichText.cpp
  ExpRichTextLink.cpp
  ExpSelectionOption.cpp
  ExpVersion.cpp
  ExpVersion_graphql.cpp
  ExpVersion_openapi.cpp
  ExpClassesApi.cpp
  ExpContentApi.cpp
  ExpContractApi.cpp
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
