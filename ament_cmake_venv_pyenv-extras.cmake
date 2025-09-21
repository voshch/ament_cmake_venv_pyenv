# test pyenv
execute_process(
    COMMAND pyenv --version
    RESULT_VARIABLE _pyenv_result
    OUTPUT_QUIET
    ERROR_QUIET
)
if(NOT _pyenv_result EQUAL 0)
    message(FATAL_ERROR "pyenv is not installed or not found in PATH. Install pyenv first: https://github.com/pyenv/pyenv#installation")
endif()
unset(_pyenv_result)

include("${ament_cmake_venv_pyenv_DIR}/pyenv_venv.cmake")