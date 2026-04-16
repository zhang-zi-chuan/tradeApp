add_executable(tradeApp main.cpp)


target_link_libraries(tradeApp PRIVATE Qt6::Widgets)


install(TARGETS tradeApp
    RUNTIME DESTINATION "${CMAKE_SOURCE_DIR}/dist/${CMAKE_BUILD_TYPE}/bin"
)

